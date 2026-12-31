
const SOLAR_MASS: f64 = 39.47841760435743;
const DAYS: f64 = 365.24;
#[derive(Clone, Copy)]
struct Body { x: f64, y: f64, z: f64, vx: f64, vy: f64, vz: f64, mass: f64 }
fn energy(bs: &[Body; 5]) -> f64 {
    let mut e = 0.0;
    for i in 0..5 {
        e += 0.5 * bs[i].mass * (bs[i].vx*bs[i].vx + bs[i].vy*bs[i].vy + bs[i].vz*bs[i].vz);
        for j in (i+1)..5 {
            let dx = bs[i].x - bs[j].x;
            let dy = bs[i].y - bs[j].y;
            let dz = bs[i].z - bs[j].z;
            e -= (bs[i].mass * bs[j].mass) / (dx*dx + dy*dy + dz*dz).sqrt();
        }
    }
    e
}
fn advance(bs: &mut [Body; 5], dt: f64) {
    for i in 0..5 {
        for j in (i+1)..5 {
            let dx = bs[i].x - bs[j].x;
            let dy = bs[i].y - bs[j].y;
            let dz = bs[i].z - bs[j].z;
            let d2 = dx*dx + dy*dy + dz*dz;
            let mag = dt / (d2 * d2.sqrt());
            let mj = bs[j].mass * mag;
            let mi = bs[i].mass * mag;
            bs[i].vx -= dx * mj; bs[i].vy -= dy * mj; bs[i].vz -= dz * mj;
            bs[j].vx += dx * mi; bs[j].vy += dy * mi; bs[j].vz += dz * mi;
        }
    }
    for i in 0..5 {
        bs[i].x += dt * bs[i].vx; bs[i].y += dt * bs[i].vy; bs[i].z += dt * bs[i].vz;
    }
}
fn main() {
    let mut bs = [
        Body { x:0.0,y:0.0,z:0.0,vx:0.0,vy:0.0,vz:0.0,mass:SOLAR_MASS },
        Body { x:4.84143144246472090,y:-1.16032004402742839,z:-0.103622044471123109,vx:0.00166007664274403694*DAYS,vy:0.00769901118419740425*DAYS,vz:-0.0000690460016972063023*DAYS,mass:0.000954791938424326609*SOLAR_MASS },
        Body { x:8.34336671824457987,y:4.12479856412430479,z:-0.403523417114321381,vx:-0.00276742510726862411*DAYS,vy:0.00499852801234917238*DAYS,vz:0.0000230417297573763929*DAYS,mass:0.000285885980666130812*SOLAR_MASS },
        Body { x:12.8943695621391310,y:-15.1111514016986312,z:-0.223307578892655734,vx:0.00296460137564761618*DAYS,vy:0.00237847173959480950*DAYS,vz:-0.0000296589568540237556*DAYS,mass:0.0000436624404335156298*SOLAR_MASS },
        Body { x:15.3796971148509165,y:-25.9193146099879641,z:0.179258772950371181,vx:0.00268067772490389322*DAYS,vy:0.00162824170038242295*DAYS,vz:-0.0000951592254519715870*DAYS,mass:0.0000515138902046611451*SOLAR_MASS },
    ];
    let (mut px, mut py, mut pz) = (0.0, 0.0, 0.0);
    for i in 0..5 { px += bs[i].vx*bs[i].mass; py += bs[i].vy*bs[i].mass; pz += bs[i].vz*bs[i].mass; }
    bs[0].vx = -px/SOLAR_MASS; bs[0].vy = -py/SOLAR_MASS; bs[0].vz = -pz/SOLAR_MASS;
    let e0 = energy(&bs);
    for _ in 0..5_000_000 { advance(&mut bs, 0.01); }
    let e1 = energy(&bs);
    println!("{}", ((e0 * 1e8) as i64) + ((e1 * 1e8) as i64));
}
