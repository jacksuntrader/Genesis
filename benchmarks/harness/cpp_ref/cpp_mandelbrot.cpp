
#include <cstdint>
#include <cstdio>
int main() {
    constexpr int64_t size = 2000, max_iter = 200;
    constexpr double inv = 2.0 / static_cast<double>(size);
    int64_t total = 0;
    for (int64_t y = 0; y < size; ++y) {
        double ci = static_cast<double>(y) * inv - 1.0;
        for (int64_t x = 0; x < size; ++x) {
            double cr = static_cast<double>(x) * inv - 1.5, zr = 0.0, zi = 0.0;
            int64_t it = 0;
            while (it < max_iter) {
                double zr2 = zr * zr, zi2 = zi * zi;
                if (zr2 + zi2 > 4.0) break;
                zi = 2.0 * zr * zi + ci;
                zr = zr2 - zi2 + cr;
                ++it;
            }
            total += it;
        }
    }
    std::printf("%lld\n", (long long)total);
    return 0;
}
