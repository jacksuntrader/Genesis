
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
int main(void) {
    const int64_t n = 50000000;
    uint8_t *is_comp = (uint8_t *)calloc((size_t)n, 1);
    for (int64_t p = 2; p * p < n; p++) {
        if (!is_comp[p]) {
            for (int64_t j = p * p; j < n; j += p) is_comp[j] = 1;
        }
    }
    int64_t count = 0, sum = 0;
    for (int64_t i = 2; i < n; i++) {
        if (!is_comp[i]) { count++; sum += i; }
    }
    printf("%lld\n", (long long)(count ^ sum));
    return 0;
}
