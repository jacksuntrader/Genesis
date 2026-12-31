
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#define SOLAR_MASS 39.47841760435743
#define DAYS 365.24
typedef struct { double x, y, z, vx, vy, vz, mass; } Body;
static double energy(const Body *bs) {
    double e = 0.0;
    for (int i = 0; i < 5; i++) {
        e += 0.5 * bs[i].mass * (bs[i].vx*bs[i].vx + bs[i].vy*bs[i].vy + bs[i].vz*bs[i].vz);
        for (int j = i + 1; j < 5; j++) {
            double dx = bs[i].x - bs[j].x, dy = bs[i].y - bs[j].y, dz = bs[i].z - bs[j].z;
            e -= (bs[i].mass * bs[j].mass) / sqrt(dx*dx + dy*dy + dz*dz);
        }
    }
    return e;
}
static void advance(Body *bs, double dt) {
    for (int i = 0; i < 5; i++) {
        for (int j = i + 1; j < 5; j++) {
            double dx = bs[i].x - bs[j].x, dy = bs[i].y - bs[j].y, dz = bs[i].z - bs[j].z;
            double d2 = dx*dx + dy*dy + dz*dz;
            double mag = dt / (d2 * sqrt(d2));
            double mj = bs[j].mass * mag, mi = bs[i].mass * mag;
            bs[i].vx -= dx * mj; bs[i].vy -= dy * mj; bs[i].vz -= dz * mj;
            bs[j].vx += dx * mi; bs[j].vy += dy * mi; bs[j].vz += dz * mi;
        }
    }
    for (int i = 0; i < 5; i++) {
        bs[i].x += dt * bs[i].vx; bs[i].y += dt * bs[i].vy; bs[i].z += dt * bs[i].vz;
    }
}
int main(void) {
    Body bs[5] = {
        {0,0,0,0,0,0,SOLAR_MASS},
        {4.84143144246472090,-1.16032004402742839,-0.103622044471123109,0.00166007664274403694*DAYS,0.00769901118419740425*DAYS,-0.0000690460016972063023*DAYS,0.000954791938424326609*SOLAR_MASS},
        {8.34336671824457987,4.12479856412430479,-0.403523417114321381,-0.00276742510726862411*DAYS,0.00499852801234917238*DAYS,0.0000230417297573763929*DAYS,0.000285885980666130812*SOLAR_MASS},
        {12.8943695621391310,-15.1111514016986312,-0.223307578892655734,0.00296460137564761618*DAYS,0.00237847173959480950*DAYS,-0.0000296589568540237556*DAYS,0.0000436624404335156298*SOLAR_MASS},
        {15.3796971148509165,-25.9193146099879641,0.179258772950371181,0.00268067772490389322*DAYS,0.00162824170038242295*DAYS,-0.0000951592254519715870*DAYS,0.0000515138902046611451*SOLAR_MASS},
    };
    double px=0,py=0,pz=0;
    for (int i=0;i<5;i++){ px+=bs[i].vx*bs[i].mass; py+=bs[i].vy*bs[i].mass; pz+=bs[i].vz*bs[i].mass; }
    bs[0].vx = -px/SOLAR_MASS; bs[0].vy = -py/SOLAR_MASS; bs[0].vz = -pz/SOLAR_MASS;
    double e0 = energy(bs);
    for (int s=0;s<5000000;s++) advance(bs, 0.01);
    double e1 = energy(bs);
    printf("%lld\n", (long long)(e0*1e8) + (long long)(e1*1e8));
    return 0;
}
