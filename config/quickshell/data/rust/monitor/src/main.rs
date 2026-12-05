use std::time::Duration;

struct System {
    cpu: Cpu,
}

fn main() {
    let dur = Duration::from_millis(500);
    loop {
        let sys = std::thread::sleep(dur);
        println!("hi")
    }
}
