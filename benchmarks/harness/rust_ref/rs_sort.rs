
fn main() {
    let n: usize = 2_000_000;
    let mut a = Vec::with_capacity(n);
    let mut st: i64 = 42;
    for _ in 0..n {
        st = (st.wrapping_mul(1103515245).wrapping_add(12345)) & 2147483647;
        a.push(st);
    }
    a.sort_unstable();
    let mut chk: i64 = 0;
    for &x in &a {
        chk = (chk.wrapping_mul(31).wrapping_add(x)) & 2147483647;
    }
    println!("{}", chk);
}
