use clap::Parser;
use reqwest::Error;

#[derive(Parser)]
struct Args {
    //#[arg(default_value_t = String::new())]
    artist: Option<String>,

    //#[arg(default_value_t = String::new())]
    track: Option<String>,

    //#[arg(default_value_t = String::new())]
    album: Option<String>,

    #[arg(required = true)]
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
