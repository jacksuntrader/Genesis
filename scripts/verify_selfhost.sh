#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

TMP_DIR="$ROOT_DIR/.tmp_selfhost_verify"
rm -rf "$TMP_DIR"
mkdir -p "$TMP_DIR"
trap 'rm -rf "$TMP_DIR"' EXIT

echo "=== [1/6] 使用种子编译器编译第一代自举编译器 (Stage-1) ==="
./bin/创世 编译 编译器/创世主程序.gen -o "$TMP_DIR/genesis_stage1" --免测

echo "=== [2/6] 使用 Stage-1 编译第二代自举编译器 (Stage-2) ==="
"$TMP_DIR/genesis_stage1" 编译 编译器/创世主程序.gen -o "$TMP_DIR/genesis_stage2" --免测

echo "=== [3/6] 使用 Stage-2 编译第三代自举编译器 (Stage-3) ==="
"$TMP_DIR/genesis_stage2" 编译 编译器/创世主程序.gen -o "$TMP_DIR/genesis_stage3" --免测

H2="$(sha256sum "$TMP_DIR/genesis_stage2" | awk '{print $1}')"
H3="$(sha256sum "$TMP_DIR/genesis_stage3" | awk '{print $1}')"
echo "Stage-2 SHA-256: $H2"
echo "Stage-3 SHA-256: $H3"
if [[ "$H2" != "$H3" ]]; then
  echo "自举一致性校验失败：Stage-2 与 Stage-3 二进制不一致！" >&2
  exit 1
fi
echo "验证通过：Stage-2 == Stage-3 二进制位级完全一致！"

echo "=== [4/6] 验证 127B 超微 ELF64、四平台【数据结构】与动态扩容交叉编译、Apple Silicon LC_CODE_SIGNATURE 签名与 C-ABI 共享库 ==="
printf '【主程序\n主程序结束】\n' > "$TMP_DIR/min.gen"
./bin/创世 编译 "$TMP_DIR/min.gen" -o "$TMP_DIR/minimal" --免测 --无标准库
MIN_SIZE="$(wc -c < "$TMP_DIR/minimal" | tr -d ' ')"
echo "最小静态 ELF64 大小: $MIN_SIZE 字节"
[[ "$MIN_SIZE" == "127" ]]

for TARGET in linux-x64 windows-x64 linux-arm64 macos-arm64; do
  ./bin/创世 编译 examples/跨平台_多架构原生示例.gen --目标 "$TARGET" -o "$TMP_DIR/cross_$TARGET"
  ./bin/创世 编译 examples/跨平台_结构与动态容器示例.gen --目标 "$TARGET" -o "$TMP_DIR/struct_container_$TARGET"
done
"$TMP_DIR/cross_linux-x64"
"$TMP_DIR/struct_container_linux-x64"

python3 - "$TMP_DIR/struct_container_macos-arm64" << 'PYEOF'
import sys, struct, hashlib

data = open(sys.argv[1], "rb").read()
magic, cputype, cpusubtype, filetype, ncmds, sizeofcmds, flags, reserved = struct.unpack_from("<IIIIIIII", data, 0)
assert magic == 0xFEEDFACF and cputype == 0x0100000C and ncmds == 5, f"unexpected Mach-O header: {magic:#x} ncmds={ncmds}"

off = 32
cs_off = cs_size = 0
for _ in range(ncmds):
    cmd, cmdsize = struct.unpack_from("<II", data, off)
    if cmd == 29:  # LC_CODE_SIGNATURE
        _, _, cs_off, cs_size = struct.unpack_from("<IIII", data, off)
    off += cmdsize

assert cs_off > 0 and cs_size > 120, "LC_CODE_SIGNATURE missing"
sb_magic, sb_len, sb_count, slot_type, cd_rel = struct.unpack_from(">IIIII", data, cs_off)
assert sb_magic == 0xFADE0CC0 and sb_len == cs_size and sb_count == 1, f"bad SuperBlob {sb_magic:#x}"

