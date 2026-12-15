use std::io::{BufRead, stdin};

use freedesktop_desktop_entry::{DesktopEntry, desktop_entries, get_languages_from_env};

fn weight(entries: &mut Vec<DesktopEntry>, buffer: String) -> Result<()> {}

fn main() -> Result<(), std::io::Error> {
    let mut stdin = stdin().lock().lines();
    let mut buffer = String::new();

    let locales = get_languages_from_env();
    let mut entries = desktop_entries(&locales);

    for line in stdin {
        buffer = line?
    }
    Ok(())
}
