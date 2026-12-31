
#include <stdint.h>
#include <stdio.h>
static inline int64_t csteps(int64_t start) {
    int64_t n = start, steps = 0;
    while (n != 1) {
        if ((n & 1) == 0) n >>= 1;
        else n = n * 3 + 1;
        steps++;
    }
    return steps;
}
int main(void) {
    int64_t total = 0;
    for (int64_t i = 1; i <= 1000000; i++) total += csteps(i);
    printf("%lld\n", (long long)total);
    return 0;
}
