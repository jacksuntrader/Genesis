
fn main() {
    let size: i64 = 2000;
    let max_iter: i64 = 200;
    let inv: f64 = 2.0 / (size as f64);
    let mut total: i64 = 0;
    for y in 0..size {
        let ci = (y as f64) * inv - 1.0;
        for x in 0..size {
            let cr = (x as f64) * inv - 1.5;
            let (mut zr, mut zi) = (0.0f64, 0.0f64);
            let mut it: i64 = 0;
            while it < max_iter {
                let zr2 = zr * zr;
                let zi2 = zi * zi;
                if zr2 + zi2 > 4.0 { break; }
                zi = 2.0 * zr * zi + ci;
                zr = zr2 - zi2 + cr;
                it += 1;
            }
            total += it;
        }
    }
    println!("{}", total);
}
