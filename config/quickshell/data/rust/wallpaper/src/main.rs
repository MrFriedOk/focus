use std::{
    fs::{self, File, create_dir_all},
    path::{Path, PathBuf},
};

use directories::BaseDirs;

use clap::Parser;
use filetime::FileTime;
use image::{ImageFormat, ImageReader, imageops::FilterType};
use serde::Serialize;
use walkdir::WalkDir;

#[derive(Parser)]
struct Arg {
    #[arg(short, long)]
    path: String,
}

#[derive(Serialize)]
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

    let name = format!(
        "{}{}",
        mtime,
        path.file_name().expect("get file name").to_string_lossy()
    );

    create_dir_all(&cache_dir).expect("create cache dir");

    let file = cache_dir.join(&name);

    if !file.exists() {
        println!("{:?} does not exist", file);
        let Ok(image) = ImageReader::open(path).expect("open wallpaper").decode() else {
            return String::from("null");
        };

        let thumb = image.resize(888, 500, FilterType::Nearest);
        thumb
            .write_to(
                File::create_new(&file).expect("create new file to hold thumbnail"),
                ImageFormat::Jpeg,
            )
            .expect("write the thumbnail file");
    }

    name.to_string()
}

fn wallpaper(paths: Vec<PathBuf>) -> Vec<Wallpaper> {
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
    println!("{:?}", serde_json::to_string_pretty(&wallpapers));
}
