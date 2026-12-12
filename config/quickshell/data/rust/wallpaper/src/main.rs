use clap::Parser;

#[derive(Parser)]
struct Arg {
    #[arg(short, long)]
    path: Sring,
}

struct Wallpaper {
    path: String,
    thumb: String,
    name: String,
}

fn walk() -> Vec<Path> {}

fn main() {
    let wallpapers: Vec<Wallpaper> = walk();
}
