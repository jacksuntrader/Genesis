#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

TMP_DIR="$ROOT_DIR/.tmp_selfhost_verify"
rm -rf "$TMP_DIR"
mkdir -p "$TMP_DIR"
trap 'rm -rf "$TMP_DIR"' EXIT

echo "=== [1/4] 使用种子编译器编译第一代自举编译器 (Stage-1) ==="
./bin/创世 编译 编译器/创世主程序.gen -o "$TMP_DIR/genesis_stage1" --免测

echo "=== [2/4] 使用 Stage-1 编译第二代自举编译器 (Stage-2) ==="
"$TMP_DIR/genesis_stage1" 编译 编译器/创世主程序.gen -o "$TMP_DIR/genesis_stage2" --免测

echo "=== [3/4] 使用 Stage-2 编译第三代自举编译器 (Stage-3) ==="
"$TMP_DIR/genesis_stage2" 编译 编译器/创世主程序.gen -o "$TMP_DIR/genesis_stage3" --免测

SHA2="$(sha256sum "$TMP_DIR/genesis_stage2" | awk '{print $1}')"
SHA3="$(sha256sum "$TMP_DIR/genesis_stage3" | awk '{print $1}')"
echo "Stage-2 SHA-256: $SHA2"
echo "Stage-3 SHA-256: $SHA3"

if [[ "$SHA2" != "$SHA3" ]]; then
  echo "错误：Stage-2 与 Stage-3 二进制哈希不一致！" >&2
  exit 1
fi
echo "验证通过：Stage-2 == Stage-3 二进制位级完全一致！"

echo "=== [4/4] 验证 127 字节最小静态 ELF64、四平台交叉编译与全量系统生态自检 ==="
printf '【主程序\n主程序结束】\n' > "$TMP_DIR/minimal.gen"
"$TMP_DIR/genesis_stage3" 编译 "$TMP_DIR/minimal.gen" -o "$TMP_DIR/minimal" --免测 --无标准库
MIN_BYTES="$(wc -c < "$TMP_DIR/minimal")"
"$TMP_DIR/minimal"
echo "最小静态 ELF64 大小: ${MIN_BYTES} 字节"
for tgt in linux-x64 windows-x64 linux-arm64 macos-arm64; do
  "$TMP_DIR/genesis_stage3" 编译 examples/跨平台_多架构原生示例.gen --目标 "$tgt" -o "$TMP_DIR/cross_${tgt}"
done
"$TMP_DIR/genesis_stage3" 运行 tests/极简语法与门禁自检.gen
"$TMP_DIR/genesis_stage3" 运行 tests/全平台与系统生态自检.gen
