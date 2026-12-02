use dominant_color_rs::{Settings, dominant_color};
use image::open;
use serde_json::{Error, Result, Serializer};
struct Color(f32, f32, f32);

fn json() -> Result<()> {
    Ok(())
}

fn color(img: &String) -> Result<Color> {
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
