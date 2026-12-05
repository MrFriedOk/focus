use std::{fs::read_to_string, path::Path, time::Duration};

struct Cpu {
    cpus: [sysinfo::Cpu],
}

struct Mem {
    used: u64,
    free: u64,
    total: u64,
}

struct Disk {}

struct System {
    system: sysinfo::System,
    cpu: Cpu,
    mem: Mem,
    disk: Disk,
}

impl Cpu {
    fn new(sys: &sysinfo::System) -> Self {
        Self {
            cpus: sys.cpus().to_owned(),
        }
    }

    fn update(&mut self, sys: &mut sysinfo::System) {
        sys.refresh_cpu_all();
    }
}

impl Mem {
    fn new(sys: &sysinfo::System) -> Self {
        Self {
            total: sys.total_memory(), //probably dont need to update this
            free: 0,
            used: 0,
        }
    }

    fn update(&mut self, sys: &mut sysinfo::System) {
        sys.refresh_memory();
        self.used = sys.used_memory();
        self.free = sys.free_memory();
    }
}

impl Disk {
    fn new() -> Self {
        Self {}
    }

    fn update(&mut self) {}
}

impl System {
    fn new() -> Self {
        let system = sysinfo::System::new().unwrap();
        Self {
            cpu: Cpu::new(),
            mem: Mem::new(&system),

            system,
            disk: Disk::new(),
        }
    }

    fn update(&mut self) {
        self.cpu.update(&mut self.system);
        self.mem.update(&mut self.system);
        self.disk.update();
    }
}

fn main() {
    let dur = Duration::from_millis(500);
    let mut sys = System::new();
    loop {
        std::thread::sleep(dur);
        sys.update();
    }
}
