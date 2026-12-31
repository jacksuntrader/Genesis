
#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <vector>
int main() {
    constexpr int64_t n = 2000000;
    std::vector<int64_t> a(n);
    int64_t st = 42;
    for (int64_t i = 0; i < n; ++i) {
        st = (st * 1103515245LL + 12345LL) & 2147483647LL;
        a[i] = st;
    }
    std::sort(a.begin(), a.end());
    int64_t chk = 0;
    for (int64_t x : a) chk = (chk * 31LL + x) & 2147483647LL;
    std::printf("%lld\n", (long long)chk);
    return 0;
}
