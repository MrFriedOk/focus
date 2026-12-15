use std::io::{BufRead, stdin};

fn main() -> Result<(), std::io::Error> {
    let mut stdin = stdin().lock().lines();
    let mut buffer = String::new();

    for line in stdin {
        buffer = line?
    }
    Ok(())
}