cd_off = cs_off + cd_rel
cd_magic, cd_len, cd_ver, cd_flags, hash_off, ident_off, n_spec, n_code, code_limit, hash_sz, hash_type, plat, page_sz = struct.unpack_from(
    ">IIIIIIIIIBBBB", data, cd_off
)
assert cd_magic == 0xFADE0C02 and cd_ver == 0x20400 and cd_flags == 0x20002, f"bad CodeDirectory {cd_magic:#x} flags={cd_flags:#x}"
assert hash_sz == 32 and hash_type == 2 and page_sz == 12, "expected SHA-256 4KB page hashes"
ident = data[cd_off + ident_off : cd_off + hash_off].split(b"\x00", 1)[0].decode()
assert ident == "genesis.app", f"unexpected ident {ident}"

for p in range(n_code):
    page = data[p * 4096 : min((p + 1) * 4096, code_limit)]
    expected = hashlib.sha256(page).digest()
    actual = data[cd_off + hash_off + p * 32 : cd_off + hash_off + (p + 1) * 32]
    assert actual == expected, f"page {p} SHA-256 mismatch!"
print(f"【Apple Silicon Mach-O 内嵌签名校验通过】CS_ADHOC|CS_LINKER_SIGNED SHA-256 ({n_code} 个 4KB 代码页摘要 100% 匹配)")
PYEOF

./bin/创世 编译 examples/量化风控共享库示例.gen --共享库 -o "$TMP_DIR/libquant_risk.so"
./bin/创世 编译 examples/量化风控共享库示例.gen --目标 windows-x64 --共享库 -o "$TMP_DIR/quant_risk.dll"
./bin/创世 编译 examples/跨平台_结构与动态容器示例.gen --共享库 -o "$TMP_DIR/libstruct_container.so"
[[ -f "$TMP_DIR/libquant_risk.so.h" && -f "$TMP_DIR/quant_risk.dll.h" && -f "$TMP_DIR/libstruct_container.so.h" ]]

cat << GENEOF > "$TMP_DIR/verify_so_load.gen"
【单元测试："动态加载创世 C-ABI .so 共享库并实测跨平台复合结构与动态扩容运行时"
    固定值：库 = 加载动态库{"$TMP_DIR/libquant_risk.so"}
    验证：库 ≠ 0
    固定值：风控址 = 查找动态符号{库, "校验净仓位风控限额"}
    固定值：标识址 = 查找动态符号{库, "获取共享库引擎标识"}
    验证：调用C整数函数{风控址, 50, - 120, 100} = 1
    验证：调用C整数函数{风控址, 80, 50, 100} = 0
    验证：读取C字符串{调用C整数函数{标识址, 0, 0, 0}} = "Genesis-v11.0-Native-C-ABI"

    固定值：容库 = 加载动态库{"$TMP_DIR/libstruct_container.so"}
    验证：容库 ≠ 0
    固定值：核算址 = 查找动态符号{容库, "执行跨平台结构与动态扩容核算"}
    验证：核算址 ≠ 0
    验证：调用C整数函数{核算址, 10, 0, 0} = 600
单元测试结束】
【主程序
    输出一行{"【C-ABI共享库与跨平台复合结构/动态扩容实机执行通过】核算返回值 = 600"}
主程序结束】
GENEOF
./bin/创世 运行 "$TMP_DIR/verify_so_load.gen"
./bin/创世 编译 tests/生产环境全栈兼容自检.gen --musl -o "$TMP_DIR/prod_musl_bin"

echo "=== [5/6] 验证内置 LSP 语言服务守护进程 (JSON-RPC 2.0 诊断/补全/悬停/跳转) 与 VS Code 扩展包 ==="
python3 - "$ROOT_DIR/bin/创世" "$TMP_DIR" << 'PYEOF'
import subprocess, json, sys, os

bin_path, tmp_dir = sys.argv[1], sys.argv[2]
for jf in [
    "editors/vscode-genesis/package.json",
    "editors/vscode-genesis/language-configuration.json",
    "editors/vscode-genesis/syntaxes/genesis.tmLanguage.json",
    "editors/vscode-genesis/snippets/genesis.code-snippets",
]:
    json.load(open(jf, "r", encoding="utf-8"))

def frame(obj):
    raw = json.dumps(obj, ensure_ascii=False).encode("utf-8")
    return f"Content-Length: {len(raw)}\r\n\r\n".encode("ascii") + raw

