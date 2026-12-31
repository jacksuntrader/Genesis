
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
static void qsort_rec(int64_t *a, int64_t lo, int64_t hi) {
    if (lo >= hi) return;
    int64_t pivot = a[lo + ((hi - lo) >> 1)];
    int64_t i = lo, j = hi;
    while (i <= j) {
        while (a[i] < pivot) i++;
        while (a[j] > pivot) j--;
        if (i <= j) { int64_t t = a[i]; a[i] = a[j]; a[j] = t; i++; j--; }
    }
    if (lo < j) qsort_rec(a, lo, j);
    if (i < hi) qsort_rec(a, i, hi);
}
int main(void) {
    const int64_t n = 2000000;
    int64_t *a = (int64_t *)malloc((size_t)n * sizeof(int64_t));
    int64_t st = 42;
    for (int64_t i = 0; i < n; i++) {
        st = (st * 1103515245LL + 12345LL) & 2147483647LL;
        a[i] = st;
    }
    qsort_rec(a, 0, n - 1);
    int64_t chk = 0;
    for (int64_t i = 0; i < n; i++) chk = (chk * 31LL + a[i]) & 2147483647LL;
    printf("%lld\n", (long long)chk);
    return 0;
}
