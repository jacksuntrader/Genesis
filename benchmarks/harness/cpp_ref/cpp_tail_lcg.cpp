
#include <cstdint>
#include <cstdio>
__attribute__((noinline))
static int64_t step(int64_t n, int64_t acc) {
    if (n == 0) return acc;
    return step(n - 1, (acc * 1103515245LL + 12345LL) & 2147483647LL);
}
int main() {
    std::printf("%lld\n", (long long)step(50000000, 42));
    return 0;
}
