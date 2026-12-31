
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
int main(void) {
    FILE *f = fopen("/tmp/genesis_std_bench/payload.json", "rb");
    fseek(f, 0, SEEK_END); long sz = ftell(f); fseek(f, 0, SEEK_SET);
    char *buf = malloc(sz + 1); fread(buf, 1, sz, f); fclose(f);
    int in_str = 0, depth = 0; long count = 0;
    for (long i = 0; i < sz; i++) {
        char c = buf[i];
        if (in_str) {
            if (c == '\\') i++;
            else if (c == '"') in_str = 0;
        } else {
            if (c == '"') in_str = 1;
            else if (c == '[' || c == '{') { if (depth == 1) count++; depth++; }
            else if (c == ']' || c == '}') depth--;
        }
    }
    printf("%ld\n", count);
    return 0;
}
