#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

BUILD_DIR="$ROOT_DIR/.tmp_bench_build"
rm -rf "$BUILD_DIR"
mkdir -p "$BUILD_DIR"
trap 'rm -rf "$BUILD_DIR"' EXIT

echo "=== 编译 measure.c 零底噪计时器 (vfork + execvp + wait4) ==="
gcc -O3 benchmarks/harness/measure.c -o "$BUILD_DIR/measure"

mkdir -p /tmp/genesis_std_bench
if [[ ! -f /tmp/genesis_std_bench/payload.json ]]; then
  echo "=== 生成 100,000 条 RFC 8259 JSON 基准测试数据 ==="
  ./bin/创世 编译 benchmarks/生成JSON负载.gen -o "$BUILD_DIR/gen_json" --免测
  "$BUILD_DIR/gen_json"
fi

WORKLOADS=(tail_lcg mandelbrot vec_sum sort sieve_50m heap sha256 collatz json base64 quicksort nbody crc32c hashmap sum_proved churn spectral_norm)

printf "\n%-16s %-14s %-14s %-10s %-20s\n" "基准项目" "创世 v9.0(ms)" "GCC -O3(ms)" "加速比" "输出校验和"
printf "%-16s %-14s %-14s %-10s %-20s\n" "----------------" "--------------" "--------------" "----------" "--------------------"

for w in "${WORKLOADS[@]}"; do
  EXTRA_FLAGS=(--免测)
  if [[ "$w" == "collatz" || "$w" == "mandelbrot" || "$w" == "tail_lcg" || "$w" == "nbody" || "$w" == "spectral_norm" ]]; then
    EXTRA_FLAGS+=(--无标准库)
  fi
  ./bin/创世 编译 "benchmarks/${w}.gen" -o "$BUILD_DIR/gen_${w}" "${EXTRA_FLAGS[@]}" >/dev/null 2>&1
  gcc -O3 -march=native -ffp-contract=off "benchmarks/harness/c_ref/c_${w}.c" -o "$BUILD_DIR/c_${w}" -lm

  G_METRIC="$("$BUILD_DIR/measure" "$BUILD_DIR/g_out.txt" "$BUILD_DIR/gen_${w}")"
  C_METRIC="$("$BUILD_DIR/measure" "$BUILD_DIR/c_out.txt" "$BUILD_DIR/c_${w}")"
  G_OUT="$(tr -d '\r\n' < "$BUILD_DIR/g_out.txt")"
  C_OUT="$(tr -d '\r\n' < "$BUILD_DIR/c_out.txt")"

  if [[ "$G_OUT" != "$C_OUT" ]]; then
    echo "校验和不一致 [$w]: 创世=$G_OUT vs C=$C_OUT" >&2
    exit 1
  fi

  G_MS="$(echo "$G_METRIC" | awk '{printf "%.2f", $1}')"
  C_MS="$(echo "$C_METRIC" | awk '{printf "%.2f", $1}')"
  RATIO="$(awk -v c="$C_MS" -v g="$G_MS" 'BEGIN { printf "%.2fx", c / g }')"
  printf "%-16s %-14s %-14s %-10s %-20s\n" "$w" "$G_MS" "$C_MS" "$RATIO" "${G_OUT:0:18}"
done
