use clap::Parser;
use reqwest::Error;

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

fn get(args: Args, url: String) -> String {
    let mut haystack: String = String::new();
    if let Some(artist) = args.artist {
        let artist = &artist.split_whitespace().collect::<Vec<_>>().join("+");
        &mut haystack.push_str(&format!("={}", &artist));
    }
    if let Some(track) = args.track {
        let track = &track.split_whitespace().collect::<Vec<_>>().join("+");
        &mut haystack.push_str(&format!(" {}", track));
    }
    if let Some(album) = args.album {
        let album = &album.split_whitespace().collect::<Vec<_>>().join("+");
        &mut haystack.push_str(&format!(" {}", album));
    }
    let url: String = format!(
        "{}q{}",
        &url,
        haystack.split_whitespace().collect::<Vec<_>>().join("+")
    );
    //let body = reqwest::get()
    url
}

fn main() {
    let url: String = String::from("https://lrclib.net/api/search?");
    let args = Args::parse();

    let body = get(args, url);

    println!("{}", body);
}
