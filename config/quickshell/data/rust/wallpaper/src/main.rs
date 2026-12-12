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

fn walk(path: &PathBuf) -> Vec<PathBuf> {
    WalkDir::new(path)
        .min_depth(1)
        .into_iter()
        .map(|result| result.expect("open file").path().to_path_buf())
        .collect::<Vec<PathBuf>>()
}

fn wallpaper(paths: Vec<PathBuf>) -> Vec<Wallpaper> {
    for path in &paths {
        println!("{:?}", path);
    }
    paths
        .iter()
        .map(|path| Wallpaper {
            path: path.to_string_lossy().to_string(),
            thumb: String::new(),
            name: path
                .file_name()
                .expect("get file name")
                .to_string_lossy()
                .to_string(),
        })
        .collect::<Vec<Wallpaper>>()
}

fn main() {
    let path = &PathBuf::from(Arg::parse().path);
    let wallpapers: Vec<Wallpaper> = wallpaper(walk(path));
}
