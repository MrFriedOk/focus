use clap::Parser;
use reqwest::Error;

#[derive(Parser)]
struct Args {
    #[arg(required = true)]
    sender: String,
    //#[arg(default_value_t = String::new())]
    artist: Option<String>,

    //#[arg(default_value_t = String::new())]
    track: Option<String>,

    //#[arg(default_value_t = String::new())]
    album: Option<String>,
}

fn get(args: Args, url: String) -> String {
    let mut haystack: String = String::new();
    if let Some(artist) = args.artist {
        &mut haystack.push_str(&artist);
    }
    if let Some(track) = args.track {
        &mut haystack.push_str(&track);
    }
    if let Some(album) = args.album {
        &mut haystack.push_str(&album);
    }
    let url: String = format!("{}?q{}", &url, haystack);
    //let body = reqwest::get()
    url
}

fn main() {
    let url: String = String::from("https://lrclib.net/api/search");
    let args = Args::parse();

    let body = get(args, url);

    println!("{}", body);
}
