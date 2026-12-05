use std::time::Duration;

fn main() {
    let dur = Duration::from_millis(500);
    loop {
        std::thread::sleep(dur);
        println!("hi")
    }
}
