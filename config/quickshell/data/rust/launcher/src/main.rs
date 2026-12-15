use std::io::{BufRead, Write as _, stdin, stdout};

use freedesktop_desktop_entry::{DesktopEntry, desktop_entries, get_languages_from_env};
use nucleo_matcher::{
    Config, Matcher,
    pattern::{CaseMatching, Normalization, Pattern},
};
use serde::Serialize;
use serde_json::to_string_pretty;
#[derive(Serialize)]
struct App {
    //entry: DesktopEntry,
    icon: Option<String>,
    exec: Option<String>,
    haystack: Option<String>,
}

impl App {
    fn from_entry(entry: &DesktopEntry) -> Self {
        Self {
            icon: entry.icon().map(|icon| icon.to_string()),
            exec: entry.exec().map(|exec| exec.to_string()),
            haystack: Some(entry.to_string()),
        }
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
) -> Result<Vec<(App, u32)>, std::io::Error> {
    let items = entries.iter().map(|entry| App::from_entry(entry));
    let pattern = Pattern::parse(&buffer, CaseMatching::Ignore, Normalization::Smart)
        .match_list(items, matcher);

    Ok(pattern)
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
        let out = weigh(&entries, line?, &mut matcher)?
            .iter_mut()
            .map(|scored| scored.0)
            .map(|app| app.haystack = None);
        let out_pretty = to_string_pretty(&out)?;
        writeln!(&mut stdout, "{}", out_pretty)?;
    }

    Ok(())
}
