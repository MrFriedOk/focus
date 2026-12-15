use std::io::{BufRead, stdin};

struct App {
    entry: DesktopEntry,
    haystack: String,
}

impl AsRef<str> for App {
    fn as_ref(&self) -> &str {
        &self.haystack
    }
}

use freedesktop_desktop_entry::{DesktopEntry, desktop_entries, get_languages_from_env};
use nucleo_matcher::{
    Config, Matcher,
    pattern::{CaseMatching, Normalization, Pattern},
};

fn weigh(
    entries: &Vec<DesktopEntry>,
    buffer: String,
    matcher: &mut Matcher,
    pattern: &mut Pattern,
) -> Result<Vec<DesktopEntry>, std::io::Error> {
    let items = entries.iter().map(|entry| App {
        entry: entry.to_owned(),
        haystack: entry.to_string(),
    });
    let pattern = pattern.reparse(&buffer).match_list(items, matcher);
    Ok(Vec::new())
}

fn main() -> Result<(), std::io::Error> {
    let mut stdin = stdin().lock().lines();
    //let mut buffer = String::new();

    let locales = get_languages_from_env();
    let entries = desktop_entries(&locales);

    let mut matcher = Matcher::new(Config::DEFAULT.match_paths());

    let mut pattern = Pattern::parse("", CaseMatching::Ignore, Normalization::Smart);

    for line in stdin {
        //buffer = line?
        let out = weigh(&entries, line?, &mut matcher, &mut pattern)?;
        println!("{:?}", out);
    }

    Ok(())
}
