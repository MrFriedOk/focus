use std::io::{BufRead, Write as _, stdin, stdout};

use freedesktop_desktop_entry::{DesktopEntry, desktop_entries, get_languages_from_env};
use nucleo_matcher::{
    Config, Matcher,
    pattern::{CaseMatching, Normalization, Pattern},
};
use serde::Serialize;
#[derive(Serialize)]
struct App {
    //entry: DesktopEntry,
    icon: Option<String>,
    exec: String,
    haystack: String,
}

impl App {
    fn from_entry(entry: &DesktopEntry) -> Self {
        Self { icon: entry.icon() }
    }
}

impl AsRef<str> for App {
    fn as_ref(&self) -> &str {
        &self.haystack
    }
}
fn weigh(
    entries: &Vec<DesktopEntry>,
    buffer: String,
    matcher: &mut Matcher,
) -> Result<Vec<DesktopEntry>, std::io::Error> {
    let items = entries.iter().map(|entry| App {
        entry: entry.to_owned(),
        haystack: entry.to_string(),
    });
    let pattern = Pattern::parse(&buffer, CaseMatching::Ignore, Normalization::Smart)
        .match_list(items, matcher);

    Ok(pattern
        .iter()
        .map(|app| app.0.entry.to_owned())
        .collect::<Vec<DesktopEntry>>())
}

fn main() -> Result<(), std::io::Error> {
    let stdin = stdin().lock().lines();
    let mut stdout = stdout().lock();
    //let mut buffer = String::new();

    let locales = get_languages_from_env();
    let mut entries = desktop_entries(&locales);

    let mut matcher = Matcher::new(Config::DEFAULT.match_paths());

    for line in stdin {
        //buffer = line?
        let out = weigh(&entries, line?, &mut matcher)?;
        writeln!(&mut stdout, "{}", out);
    }

    Ok(())
}
