use clap::Parser;
use directories::{BaseDirs, UserDirs};
use std::env::{JoinPathsError, current_dir};
use std::io::Write;
use std::path::{Path, PathBuf};

use dominant_color_rs::{Settings, dominant_color};
use image::open;
use material_colors::{
    color::Rgb,
    theme::{Theme, ThemeBuilder},
};
use serde_json::{Error, Serializer, to_string_pretty, to_vec_pretty};

#[derive(Parser, Debug)]
//#[command(version, about, long_about = None)]
struct Args {
    //#[arg(short, long)]
    path: String,
}

struct Color(u8, u8, u8);

impl Color {
    fn from_array(color: [f32; 3]) -> Self {
        Self {
            0: (color[0] * 255.) as u8,
            1: (color[1] * 255.) as u8,
            2: (color[2] * 255.) as u8,
        }
    }
    fn to_hex(&self) -> String {
        let r = self.0;
        let g = self.1;
        let b = self.2;

        format!("#{:02X}{:02X}{:02X}", r, g, b)
    }
    fn to_rgb(&self) -> Rgb {
        //my thing is rgb but it's not Rgb
        Rgb {
            red: self.0,
            green: self.1,
            blue: self.2,
        }
    }
}

fn json(theme: Theme) -> Result<(), Error> {
    let json = to_string_pretty(&theme)?;
    let path = current_dir()
        .expect("open working dir")
        .join("../../json/md3Generated.json");
    let mut file = std::fs::OpenOptions::new()
        .create(true)
        .truncate(true)
        .write(true)
        .open(path)
        .expect("create file");

    writeln!(file, "{}", json).expect("write json to path");
    Ok(())
}

fn color(img: &String) -> Result<Color, image::ImageError> {
    let image = open(img)?;
    let settings = Settings::default();
    let Some(color) = dominant_color(&image, &settings) else {
        panic!()
    };
    Ok(Color::from_array(color))
}

fn kitty(theme: &Theme) -> Result<(), ()> {
    let kitty_conf = BaseDirs::new()
        .ok_or(())?
        .config_dir()
        .join("kitty/themes/palette.conf");

    println!("{:?}", kitty_conf);

    Ok(())
}

fn main() -> Result<(), image::ImageError> {
    //let path = "/home/fried/Wallpapers/hideri.png".to_owned();   i'm gonna leak my wallpaper
    let args = Args::parse();
    let color = color(&args.path)?;
    //let hex = color.to_hex();
    let theme = ThemeBuilder::with_source(color.to_rgb()).build();

    kitty(&theme).expect("kitty config");

    //json(theme).expect("serialize the theme");

    Ok(())
}
