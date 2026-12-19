use clap::Parser;
use reqwest::Error;


#[derive(Parser)]
struct Args {
    artist: Option<String>,
    track: Option<String>,
    album: Option<String>,
    sender: String,
}

fn get(args: Args, url: &str) -> Result<&str, Error> {}

fn main() {

    let url: &str = "https://lrclib.net/api/search"
    let args = Args::parse();

    let body = get(args,url).expect("get");
}
