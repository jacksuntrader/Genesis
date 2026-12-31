
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
typedef struct { int64_t *d; int64_t n; } Heap;
static inline void hpush(Heap *h, int64_t x) {
    int64_t i = h->n++;
    while (i > 0) {
        int64_t p = (i - 1) >> 1;
        if (h->d[p] >= x) break;
        h->d[i] = h->d[p]; i = p;
    }
    h->d[i] = x;
}
static inline int64_t hpop(Heap *h) {
    int64_t top = h->d[0], last = h->d[--h->n], i = 0;
    while (1) {
        int64_t l = (i << 1) + 1;
        if (l >= h->n) break;
        int64_t r = l + 1, c = (r < h->n && h->d[r] > h->d[l]) ? r : l;
        if (last >= h->d[c]) break;
        h->d[i] = h->d[c]; i = c;
    }
    if (h->n > 0) h->d[i] = last;
    return top;
}
int main(void) {
    const int64_t n = 1000000;
    Heap h = { malloc(n * 8), 0 };
    int64_t st = 42;
    for (int64_t i = 0; i < n; i++) {
        st = (st * 1103515245LL + 12345LL) & 2147483647LL;
        hpush(&h, st);
    }
    int64_t chk = 0;
    for (int64_t i = 0; i < n; i++) chk = (chk * 31LL + hpop(&h)) & 2147483647LL;
    printf("%lld\n", (long long)chk);
    return 0;
}
