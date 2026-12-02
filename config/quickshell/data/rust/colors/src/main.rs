use dominant_color_rs::{Settings, dominant_color};
use image::open;
use serde_json::{Error, Serializer};
struct Color(f32, f32, f32);

fn json() -> Result<(), Error> {
    Ok(())
}

fn color(img: &String) -> Result<Color, image::ImageError> {
    let image = open(img)?;
    let settings = Settings::default();
    let Some(color) = dominant_color(&image, &settings) else {
        panic!()
    };
    Ok()
}

fn main() -> std::io::Result<()> {
    Ok(())
}
