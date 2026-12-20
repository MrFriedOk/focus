use std::{
    error::Error,
    fs::{File, create_dir_all, read_to_string},
    io::stdout,
    path::Path,
};

use clap::Parser;
use directories::BaseDirs;
use reqwest::Client;
use serde::{Deserialize, Serialize};
use serde_json::{Value, from_str, json, to_string, to_string_pretty};
use tokio::{runtime::Runtime, task::spawn_blocking};

use std::io::Write;

#[derive(Parser)]
struct Args {
    //#[arg(default_value_t = String::new())]
    #[arg(long)]
    query: bool,

    #[arg(long)]
    artist: Option<String>,

    //#[arg(default_value_t = String::new())]
    #[arg(long)]
    track: Option<String>,

    //#[arg(default_value_t = String::new())]
    //#[arg(long)]
    //album: Option<String>,
    #[arg(long, required = true)]
    time: u64,
}

#[derive(Serialize, Deserialize)]
struct Line {
    timestamp: u64,
    line: String,
}

#[derive(Deserialize, Serialize)]
#[serde(rename_all = "camelCase")]
struct DynamicLyrics {
    id: u64,
    name: Option<String>,
    track_name: Option<String>,
    artist_name: Option<String>,
    album_name: Option<String>,
    duration: f64,
    instrumental: bool,
    has_word_sync: bool,
    plain_lyrics: Option<String>,
    synced_lyrics: Option<String>,
    lyrics_file: Option<String>,
}

#[derive(Serialize, Deserialize)]
struct Lyrics {
    lyrics: Vec<Line>,
}

#[derive(Deserialize, Serialize)]
struct List(Vec<DynamicLyrics>);

impl DynamicLyrics {
    fn to_lyrics(&self) -> Lyrics {
        Lyrics { lyrics: Vec::new() }
    }
}

impl Line {
    fn from_line(raw: &str) -> Self {
        //println!("{raw}");
        let timestamp = 0;
        let line = String::new();
        println!("{}", raw);
        Self { timestamp, line }
    }
}

impl Lyrics {
    fn from_raw(raw: String) -> Self {
        let lines = raw.lines();
        let pretty = lines
            .into_iter()
            .map(|str| Line::from_line(str))
            .collect::<Vec<Line>>();
        let lyrics = Vec::new();
        Self { lyrics }
    }
}

impl List {
    fn cache(&self, cache_dir: &Path, args: &Args, time: u64) -> std::io::Result<()> {
        let artist = args.artist.to_owned().unwrap_or_default();
        let track = args.track.to_owned().unwrap_or_default();

        let file_path = cache_dir.join(format_track(&artist, &track, time));

        let mut file = File::create(file_path)?;
        writeln!(file, "{}", json!(&self))?;
        Ok(())
    }
}

fn build_url(args: &Args, url: &mut String) {
    let mut haystack: String = String::new();
    if let Some(artist) = &args.artist {
        haystack.push_str(&format!(" {}", artist));
    }
    if let Some(track) = &args.track {
        haystack.push_str(&format!(" {}", track));
    }
    //if let Some(album) = &args.album {
    //    &mut haystack.push_str(&format!(" {}", album));
    //}
    url.push_str(&haystack);
    //let body = reqwest::get()
}

async fn get(url: &String, client: &Client) -> Result<List, reqwest::Error> {
    let request = client.get(url).send().await?;
    let text = request.text().await?;

    //println!("{text}");
    let json = from_str(&text).expect("hi");
    //let json: List = from_str(&text).expect("serialize AND deserialize at the same time");

    Ok(json)
}

fn format_track(artist: &String, track: &String, time: u64) -> String {
    let clean = |string: &String| -> String {
        let things = string
            .chars()
            .map(|char| {
                if char.is_alphanumeric() {
                    char.to_ascii_lowercase()
                } else {
                    '-'
                }
            })
            //.take(60)
            .collect::<String>();

        things
            .split('-')
            .filter(|string| !string.is_empty())
            .collect::<Vec<_>>()
            .join("-")
            .chars()
            .take(60)
            .collect()
    };
    format!("{}--{}--{}.lrc", clean(artist), clean(track), time)
}

fn cached(args: &Args, time: u64, cache_dir: &Path) -> Option<List> {
    let artist = args.artist.to_owned().unwrap_or_default();
    let track = args.track.to_owned().unwrap_or_default();

    let file = &cache_dir.join(format_track(&artist, &track, time));

    if !file.exists() {
        return None;
    }

    //println!("{:?}", &file);

    let text = read_to_string(file).expect("read cached file");
    let lyrics = from_str(&text).expect("deserialize cached file");

    Some(lyrics)
}

#[tokio::main]
async fn main() -> Result<(), Box<dyn Error>> {
    static UA: &str = concat!(
        env!("CARGO_PKG_NAME"),
        "/",
        env!("CARGO_PKG_VERSION"),
        " https://github.com/MrFriedOk/focus"
    );

    let base_dirs = BaseDirs::new().expect("get base dirs");
    let cache_dir = &*base_dirs.cache_dir().join("focus/lyrics/");

    create_dir_all(cache_dir)?;

    let mut url: String = String::from("https://lrclib.net/api/search?q=");
    let args = Args::parse();

    let mut stdout = stdout().lock();

    let client = Client::builder().user_agent(UA).build()?;

    let time = args.time;

    build_url(&args, &mut url);

    if let Some(lyrics) = cached(&args, time, cache_dir) {
        writeln!(stdout, "{}", json!(lyrics))?;
        return Ok(());
    }

    let list = get(&url, &client).await?;

    //let lyrics: List = from_str(&body)?;
    //let lyrics = Lyrics::from_raw(body);

    writeln!(stdout, "{}", to_string(&list)?)?;

    list.cache(cache_dir, &args, time)?;
    //lyrics.cache(cache_dir, &args, time)?;

    stdout.flush()?;
    Ok(())
}
