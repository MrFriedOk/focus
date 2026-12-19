use clap::Parser;
use reqwest::Error;

#[derive(Parser)]
struct Args {
    artist: Option<String>,
    track: Option<String>,
    #[arg(default_value_t = None)]
    album: Option<String>,
    sender: String,
}

fn get(args: Args, url: String) -> String {
    let url: String = format!("{}", &url);
    //let body = reqwest::get()
    url
}

fn main() {
    let url: String = String::from("https://lrclib.net/api/search");
    let args = Args::parse();

    let body = get(args, url);

    println!("{}", body);
}
