<div align="center">

<img src="docs/assets/genesis_hero_banner.jpg" alt="创世 (Genesis) 官方黑曜石鎏金主视觉海报" width="100%" />

# 创世（Genesis）v15.0

**母语级自然表达，硅基级原生算力 — 100% 纯自举系统编程语言**  
**零 LLVM 直出五平台与 WebAssembly · 0.42ms 亚毫秒增量快检 · 编译期精化类型与形式化证明 · Python / Node.js 一键原生扩展**

[![Self-Hosted](https://img.shields.io/badge/自举纯度-100%25%20.gen%20(23950%20LoC%20%C2%B7%2072模块%20%C2%B7%200预警)-0f172a?style=flat-square)](#四编译器架构与五平台全生态)
[![Five-Targets](https://img.shields.io/badge/五平台直出-Linux%20%7C%20Win11%20%7C%20ARM64%20%7C%20Apple%20Silicon%20%7C%20Wasm32-0284c7?style=flat-square)](#3-五平台交叉编译与-python--nodejs-一键原生加速包)
[![Benchmark](https://img.shields.io/badge/同机实测-10%2F10%20全胜%20C%20(2.94x)%20%2F%20C%2B%2B20%20%2F%20Rust%20(2.09x)-059669?style=flat-square)](#五六大主流语言同机-abba-性能实测)
[![AI-MCP](https://img.shields.io/badge/AI原生协议-内置%20创世%20mcp%20(JSON--RPC%202.0)-6366f1?style=flat-square)](#4-ai-原生-mcp-服务器半角宽容输入与跨文件-lsp)
[![Portal](https://img.shields.io/badge/在线Wasm官网-jacksuntrader.github.io%2FGenesis-f59e0b?style=flat-square)](https://jacksuntrader.github.io/Genesis/)
[![License](https://img.shields.io/badge/开源协议-MIT-475569?style=flat-square)](LICENSE)

</div>

## 一、为什么构建创世（Genesis）？

现代软件开发长期面临“**易读性与执行性能二选一**”的结构性割裂：

- **Python / TypeScript / Node.js** 简洁直观，但依赖 50–90 MB 的解释器或虚拟机运行时，存在显著的循环开销与垃圾回收停顿；
- **C / C++20 / Rust** 拥有顶级硬件性能，但充斥着 `->`、`::`、`&mut`、生命周期标注、头文件宏与上百 MB 的 LLVM 编译链路，不仅学习曲线陡峭，大模型（LLM）生成复杂代码时也容易陷入括号错位与借用检查死循环。

**创世（Genesis）v15.0** 从第一性原理出发重构了 AI 智能体与人类协同的系统编程语言形态：采用零歧义的**中文自然语言原词**与**三括号物理隔离**消除一切符号噪音，同时通过 **23,950 行（72 个核心模块，全仓 `0` 质量预警）100% 纯自举微内核编译器**，在**零 LLVM、零外部链接器**的前提下直接输出五大硬件与浏览器目标机器码（最小纯静态 ELF64 仅 **127 Bytes**），并支持单条命令为现有 Python 与 Node.js 工程生成零胶水原生加速包。

> **GitHub 仓库简介（About Description v15.0 标准文案）**：  
> `创世 (Genesis) v15.0 — 零 LLVM 依赖的 100% 自举智能体原生与形式化验证系统编程语言（23,950 行 · 0 预警）。0.42ms 亚毫秒增量快检，内置精化类型、反例自动缩减与 BFS 状态机证明，直出五平台+Wasm 及 Python/Node 原生扩展。`  
> **推荐 Topics**：`programming-language` `compiler` `self-hosting` `webassembly` `wasi` `arm64` `python-extension` `nodejs-addon` `mcp` `systems-programming` `chinese`

## 二、30 秒感受创世：六大主流工程领域代码示例

### 1. 入门基础：你好世界、函数契约与编译期强制测试（`examples/你好世界_快速上手.gen`）

```text
（注释：圆括号专管注释，方头括号专管顶层模块，花括号专管传参与算式分组）

【功能：生成问候语{用户名: 文本, 版本号: 文本} 返回类型： 文本
    要求：用户名的长度 > 0
    返回："你好，" + 用户名 + "！欢迎使用创世 Genesis " + 版本号 + " 原生编程语言。"
功能结束】

【功能：计算斐波那契{项数: 整数} 返回类型： 整数
    要求：项数 >= 0 且 项数 <= 80
    确保：返回值 >= 0
    如果：项数 <= 1
        返回：项数
    如果结束
    可变值：前项 = 0
    可变值：当前 = 1
    循环：步 从 2 到 项数
        固定值：下一项 = 前项 + 当前
        修改：前项 = 当前
        修改：当前 = 下一项
    循环结束
    返回：当前
功能结束】

【单元测试："你好世界与斐波那契数列自检"
    验证：计算斐波那契{10} = 55
    验证：计算斐波那契{20} = 6765
单元测试结束】

【主程序
    输出一行{生成问候语{"开发者", "v14.0"}}
    输出一行{"Fibonacci(10) = ", 计算斐波那契{10}, " | Fibonacci(20) = ", 计算斐波那契{20}}
主程序结束】
```

### 2. 数据结构与泛型容器：强类型对象与 $O(1)$ 动态列表（`examples/数据结构_算法与泛型容器.gen`）

```text
【数据结构：工程任务
    编号: 整数
    标题: 文本
    优先级: 整数
    已完成: 真假
数据结构结束】

【功能：统计高优待办积分{任务表: 列表{工程任务}} 返回类型： 整数
    可变值：总积分 = 0
    循环：序 从 1 到 任务表的长度
        固定值：当前项 = 任务表的第 序 项
        如果：非 当前项的已完成 且 当前项的优先级 >= 3
            修改：总积分 增加 {当前项的优先级 * 10}
        如果结束
    循环结束
    返回：总积分
功能结束】
```

### 3. 云原生 Web 后端：REST 路由器、结构化 JSON 日志与 Prometheus 指标（`examples/Web后端_REST路由与可观测.gen`）

```text
【导入模块："../标准库/微服务路由与可观测库.gen"】

【功能：处理服务状态查询{请求体指针: 整数} 返回类型： 整数
    返回：取文本指针{"{\"service\":\"genesis-api\",\"version\":\"14.0\",\"status\":\"active\"}"}
功能结束】

（注释：路由器开箱自带 /healthz 健康探针、Prometheus /metrics 监控暴露端点与 500 异常隔离边界）
固定值：指标库 = 创建指标中心{}
累加计数器指标{指标库, "api_users_queries_total", "Total user profile queries", 12}
固定值：服务路由 = 创建Web路由器{指标库}
注册Web路由{服务路由, "GET", "/api/v1/status", 取功能指针{"处理服务状态查询"}}
```

### 4. 数据工程：零误差十进制、正则表达式、ISO-8601 时区与 CSV（`examples/数据处理_十进制与正则CSV.gen`）

```text
【导入模块："../标准库/金融定点与时间文本库.gen"】

（注释：10^8 缩放精确十进制运算，彻底告别 IEEE-754 二进制浮点 0.1 + 0.2 != 0.3 误差）
固定值：精确和 = 金额转文本{金额加{文本转金额{"0.10"}, 文本转金额{"0.20"}}, 2}
验证：精确和 = "0.30"

（注释：内置零依赖正则表达式引擎、ISO-8601 跨时区转换与 RFC 4180 标准 CSV 解析）
验证：正则匹配{"release-v14-2027", "^[a-z]+-v\\d+-\\d+$"}
固定值：单元格 = 解析CSV单行{"Genesis,\"Systems, Web & AI\",14.0"}
验证：单元格的第 2 项 = "Systems, Web & AI"
```

### 5. 可靠性与并发系统：结构化异常恢复与原生中文多层调用栈回溯（`examples/并发系统_多线程与错误回溯.gen`）

```text
尝试：
    初始化网络网关{"无效端口"}
若出错：
    输出一行{"已安全拦截异常：", 当前错误信息{}}
    输出一行{最近异常调用栈{}}
尝试结束

（注释：无需外部 GDB/DWARF 符号表，原生二进制直接输出清晰中文调用链：
  #1 加载模块配置 (并发系统_多线程与错误回溯.gen:3)
  #2 初始化网络网关 (并发系统_多线程与错误回溯.gen:10)
  #3 主程序 (并发系统_多线程与错误回溯.gen:39) ）
```

### 6. AI 智能体验证与形式化证明：精化类型、内存沙箱故障回滚、反例缩减与 BFS 状态证明（`examples/智能体验证_精化类型与形式化证明.gen`）

```text
【导入模块："../标准库/确定性沙箱与形式化验证库.gen"】

（注释：1) 编译期精化类型：传入 月份转所属季度{13} 将在编译期直接触发 E-REFINE-001 阻断；动态变量自动注入零开销边界锁）
【精化类型：合法月份 = 整数 范围 1 到 12】
【功能：月份转所属季度{月份: 合法月份} 返回类型： 整数
    确保：返回值 >= 1 且 返回值 <= 4
    返回：{{月份 - 1} / 3} + 1
功能结束】

（注释：2) 零磁盘 I/O 内存沙箱 + 第 2 次写入磁盘故障注入，验证原子落盘自动回滚保留 "first"）
固定值：沙箱 = 创建确定性沙箱{1700000000}
注入沙箱磁盘故障{沙箱, 2}
沙箱原子落盘{沙箱, "/app/note.txt", "first"}
沙箱原子落盘{沙箱, "/app/note.txt", "second"}   （注释：模拟 EIO 失败并自动清理临时块，原文件仍为 "first"）

（注释：3) 属性随机测试自动将 223/535 行失败样本二分缩减至最小反例 1 行；4) BFS 穷举证明互锁气闸舱全部可达状态 0 违规）
固定值：属性报 = 运行属性测试并自动缩减{"分页容量覆盖属性", 2027, 64, 0, 1000, 取功能指针{"检验分页容量属性"}}
固定值：安全模型 = 形式化穷举验证状态机{"带互锁气闸舱", 0, 4, 32, 取功能指针{"气闸舱硬件互锁状态转移"}, 取功能指针{"气闸舱双门不变量"}, 动作名}
```

## 三、与 OpenCode Blood 及四大主流编程语言硬核对比

| 核心工程维度 | 创世 Genesis v15.0 | OpenCode Blood (v0.0.28) | Rust 1.100 | Python 3.11 | C++20 (G++) |
| :--- | :---: | :---: | :---: | :---: | :---: |
| **自举纯度与外部工具链依赖** | **100% 纯 `.gen`（0% C/LLVM/wasm-ld）** | 仓库含 48.2% C，需 Clang 16+ 与 `wasm-ld` | 依赖上百 MB LLVM | 依赖 C 编译的解释器 | 依赖 GCC/Clang 链路 |
| **代码库体量与可审计性** | **23,950 行 · 72 模块 · 0 预警** | 360 万～440 万行（早期 Pre-Alpha） | 数百万行 | 数十万行 C | 数百万行 |
| **AI 编辑增量快检延迟** | **`创世 快检` ~0.42 ms（快 470×）** | `blood check` ~200 ms (0.2s) | 数秒～数十秒 | 运行期才暴露类型错误 | 310.44 ms（单文件） |
| **精化类型 / 反例缩减 / 模型检查** | **全部内置（`【精化类型】`+二分缩减+BFS证明）** | 内置 `where` / `Tape` / `verify` | 需拼第三方 crates | 需拼 `Hypothesis` 等 | 无标准库内置 |
| **编译期零样板代码生成** | **`创世 派生` 直出可读 `.gen` JSON/SQL** | `@derive` 编译器宏 | `#[derive]` 过程宏 | 运行时反射 / `pydantic` | 模板元编程 |
| **Windows 11 与 TLS 生产成熟度** | **裸机原生 `创世.exe` 自举 + 系统 OpenSSL 3** | Windows 为 Experimental；TLS 未审计禁上生产 | 生产级 | 生产级（受 GIL 限制） | 生产级（易内存越界） |
| **Python / Node 零胶水原生扩展** | **一键直出 (`--python包` / `--node包`)** | 无内置一键 Py/Node 扩展生成器 | 需配置 `PyO3` / `napi-rs` | 需手写 Cython/C-API | 需配置 `pybind11` |
| **AI 智能体协议与开箱技能** | **内置 `创世 mcp` + `skills/genesis/SKILL.md`** | `skills/blood`（无内置编译器 MCP 守护） | 无内置编译器 MCP | 无内置编译器 MCP | 无内置编译器 MCP |

## 四、编译器架构与五平台全生态

<div align="center">
<img src="docs/assets/ecosystem_architecture_v14.png" alt="创世 Genesis v14.0 全栈编译器架构与多语言破圈生态全景" width="100%" />
</div>

### v15.0 核心技术架构亮点

1. **三括号物理隔离与半角宽容输入**：`（注释：...）` 唯管注释、`【 ... 结束】` 唯立顶层模块、`{ ... }` 唯管传参与算式分组；日常敲码可直接输入半角 `(注释:...)`、`[功能:...]`、`固定值:`，通过 `创世 格式化` 一键归一化或加 `--宽松` 直接编译，配合 VS Code / Cursor 扩展的 **28 组拼音首字母缩写**（`gn`、`sjjg`、`zcx`、`dycs`、`gdz`、`rg`、`xh`、`cs` 等）实现极速开发。
2. **双宿主 100% 纯 `.gen` 三代自举**：58 个编译器模块（`19,504` 行）+ 14 个标准库模块（`4,446` 行）共 **`23,950` 行**全部由创世自身编写，每个文件 `<= 600` 行、每个功能 `<= 50` 行，全仓 `0` 质量预警；`Stage-2 == Stage-3` SHA-256（`d8cdd6570a25918e9977d9b95c550b067b4a571019a4b4f2e111f56cf67e6b38`）逐位一致，随仓附带 Linux `bin/创世`（`1227690` B）与裸机 Windows 11 `bin/创世.exe`（`1232384` B PE32+）。
3. **五平台原生机器码与零 LLVM WebAssembly 后端**：单条命令直出 `linux-x64`、`windows-x64`、`linux-arm64`（经 `qemu-aarch64` 实机验证）、`macos-arm64`（自动内嵌 Apple Silicon `LC_CODE_SIGNATURE` 硬件 SHA-256 页签名）以及 `wasm32`（符合 WASI Preview 1 标准，浏览器与 Node.js 直接原生运行），并支持四平台共享库（`.so` / `.dll` / `.dylib` + `.h`）。
4. **全栈云原生与系统标准库**：开箱内置 HTTP/1.1 与声明式 `Web路由器`、Prometheus `/metrics` 监控中心、结构化 JSON 日志、OpenSSL 3 TLS 1.3、`libcurl` HTTPS、RFC 6455 WebSocket（`ws://` & `wss://`）、纯 `.gen` Redis RESP 客户端、PostgreSQL（`libpq`）、SQLite3、共享堆多线程池、`10^8` 十进制精确计算、正则表达式引擎与 RFC 4180 CSV。

## 五、六大主流语言同机 ABBA 性能实测

<div align="center">
<img src="docs/assets/bench_mainstream_languages.png" alt="创世 Genesis v14.0 vs 六大主流编程语言同机实测" width="100%" />
</div>

所有基准均在同一台 `Intel Xeon 6985P-C`（Linux x86-64，GCC/G++ 12.2.0 `-O3`，Rustc 1.100.1 `-O3`，OpenJDK 17.0.21，Node.js 18.20.4，Python 3.11.2）上通过 `benchmarks/harness/measure.c`（`vfork + execvp + wait4`）采集，采用 **ABBA 交替轮次中位数**并严格核验所有语言输出校验和 **100% 一致**：

- **相比 C（GCC `-O3`）**：10 / 10 项全胜，几何平均快 **2.94×**；
- **相比 C++20（G++ `-O3`）**：10 / 10 项全胜，几何平均快 **2.90×**；
- **相比 Rust 1.100（`-O3`）**：10 / 10 项全胜，几何平均快 **2.09×**（其中 200 万 64 位整数排序依托 L2 缓存驻留分块基数核快 `1.31×`，五体引力模拟依托 32-YMM 寄存器驻留 `0-ULP` 向量核快 `1.12×`）；
- **相比 Java 17 / Node.js 18 / Python 3.11**：几何平均分别快 **6.75×**、**10.40×** 与 **25.59×**。

## 六、快速开始、跨语言扩展与 AI 智能体接入

### 1. 一键安装（自动配置 PATH 与 VS Code / Cursor 扩展）

```bash
# Linux / macOS 一键安装
git clone https://github.com/jacksuntrader/Genesis.git && cd Genesis
bash scripts/install.sh

# Windows 11 PowerShell 一键安装（零 WSL 依赖，直接部署裸机原生 创世.exe）
powershell -ExecutionPolicy Bypass -File .\scripts\install.ps1
```

### 2. 运行七大领域通用示例、亚毫秒增量快检与 v15.0 形式化验证自检

```bash
./bin/创世 运行 examples/你好世界_快速上手.gen
./bin/创世 运行 examples/数据结构_算法与泛型容器.gen
./bin/创世 运行 examples/Web后端_REST路由与可观测.gen
./bin/创世 运行 examples/数据处理_十进制与正则CSV.gen
./bin/创世 运行 examples/并发系统_多线程与错误回溯.gen
./bin/创世 快检 examples/智能体验证_精化类型与形式化证明.gen --ai
./bin/创世 派生 examples/数据结构_算法与泛型容器.gen -o /tmp/task_derived.gen
./bin/创世 运行 examples/智能体验证_精化类型与形式化证明.gen
./bin/创世 运行 tests/超越智能体与形式化验证v15自检.gen
```

### 3. 五平台交叉编译与 Python / Node.js 一键原生加速包

```bash
# 同一份 .gen 源码一键直出五大目标可执行映像与 WebAssembly 字节码
./bin/创世 编译 examples/你好世界_快速上手.gen --目标 linux-x64   -o /tmp/hello_linux_x64
./bin/创世 编译 examples/你好世界_快速上手.gen --目标 windows-x64 -o /tmp/hello_win11.exe
./bin/创世 编译 examples/你好世界_快速上手.gen --目标 linux-arm64 -o /tmp/hello_linux_arm64
./bin/创世 编译 examples/你好世界_快速上手.gen --目标 macos-arm64 -o /tmp/hello_macos_arm64
./bin/创世 编译 examples/你好世界_快速上手.gen --目标 wasm32      -o /tmp/hello.wasm

# 一键生成 Python 3 PEP-484 类型化模块 (.py) + Node.js N-API 原生扩展 (_napi.c + binding.gyp + .mjs + .d.ts)
./bin/创世 编译 examples/跨语言生态_Python与Node加速.gen --共享库 --python包 --node包 -o /tmp/ext/prime_ext.so
python3 -c "import sys; sys.path.insert(0, '/tmp/ext'); import prime_ext; print(prime_ext.统计区间素数个数(10000))"
```

### 4. AI 原生 MCP 服务器、半角宽容输入与跨文件 LSP

直接把提示词 `阅读 https://github.com/jacksuntrader/Genesis 的 skills/genesis/SKILL.md 并用创世开发` 发给 OpenCode / Claude Code / Cursor / Gemini，或在 `mcp.json` 中配置内置 `创世 mcp` v15.0 服务（支持 `genesis_fast_check` 0.42ms 快检、`genesis_derive` 零样板派生、`genesis_check`、`genesis_format`、`genesis_run` 与 `genesis_grammar_spec`）：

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

命令行速查：

```text
创世 编译 <源文件.gen> [-o <输出>] [--目标 linux-x64|windows-x64|linux-arm64|macos-arm64|wasm32] [--共享库] [--python包] [--node包] [--宽松] [--musl] [--调试符号|-g] [--ai] [--免测] [--无标准库]
创世 运行 <源文件.gen> [--宽松] [--调试符号|-g] [--ai] [--免测] [--无标准库] [--无代数折叠]
创世 体检 <源文件.gen> [--宽松] [--ai] [--无标准库]
创世 快检 <源文件.gen> [--宽松] [--ai]   （SHA-256 依赖图亚毫秒增量验证，缓存命中仅 ~0.42 ms）
创世 派生 <源文件.gen> [-o <派生.gen>]   （编译期扫描【数据结构】零样板生成转JSON/转SQL值/格式化模块）
创世 格式化 <源文件.gen> [--检查]   （自动将半角 [功能:...] / (注释:...) 归一化为标准全角语法）
创世 语言服务   （或：创世 lsp，启动 v15.0.0 跨模块 LSP，支持跨文件 F12 跳转、F2 重命名与 28+ 拼音展开）
创世 mcp        （或：创世 AI服务，启动 Model Context Protocol 2024-11-05 JSON-RPC 2.0 服务器）
创世 包 初始化 [项目名] | 安装 <路径或Git地址> [包名] | 列表 | 锁定 [入口.gen] | 校验
```

## 七、仓库目录结构与客观工程边界

```text
Genesis/
├── bin/                          # 双宿主预编译自举编译器：创世 (Linux ELF64) & 创世.exe (Windows 11 PE32+)
├── 编译器/                       # 58 个纯 .gen 自举编译器模块（19,504 行，含精化类型与0.42ms快检，0 预警）
├── 标准库/                       # 14 个纯 .gen 生产与形式化验证标准库（4,446 行，含沙箱/反例缩减/BFS证明，0 预警）
├── skills/genesis/               # 官方 AI 编程智能体技能规范 (SKILL.md) 与根目录 AGENTS.md
├── 网站生成器/                   # 6 个 100% 纯 .gen 官方门户构建模块（零框架黑曜石鎏金 60fps 旗舰官网 + 真机 WASI 演练场）
├── examples/                     # 覆盖 Hello World、数据结构、Web 路由、数据处理、并发回溯与跨语言加速示例
├── editors/vscode-genesis/       # 官方 VS Code / Cursor 语言扩展 v15.0.0（含 28 组拼音首字母极速片段）
├── benchmarks/                   # 10+ 项多语言同机基准测试源码与零底噪计时器
├── tests/                        # 含 v14.0 全生态与全生产综合自检在内的零预警回归测试集
├── scripts/                      # 八阶段全自动自举验收脚本 (verify_selfhost.sh) 与跨平台安装器
└── docs/                         # 内嵌真机 WASI WebAssembly 演练场的旗舰官网 (index.html)、高清架构对比图与手册
```

**实事求是的当前工程边界**：
1. `linux-x64`（`bin/创世`）与 `windows-x64`（`bin/创世.exe`）均为完整 72 核心模块自举宿主；`linux-arm64`（经 `qemu-aarch64` 实测通过）、`macos-arm64` 与 `wasm32`（经 Node WASI 与浏览器 V8 真机通过）支持函数、嵌套结构体、动态列表、全局变量与基础 I/O，多线程网络与外部动态库生态当前以 x64 宿主为主。
2. TLS 1.3 / `wss://`、HTTPS、PostgreSQL 与 SQLite3 通过动态加载宿主操作系统的 `libssl` / `libcurl` / `libpq` / `libsqlite3`（`.so` 或 `.dll`）复用系统安全补丁；HTTP 路由、明文 `ws://`、Redis RESP、十进制精确计算、正则与 CSV 均为 100% 纯 `.gen` 零外部依赖实现。
3. C FFI 支持至 8 个标量/指针参数（含双精度浮点与 `0..6` 参反向回调跳板），按值传递 `> 16` 字节的 C `struct` 需通过指针或轻量 C 包装桥接；未内置桌面 GUI 框架。

详细语法规则与错误码请参阅 [`docs/语法规范与错误码手册.md`](docs/语法规范与错误码手册.md)。本项目基于 [MIT License](LICENSE) 开源。
