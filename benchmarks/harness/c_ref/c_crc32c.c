
#include <immintrin.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
int main(void) {
    const size_t n = 100000000;
    uint8_t *b = (uint8_t *)calloc(n, 1);
    for (size_t i = 0; i < n; i += 4096) b[i] = (uint8_t)((i * 19 + 7) & 255);
    uint64_t c = 0xFFFFFFFFULL;
    const uint64_t *q = (const uint64_t *)b;
    for (size_t i = 0; i < n / 8; i++) c = _mm_crc32_u64(c, q[i]);
    printf("%u\n", (uint32_t)~c);
    return 0;
}
