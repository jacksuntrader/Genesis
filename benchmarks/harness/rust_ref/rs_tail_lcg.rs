
#[inline(never)]
fn step(n: i64, acc: i64) -> i64 {
    if n == 0 { return acc; }
    step(n - 1, (acc.wrapping_mul(1103515245).wrapping_add(12345)) & 2147483647)
}
fn main() {
    println!("{}", step(50_000_000, 42));
}
