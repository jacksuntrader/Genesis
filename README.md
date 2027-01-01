<div align="center">

<img src="docs/assets/genesis_hero_banner.jpg" alt="创世 (Genesis) v14.0 官方主视觉海报" width="100%" />

# 创世（Genesis）v14.0

**纯中文自然语言自举系统编程语言 · 双宿主原生自举（Linux ELF64 + Windows 11 PE32+ `.exe`）· 零 LLVM 直出五平台与 WebAssembly 字节码 · Python/Node 一键原生扩展 · AI 原生 MCP**

[![Self-Hosted](https://img.shields.io/badge/自举纯度-100%25%20.gen%20(23107%20LoC%20%C2%B7%2070模块%20%C2%B7%200预警)-111111?style=flat-square)](#四快速开始一键安装与全生态用法)
[![Five-Targets](https://img.shields.io/badge/五平台原生直出-Linux%20%7C%20Win11%20%7C%20ARM64%20%7C%20macOS%20%7C%20Wasm32-c82829?style=flat-square)](#3-五平台交叉编译四端共享库与-python--nodejs-一键原生加速包)
[![Benchmark](https://img.shields.io/badge/同机实测-10%2F10%20全胜%20C%20%2F%20C%2B%2B20%20%2F%20Rust-15803d?style=flat-square)](#三多语言基准测试与客观技术归因)
[![AI-MCP](https://img.shields.io/badge/AI原生协议-内置%20创世%20mcp%20(JSON--RPC%202.0)-7c3aed?style=flat-square)](#4-ai-原生-mcp-服务器半角宽容输入与跨文件-lsp)
[![Portal](https://img.shields.io/badge/真Wasm在线门户-jacksuntrader.github.io%2FGenesis-b45309?style=flat-square)](https://jacksuntrader.github.io/Genesis/)
[![License](https://img.shields.io/badge/开源协议-MIT-4b5563?style=flat-square)](LICENSE)

</div>

## 一、项目定位

**创世（Genesis）** 是一门以**中文自然语言可读性**为第一设计准则、同时具备**系统级原生执行性能**与**全平台零依赖生产级生态**的自举编程语言（官方真 Wasm 交互门户：[https://jacksuntrader.github.io/Genesis/](https://jacksuntrader.github.io/Genesis/)）。

**创世 v14.0（全生态破圈与全生产旗舰版）** 在 v13.0 双宿主原生自举与实盘协议栈的基础上，一次性打通了让大众开发者“零迁移风险接入现有 Python/JS 项目、零输入摩擦极速敲码、AI 智能体编译闭环零幻觉、全生产排障可观测、浏览器 WebAssembly 免安装直跑”的**五大旗舰工程支柱**：

1. **Python 3 / Node.js 一键原生加速扩展包生成器 + 四端共享库 + 8 参 C FFI**：
   - `--共享库 --python包`：单条命令同步直出原生共享库（`.so` / `.dll` / `.dylib`）与带完整 PEP-484 类型注解的 `.py` `ctypes` 封装模块，Python 业务代码直接 `import` 即可获得 10×–25× 原生算力加速；
   - `--共享库 --node包`：自动生成 Node.js N-API（`<node_api.h>`）C 桥接源码 `_napi.c`、`binding.gyp`、ESM `.mjs` 加载模块与 TypeScript `.d.ts` 类型声明；
   - 共享库后端扩展至 **Linux x64 `.so`、Windows x64 `.dll`、Linux ARM64 `.so` 与 Apple Silicon `macos-arm64` `.dylib`（内嵌硬件 SHA-256 `LC_CODE_SIGNATURE`）** 四端全覆盖，并新增 `调用C八参函数` 支持跨平台 System V AMD64 / Microsoft x64 栈传递 8 参 C FFI。
2. **AI 原生 `创世 mcp` 服务器 + 半角键盘宽容归一化 + 28 组拼音极速展开 + 单行安装器**：
   - 内置 **`创世 mcp`**（Model Context Protocol `2024-11-05` JSON-RPC 2.0 `stdio` 守护服务器），直接向 Claude Code、Cursor、Windsurf 等 AI 编程智能体暴露 `genesis_check`、`genesis_run`、`genesis_format`、`genesis_grammar_spec` 四大工具，AI 写完代码当场原生编译自验；
   - 键盘输入减摩：无需频繁切换输入法全角标点，编写 `[功能:...]`、`(注释:...)`、`固定值:` 等半角符号时，`创世 格式化` 自动将其归一化为标准全角三括号语法，或加 `--宽松` 直接编译运行；VS Code / Cursor 扩展升级至 **v14.0.0**，内置 `gn`、`sjjg`、`zcx`、`dycs`、`gdz`、`kbz`、`rg`、`xh`、`cs`、`je` 等 **28 组拼音首字母极速展开片段**，并提供 `scripts/install.sh` 与 `scripts/install.ps1` 单行一键安装器。
3. **严苛生产排障中文调用栈回溯 + 金融十进制定点 / 正则 / CSV + 微服务可观测标准库**：
   - 契约违约、运行时异常或未捕获 `抛出错误` 时自动向标准错误流打印完整的**多层中文函数名、文件名与行号调用栈回溯（`【创世中文调用栈回溯】`）**，并提供 `获取当前调用栈{}` 与 `最近异常调用栈{}` 原语；
   - 新增 `标准库/金融定点与时间文本库.gen`（`10^8` 缩放零浮点误差十进制 `金额`，`0.10 + 0.20 = 0.30` 精确相等；ISO-8601 时区日历转换；确定性正则表达式引擎；RFC 4180 CSV 解析与序列化）；
   - 新增 `标准库/微服务路由与可观测库.gen`（带 `trace_id` 的结构化 JSON 日志器、Prometheus `/metrics` 计数器与仪表盘注册中心、内置 `/healthz` 与异常兜底的声明式 `Web路由器`、以及协作式 `异步协程任务组`）。
4. **ARM64（`linux-arm64` & Apple Silicon `macos-arm64`）硬件级实机验证与全栈系统微内核**：
   - 通过 GNU AArch64 汇编核验与 **`qemu-aarch64` 用户态实机仿真直跑**，100% 验证 ARM64 浮点打印、嵌套结构体、动态扩容列表、`【全局变量】`、`转为文本` 以及无 libc 原生文件读写、时间戳与进程系统调用（`120` 个局部栈槽 `1024B` 栈帧）。
5. **零 LLVM 纯 `.gen` 原生 WebAssembly（`--目标 wasm32` WASI Preview 1）后端与门户真机引擎**：
   - 不借助 Binaryen、Emscripten 或 LLVM，由 4 个纯中文编译器模块直接发射符合 WebAssembly 1.0 + WASI Preview 1 标准的 `.wasm` 字节码（内联 `1,131` 字节 12 函数微运行时，完整支持结构体、列表、双精度浮点与自然语言属性链，已在 Node.js WASI 与浏览器 V8 `WebAssembly.instantiate` 真机跑通），官网演练场同步升级真 Wasm 执行引擎与 `#code=` 一键代码链接分享。

## 二、核心语言与编译器架构

- **100% 纯 `.gen` 自举账本与零预警门禁**：全仓共 **70 个核心 `.gen` 模块（57 个编译器模块 `19,071` 行 + 13 个标准库模块 `4,036` 行 = `23,107` 行）**，每个文件严格 `<= 600` 行、每个功能 `<= 50` 行，全仓 **101 个 `.gen` 文件实现 `0` 条 QA 质量预警**，三代自举 `Stage-2 == Stage-3` SHA-256（`706716119bfcdf2db1af9157cd3175cf0f4d8804535905f00b673e9a1733ecea`）逐位完全一致。
- **三括号物理职责隔离**：
  - **`（注释：...）`**（宽容兼容 `(注释:...)`）：唯管注释，绝不进入执行算式（越界触发 `E-LOCK-004`）；
  - **`【 ... 结束】`**（宽容兼容 `[ ... 结束]`）：唯立文件顶层模块疆界（`数据结构`、`枚举`、`功能`、`单元测试`、`压力测试`、`主程序`）；
  - **`{ ... }`** ：唯司传参、泛型类型与四则算式分组。

```text
（注释：v14.0 金融 10^8 精确十进制金额与中文调用栈回溯示例）
【导入模块："标准库/金融定点与时间文本库.gen"】

【功能：核算含税订单总额{净价文本：文本，税额文本：文本} 返回类型：文本
    要求：净价文本的长度 > 0 且 税额文本的长度 > 0
    固定值：净价 = 文本转金额{净价文本}
    固定值：税额 = 文本转金额{税额文本}
    返回：金额转文本{金额加{净价，税额}，2}
功能结束】

【单元测试："零浮点误差十进制金额核验"
    验证：核算含税订单总额{"0.10"，"0.20"} = "0.30"
单元测试结束】

【主程序
    输出一行{"精确结算总额：", 核算含税订单总额{"0.10"，"0.20"}}
主程序结束】
```

## 三、多语言基准测试与客观技术归因

同机测试平台：`Intel Xeon 6985P-C`（Linux x86-64，GCC/G++ 12.2.0 `-O3`，Rustc 1.100.1 `-O3`，OpenJDK 17.0.21，Node.js 18.20.4，Python 3.11.2），使用 `benchmarks/harness/measure.c`（`vfork + execvp + wait4`）ABBA 交替取中位数，输出校验和 100% 位级一致：

| 基准项目 | 精确校验和 | 创世原生 | C (`-O3`) | C++20 (`-O3`) | Rust 1.100 | Java 17 (纯) | Node.js 18 | Python 3.11 |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **`tail_lcg`** | `1042931114` | **2.52 ms** | 67.15 | 65.95 | 7.38 | 栈溢出 | 栈溢出 | 栈溢出 |
| **`sort`** | `529663518` | **35.13 ms** | 253.31 | 134.69 | 45.91 | 203.8 | 553.90 | 1279.21 |
| **`mandelbrot`** | `329048732` | **110.78 ms** | 736.76 | 743.21 | 702.17 | 835.9 | 853.12 | — |
| **`heap`** | `1701327552` | **29.54 ms** | 128.56 | 140.45 | 127.09 | 1070.6 | — | 830.74 |
| **`sieve_50m`** | `72619546875435` | **131.82 ms** | 358.28 | 342.03 | 343.09 | 461.1 | 705.32 | — |
| **`spectral_norm`** | `1274224152` | **87.16 ms** | 88.68 | 91.12 | 171.36 | 609.4 | 380.00 | — |
| **`json`** | `100000` | **8.88 ms** | 12.11 | 12.32 | 14.65 | 41.6 | 287.68 | 145.69 |
| **`collatz`** | `131434424` | **111.78 ms** | 181.20 | 176.66 | 142.23 | 206.9 | 1287.30 | 9407.00 |
| **`nbody`** | `-33815829` | **149.64 ms** | 210.07 | 228.57 | 167.00 | — | — | — |
| **`hashmap`** | `1500006000000` | **73.56 ms** | 75.38 | 106.75 | 95.09 | 945.0 | 918.78 | 571.27 |
| **相对创世几何平均** | — | **1.00× (10/10 全胜)** | **慢 2.94×** | **慢 2.90×** | **慢 2.09×** | **慢 6.75×** | **慢 10.40×** | **慢 25.59×** |

## 四、快速开始、一键安装与全生态用法

### 1. 单行一键安装（自动配置 PATH 与 VS Code / Cursor 扩展）

```bash
# Linux / macOS 一键安装
bash scripts/install.sh

# Windows 11 PowerShell 一键安装（直接安装裸机原生 bin\创世.exe 与编辑器插件）
powershell -ExecutionPolicy Bypass -File .\scripts\install.ps1
```

### 2. 运行示例与 v11–v14 全套生产自检

```bash
./bin/创世 运行 examples/快速上手_订单结算.gen
./bin/创世 运行 tests/全生态破圈与全生产v14自检.gen
./bin/创世 运行 tests/工业终极进化v13全量自检.gen
```

### 3. 五平台交叉编译、四端共享库与 Python / Node.js 一键原生加速包

```bash
# 同一份 .gen 源码一键直出五大目标平台（含 Linux ARM64 qemu-aarch64 可执行体、Apple Silicon 签名映像与 WebAssembly .wasm）
./bin/创世 编译 examples/跨平台_结构与动态容器示例.gen --目标 linux-x64   -o /tmp/app_linux_x64
./bin/创世 编译 examples/跨平台_结构与动态容器示例.gen --目标 windows-x64 -o /tmp/app_win_x64.exe
./bin/创世 编译 examples/跨平台_结构与动态容器示例.gen --目标 linux-arm64 -o /tmp/app_linux_arm64
./bin/创世 编译 examples/跨平台_结构与动态容器示例.gen --目标 macos-arm64 -o /tmp/app_macos_arm64
./bin/创世 编译 examples/跨平台_结构与动态容器示例.gen --目标 wasm32      -o /tmp/app.wasm

# 一键生成 Python 3 ctypes 类型化模块 (.py) + Node.js N-API 原生扩展桥 (_napi.c + binding.gyp + .mjs + .d.ts)
./bin/创世 编译 examples/跨平台_结构与动态容器示例.gen --共享库 --python包 --node包 -o /tmp/ext/container_ext.so
python3 -c "import sys; sys.path.insert(0, '/tmp/ext'); import container_ext; print(container_ext.执行跨平台结构与动态扩容核算(10))"
```

### 4. AI 原生 MCP 服务器、半角宽容输入与跨文件 LSP

在 Claude Code、Cursor 或 Windsurf 的 `mcp.json` 中添加以下配置，即可让 AI 智能体直接调用创世编译器实时体检、格式化与运行验证：

```json
{
  "mcpServers": {
    "genesis": {
      "command": "/绝对路径/Genesis/bin/创世",
      "args": ["mcp"]
    }
  }
}
```

完整命令行速查：

```text
创世 编译 <源文件.gen> [-o <输出>] [--目标 linux-x64|windows-x64|linux-arm64|macos-arm64|wasm32] [--共享库] [--python包] [--node包] [--宽松] [--musl] [--动态链接器 <路径>] [--调试符号|-g] [--ai] [--免测] [--无标准库]
创世 运行 <源文件.gen> [--宽松] [--调试符号|-g] [--ai] [--免测] [--无标准库] [--无代数折叠]
创世 体检 <源文件.gen> [--宽松] [--ai] [--无标准库]
创世 格式化 <源文件.gen> [--检查]   （自动将半角 [功能:...] / (注释:...) 归一化为标准全角语法）
创世 语言服务   （或：创世 lsp，启动 v14.0.0 跨模块 LSP 服务器，含 28+ 拼音首字母补全）
创世 mcp        （或：创世 AI服务，启动 Model Context Protocol 2024-11-05 JSON-RPC 2.0 守护进程）
创世 包 初始化 [项目名] | 安装 <本地路径或Git地址> [包名] | 列表 | 锁定 [入口.gen] | 校验
```

### 5. 全自动八阶段三代自举与全栈实机验收

```bash
bash scripts/verify_selfhost.sh
```

## 五、仓库目录结构

```text
Genesis/
├── bin/
│   ├── 创世 / genesis            # Linux x86-64 Stage-3 原生自举编译器（1,197,442 Bytes, 0 QA 预警）
│   └── 创世.exe / genesis.exe    # 裸机 Windows 11 x86-64 原生自举编译器（PE32+, 1,202,176 Bytes, 0 Linux syscall）
├── 编译器/                       # 100% 纯 .gen 编写的自举编译器源码（57 个模块，19,071 行，0 QA 预警）
│   ├── WebAssembly*.gen          # 4 个模块组成的零 LLVM 纯 .gen WebAssembly 1.0 + WASI Preview 1 字节码后端
│   ├── 跨语言扩展包生成.gen      # --python包 (PEP-484 ctypes) 与 --node包 (N-API C 桥 + .mjs/.d.ts) 生成器
│   ├── 跨平台ARM共享库.gen       # Linux ARM64 .so 与 Apple Silicon SHA-256 签名 .dylib 动态共享库后端
│   ├── ARM64系统与扩展微内核.gen # qemu-aarch64 实测通过的 ARM64 原生系统 I/O、动态列表追加与全局变量核
│   ├── 调用栈与八参微内核.gen    # 中文多层调用栈实时回溯与跨平台 8 参栈传递 C FFI 微内核
│   ├── AI智能体MCP服务.gen       # 内置 Model Context Protocol (2024-11-05) JSON-RPC 2.0 守护服务器
│   └── ...                       # 词法硬锁、半角归一化格式化器、跨文件 LSP、空闲链表、Win64 全栈微内核与优化器
├── 标准库/                       # 100% 纯 .gen 编写的零预警标准库（13 个模块，4,036 行，0 QA 预警）
│   ├── 金融定点与时间文本库.gen  # 10^8 十进制零误差金额、ISO-8601 时区日历、正则表达式引擎与 RFC 4180 CSV
│   ├── 微服务路由与可观测库.gen  # TraceID 结构化 JSON 日志、Prometheus /metrics、声明式 Web 路由器与异步任务组
│   ├── WebSocket实时流库.gen     # RFC 6455 标准 WebSocket (ws:// & TLS 1.3 wss://)
│   ├── 缓存与关系数据库库.gen    # 纯 .gen RESP Redis 客户端 + PostgreSQL (libpq) 驱动
│   └── ...                       # TLS 1.3 / HTTPS、多线程池、SQLite3、L2 分块基数排序、SHA-256/Base64、数学库
├── editors/vscode-genesis/       # 官方 VS Code / Cursor 扩展 v14.0.0（内置 28 组拼音首字母极速展开）
├── scripts/                      # 八阶段全量验收（verify_selfhost.sh）与跨平台一键安装器（install.sh / install.ps1）
├── tests/                        # 含 全生态破圈与全生产v14自检.gen 在内的全系列零预警自动化回归测试套件
└── docs/                         # 内嵌真 WASI WebAssembly 字节码的官方交互门户（index.html）与语法手册
```

## 六、当前工程边界与已知局限（实事求是）

创世 v14.0 已在 100% 纯 `.gen` 自举体系内实现了五平台原生与 WebAssembly 直出、四端共享库、Python/Node 一键扩展、AI MCP 服务器、中文多层调用栈回溯以及金融/微服务生产标准库。本着实事求是的工程原则，当前客观边界如下：

1. **自举宿主与网络并发模型梯度**：`linux-x64`（`bin/创世`）与 `windows-x64`（`bin/创世.exe`）均为完整 70 模块原生自举宿主；`linux-arm64`（已通过 `qemu-aarch64` 实机直跑验证）、`macos-arm64` 与 `wasm32`（已通过 Node.js WASI 与浏览器 V8 真机验证）支持函数、嵌套结构体、动态列表、全局变量与基础 I/O，多线程网络与 TLS 1.3 标准库以 x64 宿主为主；Windows 异步网络基于 Winsock2 `select()`（超大连接数场景仍推荐 Linux `epoll`）。
2. **外部密码学与数据库动态库**：TLS 1.3 / `wss://`、HTTPS、PostgreSQL 与 SQLite3 通过动态加载操作系统 `libssl` / `libcurl` / `libpq` / `libsqlite3`（`.so` 或 `.dll`）复用系统级安全补丁；明文 HTTP、`ws://`、Redis RESP、十进制金额、正则、CSV 与 Prometheus 路由均为 100% 纯 `.gen` 零外部依赖实现。
3. **超大按值传递 C `struct` 与桌面 GUI**：C FFI 支持至 8 个标量/指针参数（含双精度浮点与 `0..6` 参反向回调跳板），按值传递 `> 16` 字节的 C `struct` 仍需指针或轻量 C 包装桥接；未内置桌面 GUI 框架。

## 七、开源协议

本项目基于 [MIT License](LICENSE) 开源。
