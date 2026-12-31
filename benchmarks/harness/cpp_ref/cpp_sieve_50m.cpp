
#include <cstdint>
#include <cstdio>
#include <vector>
int main() {
    constexpr int64_t n = 50000000;
    std::vector<uint8_t> is_comp(n, 0);
    for (int64_t p = 2; p * p < n; ++p) {
        if (!is_comp[p]) {
            for (int64_t j = p * p; j < n; j += p) is_comp[j] = 1;
        }
    }
    int64_t count = 0, sum = 0;
    for (int64_t i = 2; i < n; ++i) {
        if (!is_comp[i]) { ++count; sum += i; }
    }
    std::printf("%lld\n", (long long)(count ^ sum));
    return 0;
}
