use std::{
    fs,
    path::{Path, PathBuf},
};

use directories::BaseDirs;

use clap::Parser;
use filetime::FileTime;
use image::{ImageReader, imageops::FilterType};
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

fn cache(path: &PathBuf) -> String {
    let cache_dir = BaseDirs::new()
        .expect("get base dirs")
        .cache_dir()
        .join("focus/wallpapers/");
    let metadata = fs::metadata(path).expect("get file metadata");
    let mtime = FileTime::from_last_modification_time(&metadata);

    let mut name = path
        .file_name()
        .expect("get file name")
        .to_string_lossy()
        .to_string();

    name;

    let image = ImageReader::open(path)
        .expect("open wallpaper")
        .decode()
        .expect("decode wallpaper");

    let thumb = image.resize(888, 500, FilterType::Nearest);

    thumb
        .save(cache_dir.join(&name))
        .expect("write the thumbnail file");

    cache_dir.join(name).to_string_lossy().to_string()
}

fn wallpaper(paths: Vec<PathBuf>) -> Vec<Wallpaper> {
    for path in &paths {
        println!("{:?}", path);
    }
    paths
        .iter()
        .map(|path| Wallpaper {
            path: path.to_string_lossy().to_string(),
            thumb: cache(path),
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
