
#include <cstdint>
#include <cstdio>
#include <unordered_map>
int main() {
    constexpr int64_t n = 1000000;
    std::unordered_map<int64_t, int64_t> mp;
    mp.reserve(n);
    for (int64_t i = 0; i < n; ++i) {
        int64_t k = (i * 2654435761LL) & 2147483647LL;
        mp[k] = i * 3 + 7;
    }
    int64_t acc = 0;
    for (int64_t i = 0; i < n; ++i) {
        int64_t k = (i * 2654435761LL) & 2147483647LL;
        auto it = mp.find(k);
        if (it != mp.end()) acc += it->second;
    }
    for (int64_t i = 0; i < 500000; ++i) {
        int64_t k = (i * 2654435761LL) & 2147483647LL;
        mp.erase(k);
    }
    std::printf("%lld\n", (long long)(acc + (int64_t)mp.size()));
    return 0;
}
