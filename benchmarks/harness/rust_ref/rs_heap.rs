
use std::collections::BinaryHeap;
fn main() {
    let n: usize = 1_000_000;
    let mut h = BinaryHeap::with_capacity(n);
    let mut st: i64 = 42;
    for _ in 0..n {
        st = (st.wrapping_mul(1103515245).wrapping_add(12345)) & 2147483647;
        h.push(st);
    }
    let mut chk: i64 = 0;
    while let Some(top) = h.pop() {
        chk = (chk.wrapping_mul(31).wrapping_add(top)) & 2147483647;
    }
    println!("{}", chk);
}
