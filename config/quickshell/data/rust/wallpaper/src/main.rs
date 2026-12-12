use std::path::{Path, PathBuf};

use clap::Parser;
use walkdir::WalkDir;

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

fn walk(path: &PathBuf) -> Vec<&PathBuf> {
    let paths = WalkDir::new(path)
        .into_iter()
        .map(|result| result.expect("open file").path().to_path_buf())
        .collect::<Vec<PathBuf>>();

    &paths.iter().collect::<Vec<&PathBuf>>().to_owned()
}

fn wallpaper(paths: Vec<&PathBuf>) -> Vec<Wallpaper> {}

fn main() {
    let path = &PathBuf::from(Arg::parse().path);
    let wallpapers: Vec<Wallpaper> = wallpaper(walk(path));
}
