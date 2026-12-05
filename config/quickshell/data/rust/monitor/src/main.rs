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
    system: sysinfo::System,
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

    fn update(&mut self, sys: &sysinfo::System) {
        let file = read_to_string(&self.path).unwrap();
        let lines = file.s().collect::<String>();
        println!("{:?}", lines)
    }
}

impl Mem {
    fn new() -> Self {
        Self {
            path: String::from("/proc/meminfo"),
        }
    }

    fn update(&mut self, sys: &sysinfo::System) {}
}

impl Disk {
    fn new() -> Self {
        Self {
            path: String::from("/proc/diskstats"),
        }
    }

    fn update(&mut self, sys: &sysinfo::System) {}
}

impl System {
    fn new() -> Self {
        Self {
            system: sysinfo::System::new().unwrap(),
            cpu: Cpu::new(),
            mem: Mem::new(),
            disk: Disk::new(),
        }
    }

    fn update(&mut self) {
        self.cpu.update(&self.system);
        self.mem.update(&self.system);
        self.disk.update(&self.system);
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
