use std::{
    collections::BTreeMap, ffi::OsStr, fs::read_to_string, io::stdout, path::Path, time::Duration,
};

use serde::Serialize;
use serde_json::{to_string, to_string_pretty};
use std::io::Write;

#[derive(Serialize)]
struct Core {
    #[serde[flatten]]
    //content: BTreeMap<String, f32>, i am assuming that things are numbered, but we'll see
    usage: f32,
}

#[derive(Serialize)]
struct Cpu {
    //cpus: [sysinfo::Cpu],
    cpu_global: f32,
    //#[serde[flatten]]
    cores: Vec<Core>,
}
#[derive(Serialize)]
struct Mem {
    used: u64,
    total: u64,
    swap: Swap,
}
#[derive(Serialize)]
struct Disks {
    disks: Vec<Disk>,
}

#[derive(Serialize)]
struct Disk {
    #[serde[flatten]]
    content: BTreeMap<String, DiskInfo>,
}

#[derive(Serialize)]
struct DiskInfo {
    fs: String,
    mp: String,
    total: u64,
    available: u64,
}

#[derive(Serialize)]
struct Swap {
    total: u64,
    used: u64,
}

#[derive(Serialize)]
struct ComponentInfo {
    temp: f32,
}

#[derive(Serialize)]
struct Component {
    content: BTreeMap<String, ComponentInfo>,
}

#[derive(Serialize)]
struct Components {
    components: Vec<Component>,
}

#[derive(Serialize)]
struct System {
    cpu: Cpu,
    mem: Mem,
    disk: Disks,
    //components: Components,
}

impl Components {
    fn new() -> Self {
        Self {
            components: Vec::new(),
        }
    }

    fn update(&mut self, components: &mut sysinfo::Components) {
        components.refresh(true);
        self.components = components
            .iter()
            .map(|component| Component::new(component))
            .collect::<Vec<Component>>();
    }
}

impl Component {
    fn new(component: &sysinfo::Component) -> Self {
        Self {
            content: BTreeMap::from([(
                component.label().to_owned(),
                ComponentInfo::new(&component),
            )]),
        }
    }
}

impl ComponentInfo {
    fn new(component: &sysinfo::Component) -> Self {
        Self {
            temp: component.temperature().unwrap(),
        }
    }
}

impl Swap {
    fn new(sys: &sysinfo::System) -> Self {
        Self {
            total: sys.total_swap(),
            used: sys.used_swap(),
        }
    }
    fn update(&mut self, sys: &sysinfo::System) {
        self.used = sys.used_swap();
    }
}

impl Core {
    fn new() -> Self {
        Self {
            //content: BTreeMap::new(),
            usage: 0.,
        }
    }
}

impl Cpu {
    fn new() -> Self {
        Self {
            cpu_global: 0.,
            cores: Vec::new(),
        }
    }

    fn update(&mut self, sys: &sysinfo::System, cpus: &[sysinfo::Cpu]) {
        self.cpu_global = sys.global_cpu_usage();
        //let cores: BTreeMap<String, f32> = cpus
        //    .iter()
        //    .map(|cpu| (cpu.name().to_owned(), cpu.usage()))
        //    .collect();
        //self.cores.content = cores;
        self.cores = cpus
            .iter()
            .map(|core| Core {
                usage: core.usage(),
            })
            .collect::<Vec<Core>>();
    }
}

impl Mem {
    fn new(sys: &mut sysinfo::System) -> Self {
        sys.refresh_memory();
        Self {
            total: sys.total_memory(), //probably dont need to update this
            used: 0,
            swap: Swap::new(sys),
        }
    }

    fn update(&mut self, sys: &mut sysinfo::System) {
        sys.refresh_memory();
        self.used = sys.used_memory();
        self.swap.update(sys);
    }
}

impl DiskInfo {
    fn new(disk: &sysinfo::Disk) -> Self {
        Self {
            fs: disk.file_system().to_string_lossy().to_string(),
            mp: disk.mount_point().to_string_lossy().to_string(),
            total: disk.total_space(),
            available: disk.available_space(),
        }
    }
}

impl Disks {
    fn new() -> Self {
        let mut disks = sysinfo::Disks::new().unwrap();
        disks.refresh(true);
        Self {
            disks: disks
                .iter()
                .filter(|disk| {
                    disk.file_system()
                        .to_string_lossy()
                        .to_string()
                        .to_lowercase()
                        != "overlay"
                })
                .map(|disk| Disk {
                    content: BTreeMap::from([(
                        disk.name().to_string_lossy().to_string(),
                        DiskInfo::new(disk),
                    )]),
                })
                .collect::<Vec<Disk>>(),
        }
    }
}

impl System {
    fn new(system: &mut sysinfo::System) -> Self {
        Self {
            cpu: Cpu::new(),
            mem: Mem::new(system),
            disk: Disks::new(),
            //components: Components::new(),
        }
    }

    fn update(&mut self, system: &mut sysinfo::System, components: &mut sysinfo::Components) {
        system.refresh_cpu_all();
        self.cpu.update(system, system.cpus());
        self.mem.update(system);
        //self.components.update(components);
    }
}

fn main() {
    let mut system = sysinfo::System::new().unwrap();
    let dur = Duration::from_millis(500); //sysinfo::MINIMUM_CPU_UPDATE_INTERVAL
    let mut sys = System::new(&mut system);
    let mut out = stdout().lock();
    let mut components = sysinfo::Components::new().unwrap();
    loop {
        std::thread::sleep(dur);
        sys.update(&mut system, &mut components);
        let Ok(output) = to_string(&sys) else {
            break;
        };
        // totally not  being lazy on error handling. look, if these commands are failing, then this
        // script doesn't need to be running anyway
        // ok also apparently writeln! is better than println!
        if writeln!(out, "{}", output).is_err() {
            break;
        }

        //safety measure so accurate info gets across
        out.flush().unwrap();
    }
}
