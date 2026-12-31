
use std::fs;
fn main() {
    let buf = fs::read("/tmp/genesis_std_bench/payload.json").unwrap();
    let mut in_str = false;
    let mut depth: i32 = 0;
    let mut count: i64 = 0;
    let mut i: usize = 0;
    while i < buf.len() {
        let c = buf[i];
        if in_str {
            if c == b'\\' { i += 1; }
            else if c == b'"' { in_str = false; }
        } else {
            if c == b'"' { in_str = true; }
            else if c == b'[' || c == b'{' { if depth == 1 { count += 1; } depth += 1; }
            else if c == b']' || c == b'}' { depth -= 1; }
        }
        i += 1;
    }
    println!("{}", count);
}
