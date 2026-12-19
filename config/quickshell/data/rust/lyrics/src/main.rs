use clap::Parser;
use reqwest::Error;

#[derive(Parser)]
struct Args {
    #[arg(required = true, long)]
    sender: String,
    //#[arg(default_value_t = String::new())]
    #[arg(required = true, long)]
    query: bool,

    #[arg(long)]
    artist: Option<Vec<String>>,

    //#[arg(default_value_t = String::new())]
    #[arg(long)]
    track: Option<Vec<String>>,

    //#[arg(default_value_t = String::new())]
    #[arg(long)]
    album: Option<Vec<String>>,
}

fn get(args: Args, url: String) -> String {
    let mut haystack: String = String::new();
    if let Some(artist) = args.artist {
        let artist = &artist.join("+");
        &mut haystack.push_str(&artist);
    }
    if let Some(track) = args.track {
        let track = &track.join("+");
        &mut haystack.push_str(&track);
    }
    if let Some(album) = args.album {
        let album = &album.join("+");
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
