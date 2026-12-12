use std::path::{Path, PathBuf};

use clap::Parser;

#[derive(Parser)]
struct Arg {
    #[arg(short, long)]
    path: String,
}

struct Wallpaper {
    path: String,
    thumb: String,
    name: String,
}

fn walk(path: &PathBuf) -> Vec<&PathBuf> {}

fn wallpaper(paths: Vec<&PathBuf>) -> Vec<Wallpaper> {}

fn main() {
    let path = &PathBuf::from(Arg::parse().path);
    let wallpapers: Vec<Wallpaper> = wallpaper(walk(path));
}