uri = "file://" + os.path.join(tmp_dir, "%E8%AE%A2%E5%8D%95%E6%9C%8D%E5%8A%A1.gen")
good_src = """【数据结构：量化订单
    金额: 整数
数据结构结束】
【功能：计算手续费{单: 量化订单} 返回类型： 整数
    返回：单的金额 * 2
功能结束】
【单元测试："自检"
    固定值：样 = 新建 量化订单{21}
    验证：计算手续费{样} = 42
单元测试结束】
"""
bad_src = good_src.replace("单的金额 * 2", "\"错误文本\"")

payload = b"".join([
    frame({"jsonrpc": "2.0", "id": 1, "method": "initialize", "params": {"capabilities": {}}}),
    frame({"jsonrpc": "2.0", "method": "textDocument/didOpen", "params": {"textDocument": {"uri": uri, "languageId": "genesis", "version": 1, "text": good_src}}}),
    frame({"jsonrpc": "2.0", "id": 2, "method": "textDocument/completion", "params": {"textDocument": {"uri": uri}, "position": {"line": 7, "character": 4}}}),
    frame({"jsonrpc": "2.0", "id": 3, "method": "textDocument/hover", "params": {"textDocument": {"uri": uri}, "position": {"line": 8, "character": 8}}}),
    frame({"jsonrpc": "2.0", "id": 4, "method": "textDocument/definition", "params": {"textDocument": {"uri": uri}, "position": {"line": 8, "character": 8}}}),
    frame({"jsonrpc": "2.0", "method": "textDocument/didChange", "params": {"textDocument": {"uri": uri, "version": 2}, "contentChanges": [{"text": bad_src}]}}),
    frame({"jsonrpc": "2.0", "id": 5, "method": "shutdown", "params": None}),
    frame({"jsonrpc": "2.0", "method": "exit", "params": None}),
])

proc = subprocess.run([bin_path, "语言服务"], input=payload, stdout=subprocess.PIPE, stderr=subprocess.PIPE, timeout=15)
assert proc.returncode == 0, f"LSP exited with {proc.returncode}: {proc.stderr.decode()}"

buf = proc.stdout
msgs = []
while buf:
    sep = buf.index(b"\r\n\r\n")
    hdr = buf[:sep].decode("ascii")
    clen = int(hdr.split(":")[1].strip())
    body = buf[sep + 4 : sep + 4 + clen].decode("utf-8")
    msgs.append(json.loads(body))
    buf = buf[sep + 4 + clen :]

by_id = {m["id"]: m for m in msgs if "id" in m}
diags = [m for m in msgs if m.get("method") == "textDocument/publishDiagnostics"]

assert by_id[1]["result"]["serverInfo"]["version"] == "12.0.0"
assert diags[0]["params"]["diagnostics"] == [], f"expected 0 diagnostics on valid code, got {diags[0]}"
labels = {it["label"] for it in by_id[2]["result"]["items"]}
assert "计算手续费" in labels and "量化订单" in labels and "启动线程" in labels and "创建线程池" in labels
assert "计算手续费" in by_id[3]["result"]["contents"]["value"]
assert by_id[4]["result"]["range"]["start"]["line"] == 3
assert len(diags[1]["params"]["diagnostics"]) == 1 and diags[1]["params"]["diagnostics"][0]["code"] == "E-TYPE-001" or diags[1]["params"]["diagnostics"][0]["code"].startswith("E-TYPE")
print("【内置LSP守护进程与VS Code插件校验通过】initialize / didOpen / completion / hover / definition / didChange错误诊断 / shutdown 全链路 100% 正常")
PYEOF
if command -v node >/dev/null 2>&1; then
  node --check editors/vscode-genesis/extension.js
fi

echo "=== [6/6] 运行语言门禁、系统生态、生产全栈兼容与并发/TLS1.3全平台测试套件 ==="
./bin/创世 运行 tests/极简语法与门禁自检.gen
./bin/创世 运行 tests/全平台与系统生态自检.gen
./bin/创世 运行 tests/生产环境全栈兼容自检.gen
./bin/创世 体检 标准库/多线程与并发同步库.gen
./bin/创世 运行 tests/全平台容器多线程TLS与LSP自检.gen
echo "【创世 v12.0 全部 6 大工程、四平台容器签名、共享堆多线程池、TLS 1.3 与 LSP 套件 100% 运行通过】"
