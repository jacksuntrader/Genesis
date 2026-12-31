
fn main() {
    let n: usize = 50_000_000;
    let mut is_comp = vec![0u8; n];
    let mut p: usize = 2;
    while p * p < n {
        if is_comp[p] == 0 {
            let mut j = p * p;
            while j < n {
                is_comp[j] = 1;
                j += p;
            }
        }
        p += 1;
    }
    let mut count: i64 = 0;
    let mut sum: i64 = 0;
    for i in 2..n {
        if is_comp[i] == 0 {
            count += 1;
            sum += i as i64;
        }
    }
    println!("{}", count ^ sum);
}
