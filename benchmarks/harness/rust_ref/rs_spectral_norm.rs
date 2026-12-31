
#[inline(always)]
fn eval_a(i: usize, j: usize) -> f64 {
    let ij = (i + j) as i64;
    let denom = (ij * (ij + 1)) / 2 + (i as i64) + 1;
    1.0 / (denom as f64)
}
fn mult_av(v: &[f64], out: &mut [f64], n: usize) {
    for i in 0..n {
        let mut s = 0.0;
        for j in 0..n { s += eval_a(i, j) * v[j]; }
        out[i] = s;
    }
}
fn mult_atv(v: &[f64], out: &mut [f64], n: usize) {
    for i in 0..n {
        let mut s = 0.0;
        for j in 0..n { s += eval_a(j, i) * v[j]; }
        out[i] = s;
    }
}
fn main() {
    let n: usize = 2000;
    let mut u = vec![1.0f64; n];
    let mut v = vec![0.0f64; n];
    let mut tmp = vec![0.0f64; n];
    for _ in 0..10 {
        mult_av(&u, &mut tmp, n); mult_atv(&tmp, &mut v, n);
        mult_av(&v, &mut tmp, n); mult_atv(&tmp, &mut u, n);
    }
    let mut vbv = 0.0;
    let mut vv = 0.0;
    for i in 0..n { vbv += u[i] * v[i]; vv += v[i] * v[i]; }
    println!("{}", ((vbv / vv).sqrt() * 1_000_000_000.0) as i64);
}
