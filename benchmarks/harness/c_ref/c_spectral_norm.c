
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
static inline double eval_a(int64_t i, int64_t j) {
    int64_t ij = i + j;
    int64_t denom = (ij * (ij + 1)) / 2 + i + 1;
    return 1.0 / (double)denom;
}
static void mult_av(const double *v, double *out, int64_t n) {
    for (int64_t i = 0; i < n; i++) {
        double s = 0.0;
        for (int64_t j = 0; j < n; j++) s += eval_a(i, j) * v[j];
        out[i] = s;
    }
}
static void mult_atv(const double *v, double *out, int64_t n) {
    for (int64_t i = 0; i < n; i++) {
        double s = 0.0;
        for (int64_t j = 0; j < n; j++) s += eval_a(j, i) * v[j];
        out[i] = s;
    }
}
int main(void) {
    const int64_t n = 2000;
    double *u = malloc(n * 8), *v = malloc(n * 8), *tmp = malloc(n * 8);
    for (int64_t i = 0; i < n; i++) { u[i] = 1.0; v[i] = 0.0; tmp[i] = 0.0; }
    for (int it = 0; it < 10; it++) {
        mult_av(u, tmp, n); mult_atv(tmp, v, n);
        mult_av(v, tmp, n); mult_atv(tmp, u, n);
    }
    double vbv = 0.0, vv = 0.0;
    for (int64_t i = 0; i < n; i++) { vbv += u[i] * v[i]; vv += v[i] * v[i]; }
    printf("%lld\n", (long long)(sqrt(vbv / vv) * 1000000000.0));
    return 0;
}
