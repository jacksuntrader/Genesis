
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
typedef struct { int64_t k, v; uint8_t st; } Slot;
int main(void) {
    const int64_t n = 1000000, cap = 2097152, mask = cap - 1;
    Slot *t = calloc(cap, sizeof(Slot));
    int64_t len = 0;
    for (int64_t i = 0; i < n; i++) {
        int64_t k = (i * 2654435761LL) & 2147483647LL;
        uint64_t h = ((uint64_t)k ^ ((uint64_t)k >> 16)) * 73244475ULL;
        int64_t s = (int64_t)((h ^ (h >> 15)) & mask);
        while (t[s].st == 1 && t[s].k != k) s = (s + 1) & mask;
        if (t[s].st != 1) { t[s].st = 1; t[s].k = k; len++; }
        t[s].v = i * 3 + 7;
    }
    int64_t acc = 0;
    for (int64_t i = 0; i < n; i++) {
        int64_t k = (i * 2654435761LL) & 2147483647LL;
        uint64_t h = ((uint64_t)k ^ ((uint64_t)k >> 16)) * 73244475ULL;
        int64_t s = (int64_t)((h ^ (h >> 15)) & mask);
        while (t[s].st != 0) {
            if (t[s].st == 1 && t[s].k == k) { acc += t[s].v; break; }
            s = (s + 1) & mask;
        }
    }
    for (int64_t i = 0; i < 500000; i++) {
        int64_t k = (i * 2654435761LL) & 2147483647LL;
        uint64_t h = ((uint64_t)k ^ ((uint64_t)k >> 16)) * 73244475ULL;
        int64_t s = (int64_t)((h ^ (h >> 15)) & mask);
        while (t[s].st != 0) {
            if (t[s].st == 1 && t[s].k == k) { t[s].st = 2; len--; break; }
            s = (s + 1) & mask;
        }
    }
    printf("%lld\n", (long long)(acc + len));
    return 0;
}
