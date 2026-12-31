
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
static const char T[] = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";
int main(void) {
    const size_t n = 33554432;
    uint8_t *b = calloc(n, 1);
    for (size_t i = 0; i < n; i += 4096) b[i] = (uint8_t)((i * 13 + 5) & 255);
    size_t elen = ((n + 2) / 3) * 4;
    uint8_t *enc = malloc(elen);
    size_t si = 0, di = 0;
    while (si + 3 <= n) {
        uint32_t v = ((uint32_t)b[si] << 16) | ((uint32_t)b[si+1] << 8) | b[si+2];
        enc[di] = T[(v >> 18) & 63]; enc[di+1] = T[(v >> 12) & 63];
        enc[di+2] = T[(v >> 6) & 63]; enc[di+3] = T[v & 63];
        si += 3; di += 4;
    }
    if (n - si == 2) {
        uint32_t v = ((uint32_t)b[si] << 8) | b[si+1];
        enc[di] = T[(v >> 10) & 63]; enc[di+1] = T[(v >> 4) & 63];
        enc[di+2] = T[(v & 15) << 2]; enc[di+3] = '=';
    }
    uint8_t D[256] = {0};
    for (int i = 0; i < 64; i++) D[(uint8_t)T[i]] = (uint8_t)i;
    uint8_t *dec = malloc(n);
    si = 0; di = 0;
    while (si < elen) {
        uint32_t v = ((uint32_t)D[enc[si]] << 18) | ((uint32_t)D[enc[si+1]] << 12) |
                     ((uint32_t)D[enc[si+2]] << 6) | D[enc[si+3]];
        dec[di++] = (v >> 16) & 255;
        if (enc[si+2] != '=') dec[di++] = (v >> 8) & 255;
        if (enc[si+3] != '=') dec[di++] = v & 255;
        si += 4;
    }
    int64_t sum = (int64_t)di;
    for (size_t j = 0; j < di; j += 4096) sum += dec[j];
    printf("%lld\n", (long long)sum);
    return 0;
}
