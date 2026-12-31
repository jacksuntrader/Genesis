
#include <cstdio>
#include <fstream>
#include <string>
int main() {
    std::ifstream f("/tmp/genesis_std_bench/payload.json", std::ios::binary | std::ios::ate);
    auto sz = f.tellg();
    std::string buf(sz, '\0');
    f.seekg(0);
    f.read(buf.data(), sz);
    bool in_str = false;
    int depth = 0;
    long count = 0;
    for (size_t i = 0; i < buf.size(); ++i) {
        char c = buf[i];
        if (in_str) {
            if (c == '\\') ++i;
            else if (c == '"') in_str = false;
        } else {
            if (c == '"') in_str = true;
            else if (c == '[' || c == '{') { if (depth == 1) ++count; ++depth; }
            else if (c == ']' || c == '}') --depth;
        }
    }
    std::printf("%ld\n", count);
    return 0;
}
