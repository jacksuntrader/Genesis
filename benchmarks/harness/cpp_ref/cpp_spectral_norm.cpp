
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <vector>
static inline double eval_a(int64_t i, int64_t j) {
    int64_t ij = i + j;
    int64_t denom = (ij * (ij + 1)) / 2 + i + 1;
    return 1.0 / static_cast<double>(denom);
}
static void mult_av(const std::vector<double>& v, std::vector<double>& out, int64_t n) {
    for (int64_t i = 0; i < n; ++i) {
        double s = 0.0;
        for (int64_t j = 0; j < n; ++j) s += eval_a(i, j) * v[j];
        out[i] = s;
    }
}
static void mult_atv(const std::vector<double>& v, std::vector<double>& out, int64_t n) {
    for (int64_t i = 0; i < n; ++i) {
        double s = 0.0;
        for (int64_t j = 0; j < n; ++j) s += eval_a(j, i) * v[j];
        out[i] = s;
    }
}
int main() {
    constexpr int64_t n = 2000;
    std::vector<double> u(n, 1.0), v(n, 0.0), tmp(n, 0.0);
    for (int it = 0; it < 10; ++it) {
        mult_av(u, tmp, n); mult_atv(tmp, v, n);
        mult_av(v, tmp, n); mult_atv(tmp, u, n);
    }
    double vbv = 0.0, vv = 0.0;
    for (int64_t i = 0; i < n; ++i) { vbv += u[i] * v[i]; vv += v[i] * v[i]; }
    std::printf("%lld\n", (long long)(std::sqrt(vbv / vv) * 1000000000.0));
    return 0;
}
