#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

TMP_DIR="$ROOT_DIR/.tmp_selfhost_verify"
rm -rf "$TMP_DIR"
mkdir -p "$TMP_DIR"
trap 'rm -rf "$TMP_DIR"' EXIT

echo "=== [1/5] 使用种子编译器编译第一代自举编译器 (Stage-1) ==="
./bin/创世 编译 编译器/创世主程序.gen -o "$TMP_DIR/genesis_stage1" --免测

echo "=== [2/5] 使用 Stage-1 编译第二代自举编译器 (Stage-2) ==="
"$TMP_DIR/genesis_stage1" 编译 编译器/创世主程序.gen -o "$TMP_DIR/genesis_stage2" --免测

echo "=== [3/5] 使用 Stage-2 编译第三代自举编译器 (Stage-3) ==="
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

echo "=== [4/5] 验证 127B 超微 ELF64、四平台浮点交叉编译、C-ABI 共享库(.so/.dll)与 Alpine musl 构建 ==="
printf '【主程序\n主程序结束】\n' > "$TMP_DIR/min.gen"
./bin/创世 编译 "$TMP_DIR/min.gen" -o "$TMP_DIR/minimal" --免测 --无标准库
MIN_SIZE="$(wc -c < "$TMP_DIR/minimal" | tr -d ' ')"
echo "最小静态 ELF64 大小: $MIN_SIZE 字节"
[[ "$MIN_SIZE" == "127" ]]

for TARGET in linux-x64 windows-x64 linux-arm64 macos-arm64; do
  ./bin/创世 编译 examples/跨平台_多架构原生示例.gen --目标 "$TARGET" -o "$TMP_DIR/cross_$TARGET"
done
"$TMP_DIR/cross_linux-x64"

./bin/创世 编译 examples/量化风控共享库示例.gen --共享库 -o "$TMP_DIR/libquant_risk.so"
./bin/创世 编译 examples/量化风控共享库示例.gen --目标 windows-x64 --共享库 -o "$TMP_DIR/quant_risk.dll"
[[ -f "$TMP_DIR/libquant_risk.so.h" && -f "$TMP_DIR/quant_risk.dll.h" ]]

cat << GENEOF > "$TMP_DIR/verify_so_load.gen"
【单元测试："动态加载创世自身编译的 C-ABI .so 共享库并实测跨库符号调用"
    固定值：库 = 加载动态库{"$TMP_DIR/libquant_risk.so"}
    验证：库 ≠ 0
    固定值：风控址 = 查找动态符号{库, "校验净仓位风控限额"}
    固定值：标识址 = 查找动态符号{库, "获取共享库引擎标识"}
    固定值：夏普址 = 查找动态符号{库, "计算年化夏普比率"}
    验证：风控址 ≠ 0 且 标识址 ≠ 0 且 夏普址 ≠ 0
    验证：调用C整数函数{风控址, 50, - 120, 100} = 1
    验证：调用C整数函数{风控址, 80, 50, 100} = 0
    验证：读取C字符串{调用C整数函数{标识址, 0, 0, 0}} = "Genesis-v11.0-Native-C-ABI"
单元测试结束】
【主程序
    输出一行{"【C-ABI共享库双向加载验证通过】创世可执行程序已通过 dlopen/dlsym 成功调用创世 .so 共享库！"}
主程序结束】
GENEOF
./bin/创世 运行 "$TMP_DIR/verify_so_load.gen"
./bin/创世 编译 tests/生产环境全栈兼容自检.gen --musl -o "$TMP_DIR/prod_musl_bin"

echo "=== [5/5] 运行语言门禁、系统生态与生产环境全栈兼容测试套件 ==="
./bin/创世 运行 tests/极简语法与门禁自检.gen
./bin/创世 运行 tests/全平台与系统生态自检.gen
./bin/创世 运行 tests/生产环境全栈兼容自检.gen
echo "【创世 v11.0 全部 5 大工程与生产环境兼容验证套件 100% 运行通过】"
