#!/usr/bin/env bash
# 创世 (Genesis) v1.1.0 LTS 跨平台单行一键安装脚本 (Linux x86-64 / Linux ARM64 / Apple Silicon macOS ARM64)
set -euo pipefail

REPO_URL="${GENESIS_REPO_URL:-https://github.com/jacksuntrader/Genesis.git}"
INSTALL_HOME="${GENESIS_HOME:-$HOME/.genesis}"
BIN_DIR="$INSTALL_HOME/bin"

echo "=== 正在安装 创世 (Genesis) v1.1.0 LTS 全生态原生中文系统编程语言 ==="

OS_NAME="$(uname -s)"
ARCH_NAME="$(uname -m)"

mkdir -p "$INSTALL_HOME" "$BIN_DIR"

if [[ -f "./bin/创世" && -d "./编译器" && -d "./标准库" ]]; then
  SRC_DIR="$(pwd)"
  echo "[1/3] 检测到本地创世源码仓库：$SRC_DIR"
else
  SRC_DIR="$INSTALL_HOME/repo"
  echo "[1/3] 正在同步官方仓库 ($REPO_URL) -> $SRC_DIR ..."
  if [[ -d "$SRC_DIR/.git" ]]; then
    git -C "$SRC_DIR" pull --ff-only
  else
    rm -rf "$SRC_DIR"
    git clone --depth 1 "$REPO_URL" "$SRC_DIR"
  fi
fi

cp -rf "$SRC_DIR/标准库" "$INSTALL_HOME/"
cp -rf "$SRC_DIR/编译器" "$INSTALL_HOME/"

if [[ "$OS_NAME" == "Linux" && "$ARCH_NAME" == "x86_64" ]]; then
  cp -f "$SRC_DIR/bin/创世" "$BIN_DIR/创世"
  chmod +x "$BIN_DIR/创世"
  ln -sf "$BIN_DIR/创世" "$BIN_DIR/genesis"
elif [[ "$OS_NAME" == "Linux" && ( "$ARCH_NAME" == "aarch64" || "$ARCH_NAME" == "arm64" ) ]]; then
  if [[ -f "$SRC_DIR/bin/创世_linux_arm64" ]]; then
    cp -f "$SRC_DIR/bin/创世_linux_arm64" "$BIN_DIR/创世"
  else
    echo "提示：检测到 Linux ARM64，请使用 x86-64 交叉编译器构建或通过 qemu-x86_64 运行 ./bin/创世" >&2
    cp -f "$SRC_DIR/bin/创世" "$BIN_DIR/创世"
  fi
  chmod +x "$BIN_DIR/创世"
  ln -sf "$BIN_DIR/创世" "$BIN_DIR/genesis"
elif [[ "$OS_NAME" == "Darwin" && "$ARCH_NAME" == "arm64" ]]; then
  if [[ -f "$SRC_DIR/bin/创世_macos_arm64" ]]; then
    cp -f "$SRC_DIR/bin/创世_macos_arm64" "$BIN_DIR/创世"
  else
    cp -f "$SRC_DIR/bin/创世" "$BIN_DIR/创世"
  fi
  chmod +x "$BIN_DIR/创世"
  ln -sf "$BIN_DIR/创世" "$BIN_DIR/genesis"
else
  cp -f "$SRC_DIR/bin/创世" "$BIN_DIR/创世"
  chmod +x "$BIN_DIR/创世"
  ln -sf "$BIN_DIR/创世" "$BIN_DIR/genesis"
fi

echo "[2/3] 配置命令行 PATH 与编辑器扩展..."
for RC_FILE in "$HOME/.bashrc" "$HOME/.zshrc" "$HOME/.profile"; do
  if [[ -f "$RC_FILE" ]] && ! grep -q "$BIN_DIR" "$RC_FILE"; then
    printf '\n# 创世 (Genesis) 编程语言工具链\nexport PATH="%s:$PATH"\n' "$BIN_DIR" >> "$RC_FILE"
  fi
done

for VSC_EXT_ROOT in "$HOME/.vscode/extensions" "$HOME/.cursor/extensions"; do
  if [[ -d "$(dirname "$VSC_EXT_ROOT")" ]]; then
    mkdir -p "$VSC_EXT_ROOT"
    rm -rf "$VSC_EXT_ROOT/genesis-lang.vscode-genesis-1.1.0"
    cp -rf "$SRC_DIR/editors/vscode-genesis" "$VSC_EXT_ROOT/genesis-lang.vscode-genesis-1.1.0"
    echo "  -> 已自动安装 VS Code / Cursor 语言扩展至：$VSC_EXT_ROOT/genesis-lang.vscode-genesis-1.1.0"
  fi
done

echo "[3/3] 安装完成！"
echo "  可执行程序：$BIN_DIR/创世 （英文别名：genesis）"
echo "  AI MCP 服务配置命令：$BIN_DIR/创世 mcp"
echo "  请执行 'export PATH=\"$BIN_DIR:\$PATH\"' 后运行 '创世 帮助' 立即体验！"
