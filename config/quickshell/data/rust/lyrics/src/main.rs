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

fn build(args: Args, url: &mut String) {
    let mut haystack: String = String::new();
    if let Some(artist) = args.artist {
        let artist = &artist.split_whitespace().collect::<Vec<_>>().join("+");
        &mut haystack.push_str(&format!("q={}", &artist));
    }
    if let Some(track) = args.track {
        let track = &track.split_whitespace().collect::<Vec<_>>().join("+");
        &mut haystack.push_str(&format!(" {}", track));
    }
    if let Some(album) = args.album {
        let album = &album.split_whitespace().collect::<Vec<_>>().join("+");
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
    let mut url: String = String::from("https://lrclib.net/api/search?");
    let args = Args::parse();

    build(args, &mut url);

    let body = get(&url).await.expect("get");

    println!("{}", body);
}
