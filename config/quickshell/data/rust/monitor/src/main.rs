use std::{fs::read_to_string, path::Path, time::Duration};

struct Cpu {
    path: String,
    cores: Vec<String>,
}

struct Mem {
    path: String,
}

struct Disk {
    path: String,
}

struct System {
    cpu: Cpu,
    mem: Mem,
    disk: Disk,
}

impl Cpu {
    fn new() -> Self {
        Self {
            path: String::from("/proc/stat"),
            cores: Vec::new(),
        }
    }

    fn update(&mut self) {
        let file = read_to_string(&self.path);
        println!("{:?}", file)
    }
}

impl Mem {
    fn new() -> Self {
        Self {
            path: String::from("/proc/meminfo"),
        }
    }
}

impl Disk {
    fn new() -> Self {
        Self {
            path: String::from("/proc/diskstats"),
        }
    }
}

impl System {
    fn new() -> Self {
        Self {
            cpu: Cpu::new(),
            mem: Mem::new(),
            disk: Disk::new(),
        }
    }

    fn update(&mut self) {
        self.cpu.update();
        self.mem.update();
        self.disk.update();
    }
}

fn main() {
    let dur = Duration::from_millis(500);
    let mut sys = System::new();
    loop {
        std::thread::sleep(dur);
        sys.update();
        println!("hi")
    }
}
