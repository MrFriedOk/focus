use std::io::{BufRead, stdin};

use freedesktop_desktop_entry::{DesktopEntry, desktop_entries, get_languages_from_env};
use nucleo_matcher::{Config, Matcher};

fn weigh(
    entries: &Vec<DesktopEntry>,
    buffer: String,
    matcher: &mut Matcher,
) -> Result<Vec<DesktopEntry>, std::io::Error> {
    Ok(Vec::new())
}

fn main() -> Result<(), std::io::Error> {
    let mut stdin = stdin().lock().lines();
    //let mut buffer = String::new();

    let locales = get_languages_from_env();
    let mut entries = desktop_entries(&locales);

    let mut matcher = Matcher::new(Config::DEFAULT.match_paths());

    for line in stdin {
        //buffer = line?
        weigh(&entries, line?, &mut matcher)?;
    }

    Ok(())
}
