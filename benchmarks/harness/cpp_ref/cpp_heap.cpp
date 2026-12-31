
#include <cstdint>
#include <cstdio>
#include <queue>
#include <vector>
int main() {
    constexpr int64_t n = 1000000;
    std::vector<int64_t> storage;
    storage.reserve(n);
    std::priority_queue<int64_t, std::vector<int64_t>> pq(std::less<int64_t>(), std::move(storage));
    int64_t st = 42;
    for (int64_t i = 0; i < n; ++i) {
        st = (st * 1103515245LL + 12345LL) & 2147483647LL;
        pq.push(st);
    }
    int64_t chk = 0;
    for (int64_t i = 0; i < n; ++i) {
        chk = (chk * 31LL + pq.top()) & 2147483647LL;
        pq.pop();
    }
    std::printf("%lld\n", (long long)chk);
    return 0;
}
