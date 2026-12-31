
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
int main(void) {
    const int64_t n = 1000000;
    int64_t total = 0;
    for (int64_t r = 0; r < 500; r++) {
        int64_t *v = (int64_t *)malloc((size_t)n * sizeof(int64_t));
        for (int64_t i = 0; i < n; i++) v[i] = (i * 17 + r) % 997;
        int64_t s = 0;
        for (int64_t i = 0; i < n; i++) s += v[i];
        total += s;
        free(v);
    }
    printf("%lld\n", (long long)total);
    return 0;
}
