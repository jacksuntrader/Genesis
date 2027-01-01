#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

TMP_DIR="$ROOT_DIR/.tmp_selfhost_verify"
rm -rf "$TMP_DIR"
mkdir -p "$TMP_DIR"
trap 'rm -rf "$TMP_DIR"' EXIT

assert_zero_warnings() {
  local err_file="$1"
  local label="$2"
  if [[ -s "$err_file" ]]; then
    echo "【零预警门禁失败】$label 产生了编译预警输出：" >&2
    cat "$err_file" >&2
    exit 1
  fi
}

echo "=== [1/7] 使用种子编译器编译第一代自举编译器 (Stage-1，强制 0 QA 预警) ==="
./bin/创世 编译 编译器/创世主程序.gen -o "$TMP_DIR/genesis_stage1" 2>"$TMP_DIR/s1.err"
assert_zero_warnings "$TMP_DIR/s1.err" "Stage-1"

echo "=== [2/7] 使用 Stage-1 编译第二代自举编译器 (Stage-2，强制 0 QA 预警) ==="
"$TMP_DIR/genesis_stage1" 编译 编译器/创世主程序.gen -o "$TMP_DIR/genesis_stage2" 2>"$TMP_DIR/s2.err"
assert_zero_warnings "$TMP_DIR/s2.err" "Stage-2"

echo "=== [3/7] 使用 Stage-2 编译第三代自举编译器 (Stage-3，强制 0 QA 预警) ==="
"$TMP_DIR/genesis_stage2" 编译 编译器/创世主程序.gen -o "$TMP_DIR/genesis_stage3" 2>"$TMP_DIR/s3.err"
assert_zero_warnings "$TMP_DIR/s3.err" "Stage-3"

H2="$(sha256sum "$TMP_DIR/genesis_stage2" | awk '{print $1}')"
H3="$(sha256sum "$TMP_DIR/genesis_stage3" | awk '{print $1}')"
echo "Stage-2 SHA-256: $H2"
echo "Stage-3 SHA-256: $H3"
if [[ "$H2" != "$H3" ]]; then
  echo "自举一致性校验失败：Stage-2 与 Stage-3 二进制不一致！" >&2
  exit 1
fi
echo "验证通过：Stage-2 == Stage-3 二进制位级完全一致且全仓 0 QA 预警！"

echo "=== [4/7] 验证裸机 Windows 11 原生自举编译器 (创世.exe)、127B 超微 ELF、四平台交叉编译、Apple Silicon 签名与 C-ABI 共享库 ==="
./bin/创世 编译 编译器/创世主程序.gen --目标 windows-x64 -o "$TMP_DIR/创世.exe" 2>"$TMP_DIR/win_self.err"
assert_zero_warnings "$TMP_DIR/win_self.err" "Windows-11-SelfHost-Compiler"

python3 - "$TMP_DIR/创世.exe" << 'PYEOF'
import sys, struct, subprocess

pe_path = sys.argv[1]
data = open(pe_path, "rb").read()
assert data[:2] == b"MZ"
pe_off = struct.unpack_from("<I", data, 60)[0]
assert data[pe_off:pe_off+4] == b"PE\x00\x00"
machine, nsec = struct.unpack_from("<HH", data, pe_off + 4)
assert machine == 0x8664 and nsec == 3, f"bad machine/nsec: {machine:#x} {nsec}"
magic = struct.unpack_from("<H", data, pe_off + 24)[0]
image_base = struct.unpack_from("<Q", data, pe_off + 24 + 24)[0]
stack_reserve, stack_commit = struct.unpack_from("<QQ", data, pe_off + 24 + 72)
assert magic == 0x20B and image_base == 0x400000, f"bad PE32+ base: {magic:#x} {image_base:#x}"
assert stack_reserve == 16 * 1024 * 1024 and stack_commit == 2 * 1024 * 1024, "expected 16MB reserve / 2MB pre-committed stack"

p_out = subprocess.check_output(["objdump", "-p", pe_path]).decode("utf-8", errors="replace")
for dll_sym in ["KERNEL32.dll", "WS2_32.dll", "VirtualAlloc", "CreateProcessA", "CreateThread", "LoadLibraryA", "WSAStartup", "select"]:
    assert dll_sym in p_out, f"missing Win64 import {dll_sym}"

d_out = subprocess.check_output(["objdump", "-d", pe_path]).decode("utf-8", errors="replace")
assert "\tsyscall" not in d_out, "found raw Linux syscall inside Windows PE32+ .text!"
print(f"【裸机 Windows 11 原生自举编译器校验通过】PE32+ x86-64 ({len(data)} 字节, 2MB预提交栈, KERNEL32+WS2_32双导入表, 0条Linux syscall)")
PYEOF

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
assert magic == 0xFEEDFACF and cputype == 0x0100000C and ncmds == 5
off = 32
cs_off = cs_size = 0
for _ in range(ncmds):
    cmd, cmdsize = struct.unpack_from("<II", data, off)
    if cmd == 29:
        _, _, cs_off, cs_size = struct.unpack_from("<IIII", data, off)
    off += cmdsize
