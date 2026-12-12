use std::{
    fs::{self, File, create_dir_all},
    io::stdout,
    path::{Path, PathBuf},
};

use directories::BaseDirs;

use clap::Parser;
use filetime::FileTime;
use image::{
    ImageFormat, ImageReader,
    imageops::{FilterType, thumbnail},
};
use serde::Serialize;
use std::io::Write;
use walkdir::WalkDir;

const HEIGHT: u32 = 500;
const RATIO: f32 = 16. / 9.;
const WIDTH: u32 = (HEIGHT as f32 * RATIO) as u32;

#[derive(Parser)]
struct Arg {
    #[arg(short, long)]
    path: String,
}
#[derive(Serialize)]
struct Wallpapers {
    wallpapers: Vec<Wallpaper>,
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
        .into_iter().filter(|result| if ImageReader::open(result.expect("check file")).is_ok())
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
        //println!("{:?} does not exist", file);
        let Ok(image) = ImageReader::open(path).expect("open wallpaper").decode() else {
            eprintln!(
                "thumb file failed for {}",
                &path.file_name().unwrap().to_string_lossy().to_string()
            );
            return String::from("null");
        };

        let thumb = thumbnail(&image.to_rgb8(), WIDTH, HEIGHT);
        thumb.save(&file).expect("write the thumbnail file");
    }

    file.to_string_lossy().to_string()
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
    let wallpapers = Wallpapers {
        wallpapers: wallpaper(walk(path)),
    };

    let mut out = stdout().lock();
    let output = serde_json::to_string_pretty(&wallpapers).expect("serialize");

    out.flush().expect("flush stdout");
    writeln!(out, "{}", output).expect("output");
}
