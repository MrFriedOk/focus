struct Wallpaper {
    path: String,
    thumb: String,
    name: String,
}

fn main() {
    let wallpapers: Vec<Wallpaper> = walk();
}
