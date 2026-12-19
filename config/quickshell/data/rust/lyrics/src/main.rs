use std::{fs::read_to_string, io::stdout, path::Path};

use clap::Parser;
use directories::BaseDirs;
use reqwest::{Client, Error};
use serde::{Deserialize, Serialize};
use serde_json::{from_str, json};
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
    #[arg(long)]
    album: Option<String>,

    #[arg(long, required = true)]
    time: u64,
}

#[derive(Serialize, Deserialize)]
struct Line {
    timestamp: u64,
    line: String,
}

#[derive(Serialize, Deserialize)]
struct Lyrics {
    lyrics: Vec<Line>,
}

impl Line {
    fn from_line(raw: &str) -> Self {
        //println!("{raw}");
        let timestamp = 0;
        let line = String::new();
        Self { timestamp, line }
    }
}

impl Lyrics {
    fn from_raw(raw: String) -> Self {
        let lines = raw.lines().collect::<Vec<&str>>();
        let pretty = lines
            .into_iter()
            .map(|str| Line::from_line(str))
            .collect::<Vec<Line>>();
        let lyrics = Vec::new();
        Self { lyrics }
    }
}

fn build(args: &Args, url: &mut String) {
    let mut haystack: String = String::new();
    if let Some(artist) = &args.artist {
        &mut haystack.push_str(&format!(" {}", &artist));
    }
    if let Some(track) = &args.track {
        &mut haystack.push_str(&format!(" {}", track));
    }
    if let Some(album) = &args.album {
        &mut haystack.push_str(&format!(" {}", album));
    }
    url.push_str(&haystack);
    //let body = reqwest::get()
}

async fn get(url: &String, client: &Client) -> Result<String, Error> {
    let request = client.get(url).send().await?;
    let text = request.text().await?;

    Ok(text)
}

fn cached(args: Args, time: u64) -> Option<Lyrics> {
    let clean = |string: String| -> String {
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
    let base_dirs = BaseDirs::new().expect("get base dirs");
    let cache_dir = &*base_dirs.cache_dir().join("focus/lyrics/");

    let artist = args.artist.unwrap_or_default();
    let track = args.track.unwrap_or_default();

    let file = &cache_dir.join(format!("{}--{}--{}.lrc", clean(artist), clean(track), time));

    if !file.exists() {
        return None;
    }

    println!("{:?}", &file);

    let text = read_to_string(file).expect("read cached file");
    let lyrics = from_str(&text).expect("deserialize cached file");

    Some(lyrics)
}

#[tokio::main]
async fn main() -> Result<(), reqwest::Error> {
    static UA: &str = concat!(
        env!("CARGO_PKG_NAME"),
        "/",
        env!("CARGO_PKG_VERSION"),
        " https://github.com/MrFriedOk/focus"
    );

    let mut url: String = String::from("https://lrclib.net/api/search?q=");
    let args = Args::parse();

    let mut stdout = stdout().lock();

    let client = Client::builder().user_agent(UA).build()?;

    let time = args.time;

    build(&args, &mut url);

    if let Some(lyrics) = cached(args, time) {
        let lyrics = json!(lyrics);
        writeln!(stdout, "{}", lyrics).expect("write");
        return Ok(());
    }

    //let body = get(&url, &client).await.expect("get");

    //let lyrics = Lyrics::from_raw(body);

    stdout.flush().expect("flush");
    Ok(())
}