assert cs_off > 0 and cs_size > 120
sb_magic, sb_len, sb_count, slot_type, cd_rel = struct.unpack_from(">IIIII", data, cs_off)
assert sb_magic == 0xFADE0CC0 and sb_len == cs_size and sb_count == 1
cd_off = cs_off + cd_rel
cd_magic, cd_len, cd_ver, cd_flags, hash_off, ident_off, n_spec, n_code, code_limit, hash_sz, hash_type, plat, page_sz = struct.unpack_from(
    ">IIIIIIIIIBBBB", data, cd_off
)
assert cd_magic == 0xFADE0C02 and cd_ver == 0x20400 and cd_flags == 0x20002
for p in range(n_code):
    page = data[p * 4096 : min((p + 1) * 4096, code_limit)]
    assert data[cd_off + hash_off + p * 32 : cd_off + hash_off + (p + 1) * 32] == hashlib.sha256(page).digest()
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
    验证：调用C整数函数{核算址, 10, 0, 0} = 600
单元测试结束】
【主程序
    输出一行{"【C-ABI共享库与跨平台复合结构/动态扩容实机执行通过】核算返回值 = 600"}
主程序结束】
GENEOF
./bin/创世 运行 "$TMP_DIR/verify_so_load.gen"
./bin/创世 编译 tests/生产环境全栈兼容自检.gen --musl -o "$TMP_DIR/prod_musl_bin"

echo "=== [5/7] 验证工程工具链：创世 格式化 (fmt)、SHA-256 确定性包锁 (锁定/校验/防篡改) 与跨文件 LSP (F12跳转/F2重命名/格式化) ==="
cat << 'GENEOF' > "$TMP_DIR/messy.gen"
【功能：测试排印{入参: 整数} 返回类型： 整数
如果：入参 > 0
返回：入参 * 2
否则：
返回：0
如果结束
功能结束】


【单元测试："排版自检"
验证：测试排印{5} = 10
单元测试结束】
GENEOF
if ./bin/创世 格式化 "$TMP_DIR/messy.gen" --检查 2>/dev/null; then
  echo "预期未格式化源码应返回非0！" >&2
  exit 1
fi
./bin/创世 格式化 "$TMP_DIR/messy.gen"
./bin/创世 格式化 "$TMP_DIR/messy.gen" --检查
./bin/创世 体检 "$TMP_DIR/messy.gen"

PKG_WS="$TMP_DIR/pkg_demo"
mkdir -p "$PKG_WS"
(
  cd "$PKG_WS"
  "$ROOT_DIR/bin/创世" 包 初始化 量化主工程
  mkdir -p 外部因子源
  cat << 'FEOF' > 外部因子源/动量因子.gen
【功能：计算双倍动量{基数: 整数} 返回类型： 整数
    返回：基数 * 2
功能结束】
FEOF
  cd 量化主工程
  "$ROOT_DIR/bin/创世" 包 安装 ../外部因子源/动量因子.gen 因子包
  cat << 'MEOF' > 主程序.gen
【导入模块："创世包.gen"】
【导入模块："@因子包/动量因子.gen"】

【单元测试："包依赖与锁自检"
    验证：计算双倍动量{21} = 42
单元测试结束】

【主程序
    输出一行{"包工程动量=", 计算双倍动量{21}}
主程序结束】
MEOF
  "$ROOT_DIR/bin/创世" 包 锁定 主程序.gen
  [[ -f 创世包锁.json ]]
  "$ROOT_DIR/bin/创世" 包 校验
  # 模拟篡改依赖文件，验证 SHA-256 包完整性门禁立即阻断
  echo "（注释：篡改注入）" >> 包依赖/因子包/动量因子.gen
  if "$ROOT_DIR/bin/创世" 包 校验 2>/dev/null; then
    echo "预期篡改依赖后包校验应阻断失败！" >&2
    exit 1
  fi
)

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

sub_path = os.path.join(tmp_dir, "风控子模块.gen")
main_path = os.path.join(tmp_dir, "策略主模块.gen")
sub_src = """【数据结构：量化订单
    金额: 整数
数据结构结束】

【功能：计算跨文件手续费{单: 量化订单} 返回类型： 整数
    返回：单的金额 * 2
功能结束】
"""
open(sub_path, "w", encoding="utf-8").write(sub_src)
sub_uri = "file://" + sub_path
main_uri = "file://" + main_path

main_src = """【导入模块："风控子模块.gen"】

【单元测试："跨文件LSP自检"
    固定值：样 = 新建 量化订单{21}
    验证：计算跨文件手续费{样} = 42
单元测试结束】
"""
unformatted_src = "【主程序\n输出一行{\"格式\"}\n主程序结束】"
fmt_uri = "file://" + os.path.join(tmp_dir, "待格式化.gen")

