use std::{
    error::Error,
    fs::{File, create_dir_all, read_to_string},
    io::{StdoutLock, stdout},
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
    timestamp: String,
    line: String,
}

#[derive(Serialize)]
enum LyricsKind {
    Plain(String),
    Synced(String),
    None,
}

#[derive(Deserialize, Serialize, Clone)]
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
}

#[derive(Serialize)]
struct Lyrics {
    track: Option<String>,
    artist: Option<String>,
    album: Option<String>,
    lyrics: LyricsKind,
}

#[derive(Deserialize, Serialize)]
struct List(Vec<DynamicLyrics>);

impl DynamicLyrics {
    fn to_lyrics(&self) -> Lyrics {
        let lyrics = self.select_kind();
        Lyrics {
            track: self.track_name.to_owned(),
            artist: self.artist_name.to_owned(),
            album: self.album_name.to_owned(),
            lyrics,
        }
    }

    fn select_kind(&self) -> LyricsKind {
        if self.has_word_sync {
            if let Some(synced) = self.synced_lyrics.to_owned() {
                return LyricsKind::Synced(synced);
            }
            if let Some(plain) = self.plain_lyrics.to_owned() {
                LyricsKind::Plain(plain)
            } else {
                LyricsKind::None
            }
        } else {
            LyricsKind::None
        }
    }
}

impl Line {
    fn from_line(raw: &str) -> Self {
        //println!("{raw}");
        let timestamp = raw
            .chars()
            .take(10)
            .filter(|char| char != &'[' && char != &']')
            .collect::<String>();
        let line = String::new();
        //println!("{}", raw);
        Self { timestamp, line }
    }
}

impl Lyrics {
    fn format(&mut self) {
        match &mut self.lyrics {
            LyricsKind::Plain(lyrics) => lrc_plain(lyrics),
            LyricsKind::Synced(lyrics) => lrc_synced(lyrics),
            LyricsKind::None => (),
        };
    }
}

impl List {
    fn cache(&self, cache_dir: &Path, args: &Args, time: u64) -> std::io::Result<()> {
        let artist = args.artist.to_owned().unwrap_or_default();
        let track = args.track.to_owned().unwrap_or_default();

        let file_path = cache_dir.join(format_track(&artist, &track, time));

        let mut file = File::create(file_path)?;
        writeln!(file, "{}", to_string_pretty(&self)?)?;
        Ok(())
    }

    fn select(&self) -> Result<DynamicLyrics, &str> {
        let lyrics = self.0.first().map(|lrc| lrc.to_owned());
        lyrics.ok_or("empty list")
    }

    fn out(&self, stdout: &mut StdoutLock) -> Result<(), std::io::Error> {
        let dyn_lyrics = self.select().unwrap();
        let mut lyrics = dyn_lyrics.to_lyrics();

        lyrics.format();

        writeln!(stdout, "{}", to_string_pretty(&lyrics)?);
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
    let json = from_str(&text).expect("convert raw to object");
    //let json: List = from_str(&text).expect("serialize AND deserialize at the same time");

    Ok(json)
}

fn lrc_synced(mut lyrics: &mut String) {
    let lines = lyrics
        .lines()
        .map(|str| Line::from_line(str))
        .collect::<Vec<Line>>();
    //let gay = lyrics
    //    .lines()
    //    .map(|str| str.to_string())
    //    .collect::<Vec<String>>();
    //println!("{:?}", gay);
    let json = json!(lines);

    println!("{json}");
    lyrics.clear();
    lyrics.push_str("h");
}

fn lrc_plain(lyrics: &mut String) {
    let lines = lyrics
        .lines()
        .map(|str| str.to_string())
        .collect::<Vec<String>>();

    let json = json!(lines);

    println!("{}", to_string_pretty(&json).expect("h"));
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
    format!("{}--{}--{}.json", clean(artist), clean(track), time)
}

fn cached(args: &Args, time: u64, cache_dir: &Path) -> Result<Option<List>, std::io::Error> {
    let artist = args.artist.to_owned().unwrap_or_default();
    let track = args.track.to_owned().unwrap_or_default();

    let file = &cache_dir.join(format_track(&artist, &track, time));

    if !file.exists() {
        return Ok(None);
    }

    //println!("{:?}", &file);

    let text = read_to_string(file)?;
    let list = from_str(&text)?;

    Ok(Some(list))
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

    if let Some(list) = cached(&args, time, cache_dir)? {
        list.out(&mut stdout)?;
        return Ok(());
    }

    let list = get(&url, &client).await?;

    list.cache(cache_dir, &args, time)?;

    list.out(&mut stdout)?;

    stdout.flush()?;
    Ok(())
}
