use dominant_color_rs::{Settings, dominant_color};
use image::open;
use serde_json::{Error, Serializer};

struct Color(f32, f32, f32);

impl Color {
    fn from_array(color: [f32; 3]) -> Self {
        Self {
            0: color[0],
            1: color[1],
            2: color[2],
        }
    }
}

fn json() -> Result<(), Error> {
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

fn main() -> std::io::Result<()> {
    let path = "/home/fried/Wallpapers/reimu.png".to_owned();
    let color = color(&path);
    println!("{:?}", color);
    Ok(())
}
