use clap::Parser;

#[derive(Parser)]
struct Arg {
    artist: Option<String>,
    track: Option<String>,
    album: Option<String>,
}

fn main() {
    let args = Arg::parse();
}
