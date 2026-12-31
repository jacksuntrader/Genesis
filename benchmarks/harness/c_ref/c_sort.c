
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
static int cmp64(const void *a, const void *b) {
    int64_t x = *(const int64_t *)a, y = *(const int64_t *)b;
    return (x > y) - (x < y);
}
int main(void) {
    const int64_t n = 2000000;
    int64_t *a = malloc(n * 8);
    int64_t st = 42;
    for (int64_t i = 0; i < n; i++) {
        st = (st * 1103515245LL + 12345LL) & 2147483647LL;
        a[i] = st;
    }
    qsort(a, n, 8, cmp64);
    int64_t chk = 0;
    for (int64_t i = 0; i < n; i++) chk = (chk * 31LL + a[i]) & 2147483647LL;
    printf("%lld\n", (long long)chk);
    return 0;
}
