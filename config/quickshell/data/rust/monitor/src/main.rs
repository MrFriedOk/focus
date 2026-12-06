use std::{collections::BTreeMap, fs::read_to_string, path::Path, time::Duration};

use serde::Serialize;
use serde_json::to_string_pretty;
use sysinfo::Disks;

#[derive(Serialize)]
struct Core {
    #[serde[flatten]]
    content: BTreeMap<String, f32>,
}

#[derive(Serialize)]
struct Cpu {
    //cpus: [sysinfo::Cpu],
    cpu_global: f32,
    cores: Core,
}
#[derive(Serialize)]
struct Mem {
    used: u64,
    free: u64,
    total: u64,
}
#[derive(Serialize)]
struct Disk {
    #[serde[flatten]]
    disks: BTreeMap<String, DiskInfo>
}

#[derive(Serialize)]
struct DiskInfo {
    name: String,
    fs: String,
    mp: String,
    total: u64,
    available: u64,
}

#[derive(Serialize)]
struct System {
    cpu: Cpu,
    mem: Mem,
    disk: Disk,
}

impl Core {
    fn new() -> Self {
        Self {
            content: BTreeMap::new(),
        }
    }
}

impl Cpu {
    fn new() -> Self {
        Self {
            cpu_global: 0.,
            //names: String::new(),
            cores: Core::new(),
        }
    }

    fn update(&mut self, sys: &sysinfo::System, cpus: &[sysinfo::Cpu]) {
        self.cpu_global = sys.global_cpu_usage();
        let cores: BTreeMap<String, f32> = cpus
            .iter()
            .map(|cpu| (cpu.name().to_owned(), cpu.usage()))
            .collect();
        self.cores.content = cores;
        //self.names = cpus
        //    .iter()
        //    .map(|cpu| cpu.name().to_owned())
        //    .collect::<String>();
    }
}

impl Mem {
    fn new(sys: &mut sysinfo::System) -> Self {
        sys.refresh_memory();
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
        let disks = Disks::new().unwrap();
        disks.refresh();
        disks.iter().map(|disk| )
        Self {}
    }

    //fn update(&mut self) {}
}

impl System {
    fn new(system: &mut sysinfo::System) -> Self {
        Self {
            cpu: Cpu::new(),
            mem: Mem::new(system),

            disk: Disk::new(),
        }
    }

    fn update(&mut self, system: &mut sysinfo::System) {
        system.refresh_cpu_all();
        self.cpu.update(system, system.cpus());
        self.mem.update(system);
        //self.disk.update();
    }
}

fn main() {
    let mut system = sysinfo::System::new().unwrap();
    let dur = Duration::from_millis(500);
    let mut sys = System::new(&mut system);
    //system.refresh_all();
    loop {
        std::thread::sleep(dur);
        sys.update(&mut system);
        let output = to_string_pretty(&sys).unwrap();
        // totally not  being lazy on error handling. look, if these commands are failing, then this
        // script doesn't need to be running anyway
        println!("{}", output);
    }
}
