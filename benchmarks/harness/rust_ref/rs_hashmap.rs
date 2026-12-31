
use std::collections::HashMap;
fn main() {
    let n: i64 = 1_000_000;
    let mut mp = HashMap::with_capacity(n as usize);
    for i in 0..n {
        let k = (i.wrapping_mul(2654435761)) & 2147483647;
        mp.insert(k, i * 3 + 7);
    }
    let mut acc: i64 = 0;
    for i in 0..n {
        let k = (i.wrapping_mul(2654435761)) & 2147483647;
        if let Some(&v) = mp.get(&k) {
            acc += v;
        }
    }
    for i in 0..500_000i64 {
        let k = (i.wrapping_mul(2654435761)) & 2147483647;
        mp.remove(&k);
    }
    println!("{}", acc + (mp.len() as i64));
}
