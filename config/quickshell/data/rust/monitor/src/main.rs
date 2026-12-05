use std::time::Duration;

struct Cpu {
    
}

struct Mem {

}

struct Disk {

}

struct System {
    cpu: Cpu,
    mem: Mem,
    disk: Disk,
}

impl Cpu {
    fn new() -> Self {

    }
}

impl Mem {
    fn new() -> Self {

    }
}

impl Disk {
    fn new() -> Self {

    }
}

impl System {
    fn new() -> Self {

    }
}

fn main() {
    let dur = Duration::from_millis(500);
let sys = 
    loop {
        std::thread::sleep(dur);
        println!("hi")
    }
}
