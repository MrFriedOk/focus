use std::io::{BufRead, Write as _, stdin, stdout};

use freedesktop_desktop_entry::{DesktopEntry, desktop_entries, get_languages_from_env};
use nucleo_matcher::{
    Config, Matcher,
    pattern::{CaseMatching, Normalization, Pattern},
};
use serde::{Deserialize, Serialize};
use serde_json::to_string;

use crate::OutputKind::Items;

enum OutputKind<'a> {
    Math(f32),
    Items(&'a Output),
}

#[derive(Serialize)]
struct Math {}

#[derive(Serialize, Deserialize)]
struct App {
    //entry: DesktopEntry,
    icon: Option<String>,
    exec: Option<String>,
    haystack: Option<String>,
    name: Option<String>,
    id: String,
}

struct Output {
    apps: Vec<App>,
    entries: Vec<DesktopEntry>,
}

#[derive(Serialize, Deserialize)]
struct Cached {
    app: App,
    frecency: f32,
}

impl Output {
    fn new(apps: Vec<App>, entries: Vec<DesktopEntry>) -> Self {
        Self { apps, entries }
    }

    fn update(
        &mut self,
        line: String,
        matcher: &mut Matcher,
        locales: &[String],
    ) -> Result<(), std::io::Error> {
        let out = weigh(&self.entries, line, matcher, locales)?
            .iter()
            .map(|scored| App::from_scored(scored))
            //.take(10)
            .collect::<Vec<App>>();
        self.clean();
        self.apps = out;
        Ok(())
    }

    fn empty(&mut self, locales: &[String]) {
        let out = self
            .entries
            .iter()
            .map(|entry| App::from_entry(entry, locales))
            .collect::<Vec<App>>();
        self.clean();
        self.apps = out;
    }

    fn clean(&mut self) {
        if self.apps.is_empty() && self.apps.iter().any(|app| app.haystack.is_none()) {
            return;
        }

        self.apps.iter_mut().for_each(|app| app.clean());
    }
}

impl App {
    fn from_entry(entry: &DesktopEntry, locales: &[String]) -> Self {
        let mut haystack = Some(String::new());
        let icon = entry.icon().map(|icon| icon.to_string());
        let name = entry.name(locales).map(|cow| cow.to_string());

        if let Some(name) = &name {
            haystack
                .as_mut()
                .map(|string| string.push_str(&format!("^{}$ ", name)));
        }
        if let Some(comment) = entry.comment(&locales).map(|cow| cow.to_string()) {
            haystack.as_mut().map(|string| string.push_str(&comment));
        }

        //println!("{:?}", haystack);

        Self {
            icon,
            exec: entry.exec().map(|exec| exec.to_string()),
            haystack, //format!("{}{}",), //entry.to_string(),
            name,
            id: entry.appid.to_string(),
        }
    }

    fn from_scored(scored: &(Self, u32)) -> Self {
        Self {
            icon: scored.0.icon.to_owned(),
            exec: scored.0.exec.to_owned(),
            haystack: scored.0.haystack.to_owned(),
            name: scored.0.name.to_owned(),
            id: scored.0.id.to_string(),
        }
    }

    fn clean(&mut self) {
        if self.haystack.is_none() {
            return;
        }

        self.haystack = None //String::new();
    }
}

impl AsRef<str> for App {
    fn as_ref(&self) -> &str {
        if let Some(string) = &self.haystack {
            return &*string;
        } else {
            return "";
        }
    }
}
fn weigh(
    entries: &Vec<DesktopEntry>,
    buffer: String,
    matcher: &mut Matcher,
    locales: &[String],
) -> Result<Vec<(App, u32)>, std::io::Error> {
    let items = entries.iter().map(|entry| App::from_entry(entry, locales));
    let pattern = Pattern::parse(&buffer, CaseMatching::Smart, Normalization::Smart)
        .match_list(items, matcher);

    Ok(pattern)
}

fn meth(line: &String) -> Result<f32, std::io::Error> {
    let mut line = line.split(' ').collect::<String>();
    //println!("{line}");
    Ok(1.)
}

fn read<'a>(
    line: &String,
    locales: &[String],
    output_items: &'a mut Output,
    mut matcher: &mut Matcher,
) -> Result<OutputKind<'a>, std::io::Error> {
    let line = line.to_owned();

    if line.starts_with('=') {
        let product = meth(&line)?;
        return Ok(OutputKind::Math(product));
    }

    //let exact = apps.iter().filter(|app| app.name == Some(line.to_owned()));
    if line.is_empty() {
        output_items.empty(&locales);
    } else {
        output_items.update(line.to_owned(), &mut matcher, &locales)?
    }
    Ok(OutputKind::Items(output_items))
}

fn main() -> Result<(), std::io::Error> {
    let stdin = stdin().lock().lines();
    let mut stdout = stdout().lock();
    //let mut buffer = String::new();

    let locales = get_languages_from_env();
    let entries = desktop_entries(&locales);

    let apps = entries
        .iter()
        .map(|entry| App::from_entry(entry, &locales))
        .collect::<Vec<App>>();
    let mut output_items = Output::new(apps, entries);

    let mut matcher = Matcher::new(Config::DEFAULT);

    output_items.empty(&locales);

    writeln!(
        &mut stdout,
        "{}",
        serde_json::json!({"items":&output_items.apps})
    )?;

    for line in stdin {
        //buffer = line?

        let out_kind = read(&line?, &locales, &mut output_items, &mut matcher)?;

        let out = {
            match out_kind {
                OutputKind::Items(items) => serde_json::json!({"items":&items.apps}),
                OutputKind::Math(product) => serde_json::json!({"meth":&product}),
            }
        };
        writeln!(&mut stdout, "{}", out)?;
        stdout.flush();
    }

    Ok(())
}
