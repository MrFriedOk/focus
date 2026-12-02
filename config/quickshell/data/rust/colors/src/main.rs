use std::path::Path;

use clap::Parser;

use dominant_color_rs::{Settings, dominant_color};
use image::open;
use serde_json::{Error, Serializer};

#[derive(Parser, Debug)]
#[command(version, about, long_about = None)]
struct Args {
    #[arg(short, long)]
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
    fn to_hex(self) -> String {
        let r = self.0;
        let g = self.1;
        let b = self.2;

        format!("#{:02X}{:02X}{:02X}", r, g, b)
    }
}

fn json() -> Result<(), Error> {
    Ok(())
}

fn color(img: &String) -> Result<Color, image::ImageError> {
    let path = Args::parse();
    let image = open(path)?;
    let settings = Settings::default();
    let Some(color) = dominant_color(&image, &settings) else {
        panic!()
    };
    println!("{:?}", color);
    Ok(Color::from_array(color))
}

fn main() -> Result<(), image::ImageError> {
    //let path = "/home/fried/Wallpapers/hideri.png".to_owned();   i'm gonna leak my wallpaper
    let path = "";
    if Path::new(&path).exists() {
        println!("hi")
    }
    let color = color(&path)?;
    let hex = color.to_hex();
    println!("{}", hex);
    Ok(())
}
