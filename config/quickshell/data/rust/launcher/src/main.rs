use std::io::{BufRead, stdin};

fn main() {
    let mut stdin = stdin().lock().lines();
    let mut buffer = String::new();

    println!("{:?}", stdin);
}