payload = b"".join([
    frame({"jsonrpc": "2.0", "id": 1, "method": "initialize", "params": {"capabilities": {}}}),
    frame({"jsonrpc": "2.0", "method": "textDocument/didOpen", "params": {"textDocument": {"uri": main_uri, "languageId": "genesis", "version": 1, "text": main_src}}}),
    frame({"jsonrpc": "2.0", "id": 2, "method": "textDocument/completion", "params": {"textDocument": {"uri": main_uri}, "position": {"line": 3, "character": 4}}}),
    frame({"jsonrpc": "2.0", "id": 3, "method": "textDocument/hover", "params": {"textDocument": {"uri": main_uri}, "position": {"line": 4, "character": 9}}}),
    frame({"jsonrpc": "2.0", "id": 4, "method": "textDocument/definition", "params": {"textDocument": {"uri": main_uri}, "position": {"line": 4, "character": 9}}}),
    frame({"jsonrpc": "2.0", "id": 5, "method": "textDocument/rename", "params": {"textDocument": {"uri": main_uri}, "position": {"line": 4, "character": 9}, "newName": "核算跨文件佣金"}}),
    frame({"jsonrpc": "2.0", "method": "textDocument/didOpen", "params": {"textDocument": {"uri": fmt_uri, "languageId": "genesis", "version": 1, "text": unformatted_src}}}),
    frame({"jsonrpc": "2.0", "id": 6, "method": "textDocument/formatting", "params": {"textDocument": {"uri": fmt_uri}}}),
    frame({"jsonrpc": "2.0", "id": 7, "method": "shutdown", "params": None}),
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

caps = by_id[1]["result"]["capabilities"]
assert by_id[1]["result"]["serverInfo"]["version"] == "13.0.0"
assert caps.get("renameProvider") is True and caps.get("documentFormattingProvider") is True
assert diags[0]["params"]["diagnostics"] == [], f"expected 0 diagnostics on cross-file valid code, got {diags[0]}"
labels = {it["label"] for it in by_id[2]["result"]["items"]}
assert "计算跨文件手续费" in labels and "量化订单" in labels and "创建列表" in labels and "释放内存" in labels
assert "风控子模块.gen" in by_id[3]["result"]["contents"]["value"]
# Cross-file F12 definition jump points into 风控子模块.gen line 4 (0-indexed)!
assert by_id[4]["result"]["uri"] == sub_uri and by_id[4]["result"]["range"]["start"]["line"] == 4
# Cross-file F2 rename edits BOTH 策略主模块.gen and 风控子模块.gen!
changes = by_id[5]["result"]["changes"]
assert main_uri in changes and sub_uri in changes
assert changes[main_uri][0]["newText"] == "核算跨文件佣金" and changes[sub_uri][0]["newText"] == "核算跨文件佣金"
# Formatting returns indented 4-space block!
assert "    输出一行" in by_id[6]["result"][0]["newText"]
print("【内置跨文件LSP与工程重构校验通过】跨模块补全 / 悬停 / F12跨文件跳转 / F2跨文件重命名 / Shift+Alt+F格式化 全链路 100% 正常")
PYEOF
if command -v node >/dev/null 2>&1; then
  node --check editors/vscode-genesis/extension.js
fi

echo "=== [6/7] 运行既有全套语言门禁、系统生态、生产兼容与并发/TLS1.3回归套件（强制 0 QA 预警） ==="
for TEST_FILE in \
  tests/极简语法与门禁自检.gen \
  tests/全平台与系统生态自检.gen \
  tests/生产环境全栈兼容自检.gen \
  tests/全平台容器多线程TLS与LSP自检.gen; do
  ./bin/创世 体检 "$TEST_FILE" 2>"$TMP_DIR/test_chk.err"
  assert_zero_warnings "$TMP_DIR/test_chk.err" "$TEST_FILE (体检)"
  ./bin/创世 运行 "$TEST_FILE"
done
./bin/创世 体检 标准库/多线程与并发同步库.gen 2>"$TMP_DIR/thr.err"
assert_zero_warnings "$TMP_DIR/thr.err" "多线程与并发同步库.gen"

echo "=== [7/7] 运行 v13.0 五大深水区终极进化实机集成套件（空闲链表0慢涨/枚举/泛型结构列表/异常/C回调/ws+wss/Redis/PostgreSQL） ==="
./bin/创世 运行 tests/工业终极进化v13全量自检.gen 2>"$TMP_DIR/v13.err"
assert_zero_warnings "$TMP_DIR/v13.err" "工业终极进化v13全量自检.gen"
echo "【创世 v13.0 全部 7 大阶段、全仓 0 QA 预警、Linux+Win11双原生自举及五大生产深水区套件 100% 验证通过】"
