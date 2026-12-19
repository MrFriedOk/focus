use clap::Parser;
use reqwest::Error;
use tokio::{runtime::Runtime, task::spawn_blocking};

#[derive(Parser)]
struct Args {
    #[arg(required = true, long)]
    sender: String,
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
}

struct Line {
    timestamp: i64,
    line: String,
}

struct Lyrics {
    lyrics: Vec<Line>,
}

impl Line {
    fn from_line(raw: &str) -> Self {
        println!("{raw}");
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

fn build(args: Args, url: &mut String) {
    let mut haystack: String = String::new();
    if let Some(artist) = args.artist {
        &mut haystack.push_str(&format!(" {}", &artist));
    }
    if let Some(track) = args.track {
        &mut haystack.push_str(&format!(" {}", track));
    }
    if let Some(album) = args.album {
        &mut haystack.push_str(&format!(" {}", album));
    }
    url.push_str(&haystack);
    //let body = reqwest::get()
}

async fn get(url: &String) -> Result<String, Error> {
    let request = reqwest::get(url).await?;
    let text = request.text().await?;

    Ok(text)
}

#[tokio::main]
async fn main() {
    let mut url: String = String::from("https://lrclib.net/api/search?q=");
    let args = Args::parse();

    build(args, &mut url);

    let body = get(&url).await.expect("get");

    let lyrics = Lyrics::from_raw(body);
}
