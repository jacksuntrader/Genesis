
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
int main(void) {
    const int64_t n = 100000000;
    int64_t *a = (int64_t *)malloc((size_t)n * sizeof(int64_t));
    for (int64_t i = 0; i < n; i++) a[i] = (i * 13 + 7) & 255;
    int64_t sum = 0;
    for (int64_t i = 0; i < n; i++) sum += a[i];
    printf("%lld\n", (long long)sum);
    return 0;
}
