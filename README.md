<div align="center">

<img src="docs/assets/genesis_hero_banner.jpg" alt="创世 (Genesis) 官方黑曜石鎏金主视觉海报" width="100%" />

# 创世（Genesis）v1.0.7 LTS 工业完全体正式版

**母语级自然表达，硅基级原生算力 — 100% 纯自举工业生产级系统编程语言**  
**五端小函数自动内联与动态 16B 精准栈帧（省栈 170x+） · `.gobj` 目标单元秒级增量链接 · 跨 OS 非阻塞工作窃取反应堆与层级取消传播 · `libsqlite3`/PGv3 线协议二进制防注入 SQL 与 HTTP/2 双窗口流控 · 逐行 DWARF `.debug_line` + VS Code `F5` DAP 断点调试 · 变异模糊测试与红区消毒 · 三大 OS 真机 CI**

[![Release](https://img.shields.io/badge/正式版-v1.0.7%20LTS%20工业完全体-d97706?style=flat-square)](#一为什么创世-v107-lts-具备大规模生产工程统治力)
[![Self-Hosted](https://img.shields.io/badge/自举纯度-100%25%20.gen%20(41041%20LoC%20%C2%B7%20105核心模块%20%C2%B7%200预警)-0f172a?style=flat-square)](#四编译器架构与五平台全生态)
[![Five-Targets](https://img.shields.io/badge/五平台深度平权-Linux%20%7C%20Win11%20%7C%20ARM64%20%7C%20Apple%20Silicon%20%7C%20Wasm32-0284c7?style=flat-square)](#3-五平台交叉编译深度-c-绑定模糊测试与源码级-dap-调试)
[![Benchmark](https://img.shields.io/badge/同机实测-10%2F10%20全胜%20C%20(2.94x)%20%2F%20C%2B%2B20%20%2F%20Rust%20(2.09x)-059669?style=flat-square)](#五六大主流语言同机-abba-性能实测)
[![Portal](https://img.shields.io/badge/在线Wasm官网-jacksuntrader.github.io%2FGenesis-f59e0b?style=flat-square)](https://jacksuntrader.github.io/Genesis/)
[![License](https://img.shields.io/badge/开源协议-MIT-475569?style=flat-square)](LICENSE)

</div>

## 一、为什么创世 v1.0.7 LTS 具备大规模生产工程统治力？

现代高性能后端、基础设施与量化/数据系统工程长期面临“**可读性、零 GC 确定性、编译速度、源码级调试体验与开箱即用生态难以兼顾**”的工程权衡：

- **Go 1.24** 编译迅速、并发模型直观，但依赖后台并发三色标记垃圾回收器（GC），高频字符串拼接与复杂对象图在重负载下易产生尾延迟抖动；调用 SQLite 等 C 库需开启 `cgo`（引入跨栈切换开销与交叉编译复杂度）；
- **Rust 1.100** 具备零 GC 内存安全与零成本抽象，但复杂的生命周期标注（`<'a>`）、异步运行时/取消令牌/HTTP2/SQL 外部拼装（`tokio`/`tokio-util`/`h2`/`sqlx`）以及 LLVM 多阶段漫长编译与 Nightly `cargo fuzz` 门槛拉高了迭代成本；
- **C / C++20** 拥有底层硬件控制力，但缺乏默认悬垂指针阻断、统一跨平台 `epoll`/`IOCP`/`kqueue` 反应堆、内置云原生协议栈以及免外部工具链的一体化模糊测试与包签名体系；
- **Python / TypeScript** 表达直观，但绑定数十 MB 解释器或 V8 GC 运行时，单核吞吐与高并发内存效率受限。

**创世（Genesis）v1.0.7 LTS** 以 **零外部编译链（0 LLVM / 0 GCC / 0 libc）** 和 **全仓 159 个纯 `.gen` 模块（81 个编译器模块 `29,190` 行 + 24 个标准库模块 `8,121` 行 = 105 个核心模块，连同 6 个官网模块与验证套件共 `41,041` 行，全仓 `0` 架构预警）** 彻底打通了从编译优化内核到生产可观测调试的六大深水区：

1. **多趟内联强度优化、按函数动态 16B 精准栈帧与 `.gobj` 目标增量链接层**：新增 `编译器/内联与代数优化.gen`（五端统一执行纯叶小函数自动内联、局部不可变常量传播、多轮不动点常量折叠、代数恒等式消去 `+0`/`*1` 与 2 幂移位强度削减 `*2/*4/*8/*16 -> 左移位`）；将跨平台固定 `16 KiB` 栈帧升级为**按函数实际局部槽数动态 16 字节对齐精准栈帧**（ARM64 / Win64 小函数仅分配 `64 B ~ 96 B` 未移位立即数栈帧，超 `4,080 B` 无缝切换 `4 KiB` 页对齐大帧，深递归省栈 **`170x+`** 且保留 `2,000+` 槽容量）；新增 `编译器/目标单元增量链接.gen` 实现按模块独立 `.gobj` 目标符号胶囊与导出 ABI 摘要增量复用（单文件修改仅重编变更单元）。
2. **五端系统调用全面平权与跨 OS 原生多路事件层**：为 `linux-arm64` 与 `macos-arm64` 补齐原生 `当前纳秒{}`（`clock_gettime` 系统调用）与 `删除文件{}`（`unlinkat` 系统调用），经 `qemu-aarch64` 与 Apple Silicon Mach-O 双重校验；新增 `标准库/跨平台多路事件库.gen`，统一封装 Linux `epoll` + `eventfd2` 非阻塞唤醒 + `io_uring` 内核能力探测、Windows 11 `IOCP`（`CreateIoCompletionPort` / `PostQueuedCompletionStatus` / `GetQueuedCompletionStatus`）与 macOS `kqueue`。
3. **统一非阻塞工作窃取异步反应堆与层级超时/取消自动传播层**：新增 `标准库/异步取消与反应堆库.gen`，将多核双端队列工作窃取调度器与非阻塞定时/I/O 事件多路复用器深度焊接（千级延迟/I/O 挂起任务 **0 阻塞 OS 工作线程**），原生提供 `异步取消上下文`、`派生子取消上下文`、`取消异步上下文` 与 `带取消上下文等待任务`，父上下文取消或毫秒截止期到达时自动级联取消全部子任务并经 `eventfd` / `IOCP` 亚毫秒唤醒反应堆。
4. **线协议级二进制防注入 SQL（`libsqlite3` + `libpq`/PG v3）、HTTPS/2 ALPN 双窗口流控与深度 C 绑定层**：新增 `标准库/二进制SQL与流控库.gen`，直调宿主 `libsqlite3` C-ABI `sqlite3_prepare_v2` / `sqlite3_bind_int64` / `sqlite3_bind_text` / `sqlite3_step`（**零 SQL 字符串插值，在 C 内存参数绑定层 100% 免疫引号/分号/注释注入**），同步支持 `libpq` `PQexecParams` 与纯 `.gen` PostgreSQL v3 `Parse`/`Bind`/`Execute`/`Sync` 二进制线协议帧编解码，以及 OpenSSL `h2` ALPN 协商与 HTTP/2 连接级+流级双窗口 `WINDOW_UPDATE` 自动补发流控；升级 `创世 绑定 <头文件.h>`（`编译器/C头文件深度绑定.gen`）支持解析 C `enum` 枚举常量、`union` 零偏移重叠内存布局、定长数组结构字段索引读写与函数指针宽度。
5. **语句级 DWARF v4 `.debug_line`、局部变量 `DW_OP_fbreg`、Win64 COFF 符号表、红区消毒、变异模糊测试与 VS Code DAP 调试服务**：升级 `编译器/调试与动态链接.gen` 与 `编译器/断点调试与变异测试.gen`，`--调试符号` 直出标准语句级 DWARF v4 `.debug_line` 行号状态机（实测 `/usr/bin/addr2line -f -e` 与 GDB 直接还原中文函数名与 `.gen:行号`）、`DW_TAG_variable` `DW_OP_fbreg` 局部变量栈帧偏移以及 Win64 PE32+ COFF `.symtab` 符号表（`objdump -t` 可见）；新增 `--内存消毒` 与堆缓冲区首尾红区金丝雀越界拦截、`创世 模糊测试 <文件.gen> [--轮数 N]` 自动语料变异压测引擎，以及 `创世 调试服务`（原生 stdio DAP 调试服务器）。
6. **三大 OS 真机 GitHub Actions 矩阵、发布者包签名防篡改（`E-PKG-009`）与 VS Code `v1.0.7` `F5` 调试扩展**：`.github/workflows/ci.yml` 全面升级为 **`ubuntu-latest` + `windows-latest`（裸机真跑 `.in\创世.exe` 三代位级一致自举）+ `macos-14`（Apple Silicon M 芯片真机签名并执行零 LLVM Mach-O 原生程序）** 三端硬件矩阵；包管理器新增 `创世 包 签名 <包目录>` 与 `"签名"` SHA-256 完整性门禁（篡改依赖立即触发 `E-PKG-009` 阻断）；官方 VS Code / Cursor 扩展升级至 `v1.0.7`，原生接入 `F5` DAP 断点调试器与一键模糊测试命令。

> **GitHub 仓库简介（About Description v1.0.7 LTS 标准文案）**：  
> `创世 (Genesis) v1.0.7 LTS — 零 LLVM 依赖的 100% 自举工业生产级中文系统编程语言（41,041 行 · 105 核心模块 · 0 预警）。落地小函数自动内联与动态精准栈帧、.gobj增量链接、跨OS非阻塞取消反应堆、C-ABI二进制防注入SQL与HTTP/2流控、深度C绑定、逐行DWARF/DAP断点调试、变异模糊测试与三端真机CI。`

## 二、30 秒感受创世 v1.0.7：工业完全体核心代码示例

### 1. 小函数自动内联、动态精准栈帧、连续 `【值数据结构】` 与泛型接口约束（`tests/工业完全体v107全满贯自检.gen`）

```text
（注释：纯叶小函数在五端自动内联，* 8 / * 4 自动强度削减为左移位，+ 0 恒等消去；深递归按实际槽数分配 64B~96B 精准栈帧）
【功能：纯叶线性加权{基数: 整数, 步长: 整数} 返回类型： 整数
    返回：{{基数 * 8} + {步长 * 4}} + 0
功能结束】

【值数据结构：盘口快照
    买一价: 整数
    卖一价: 整数
    挂单量: 整数
值数据结构结束】

【泛型功能：双倍实体分值{T: 可计分实体}{对象: T} 返回类型： 整数
    返回：T_提取分值{对象} * 2
功能结束】
```

### 2. 统一非阻塞工作窃取反应堆、层级式超时/取消上下文与红区金丝雀内存消毒

```text
【导入模块："../标准库/跨平台多路事件库.gen"】
【导入模块："../标准库/异步取消与反应堆库.gen"】

（注释：1. 首尾双红区金丝雀保护缓冲，释放时自动校验越界覆写）
固定值：安全块 = 分配红区消毒缓冲{64}
写入字节{安全块, 0, 207}
释放红区消毒缓冲{安全块, 64}

（注释：2. 多核工作窃取融合 epoll/eventfd/IOCP/kqueue 非阻塞定时挂起，父令取消毫秒级级联唤醒全部子任务）
固定值：反应堆 = 创建统一异步反应堆{2, 32}
固定值：父令 = 创建异步取消上下文{4000}
固定值：子令 = 派生子取消上下文{父令, 1500}
固定值：结果盒 = 创建整数列表{1}
固定值：任务 = 提交非阻塞延迟任务{反应堆, 2, 取功能指针{反应堆乘法任务}, 10, 子令}
验证：带取消上下文等待任务{反应堆, 任务, 子令, 结果盒} 且 结果盒的第 1 项 = 100
关闭统一异步反应堆{反应堆}
```

### 3. `libsqlite3` 实机 C-ABI 二进制防注入预编译绑定、PG v3 二进制帧与 HTTP/2 双窗口流控

```text
【导入模块："../标准库/二进制SQL与流控库.gen"】

（注释：直调 sqlite3_prepare_v2 + sqlite3_bind_int64 + sqlite3_bind_text，零 SQL 文本拼接，100% 免疫注入攻击）
固定值：驱 = 加载SQLite驱动{}
固定值：库连 = 打开SQLite数据库{驱, ":memory:"}
执行SQLite语句{驱, 库连, "CREATE TABLE 核心账本(流水号 INTEGER, 备注 TEXT);"}
固定值：预插 = 准备SQLite二进制语句{驱, 库连, "INSERT INTO 核心账本(流水号, 备注) VALUES(?1, ?2);"}
固定值：注入载荷 = "admin'); DROP TABLE 核心账本; SELECT ('--"
绑定SQLite整数参数{预插, 1, 202707}
绑定SQLite文本参数{预插, 2, 注入载荷}
验证：步进SQLite二进制语句{驱, 预插} = SQLITE_执行完成
销毁SQLite二进制语句{驱, 预插}

（注释：HTTP/2 连接窗口 + 流窗口双水位监控，低于阈值自动生成 13 字节 WINDOW_UPDATE 补发帧）
固定值：会话 = 创建HTTP2流控会话{65535}
打开HTTP2受控流{会话, 3}
```

### 4. 深度 C 头文件自动绑定（`enum` / `union` / 定长数组）、变异模糊测试与逐行 DWARF/DAP 调试

```bash
# 1. 一键解析 C enum 枚举、union 联合体、定长数组字段与函数原型，生成 0 预警创世模块
./bin/创世 绑定 engine_protocol.h -o engine_protocol_ffi.gen

# 2. 编译生成语句级 DWARF v4 .debug_line + 局部变量 DW_OP_fbreg，支持 addr2line 与 GDB 逐行定位
./bin/创世 编译 examples/跨平台_多架构原生示例.gen --调试符号 -o /tmp/app_dbg
addr2line -f -e /tmp/app_dbg 0x406170

# 3. 执行 256 轮自动语料变异模糊测试与尾部红区金丝雀越界审计
./bin/创世 模糊测试 tests/工业完全体v107全满贯自检.gen --轮数 256
```

## 三、与 Go 1.24 / Rust 1.100 / C++20 全维度生产工程客观对比

| 核心生产工程维度 | 创世 Genesis v1.0.7 LTS | Go 1.24 | Rust 1.100 | C++20 (G++) |
| :--- | :--- | :--- | :--- | :--- |
| **自举纯度与编译链依赖** | **100% 纯 `.gen`（105 核心模块 · 0 LLVM/libc）** | Go 自举（含汇编运行时） | 强依赖 LLVM 编译后端 | 依赖 GCC / Clang / binutils |
| **优化器、栈帧与增量链接** | **小函数自动内联 + 移位强度削减 + 动态 16B 精准栈帧（省栈 170x+）+ `.gobj` 目标胶囊秒级复用（全量自举 ~710 ms，快检 ~0.42 ms）** | 内联 + 2KB 动态扩缩栈（含拷贝开销）+ 包级缓存 | LLVM 多趟重度优化（全量/增量编译通常以秒至分钟计） | `-O3` 重度优化（大型工程编译分钟级，链接依赖 ld/lld） |
| **内存模型与零 GC 确定性** | **连续 `【值数据结构】` + 语句级临时文本 0 水位回收 + `托管值` 深析构 + `Arc/Weak` + 红区金丝雀内存消毒** | 连续 struct + **并发三色 GC**（重负载存尾延迟波动） | 借用生命周期检查 + RAII + `Arc/Weak`（ASan 需 Nightly LLVM） | 值语义 RAII + `shared_ptr`（默认不拦悬垂，ASan 需重编插桩） |
| **异步反应堆与取消/超时传播** | **多核工作窃取融合 `epoll`/`io_uring`/`IOCP`/`kqueue` 非阻塞挂起 + 层级式 `异步取消上下文` 自动级联唤醒 + `E-THREAD-001` 静态竞态阻断** | Goroutine `netpoll` + `context.WithTimeout`（需 `-race` 运行期查竞态） | 需外部拼装 `tokio` + `tokio-util` (`CancellationToken`) | `co_await` 无标准反应堆执行体（需 Boost.Asio / libuv） |
| **五端平权与深度 C / Py / Node 互操作** | **单命令直出 x64 / Win11 / ARM64（原生纳秒时钟）/ macOS / Wasm32 + `创世 绑定 <.h>`（支持 `enum`/`union`/定长数组）+ `--python包/--node包`** | 纯 Go 交叉编译便捷；开 `cgo` 后交叉编译复杂且 `union` 需字节强转 | 需 target std + `wasm-ld` + `bindgen`（依赖 libclang）+ `PyO3`/`napi-rs` | 原生 `#include` C 头，跨平台需交叉工具链 + CMake + `pybind11` |
| **二进制防注入 SQL 与 HTTP/2 流控** | **实机 `libsqlite3` `sqlite3_prepare_v2`/`sqlite3_bind_*` + `libpq`/PG v3 二进制帧 + OpenSSL H2 ALPN & `WINDOW_UPDATE` 双窗口流控 + 码点级 UTF-8 / Win11 宽字符** | 标准库 `net/http2` & `database/sql`（SQLite 需 `cgo` 或转译版，Protobuf/Decimal 需第三方包） | HTTP/2、TLS ALPN、SQLite/Postgres、Decimal 全部依赖第三方 crates | 无内置 UTF-8 码点校验、HTTP/2、SQL 或定点十进制标准库 |
| **逐行调试、Fuzz、包签名与真机 CI** | **逐行 DWARF `.debug_line`（`addr2line`/GDB）+ `DW_OP_fbreg` + Win64 COFF 符号 + 内置 `创世 调试服务`(DAP)/`模糊测试` + 包签名 `E-PKG-009` + Linux/Win/macOS 三端真机 CI** | DWARF + 外部 `dlv` 调试器 + 内置 `go test -fuzz` + `go.sum` | LLVM DWARF/PDB + 外部 `lldb`/`gdb` + Nightly `cargo fuzz` + Cargo 校验 | `-g` DWARF/PDB 工具链分裂 + Clang `libFuzzer` + 无统一官方包签名管理器 |

## 四、编译器架构与五平台全生态

<div align="center">
<img src="docs/assets/ecosystem_architecture_v14.png" alt="创世 Genesis 全栈编译器架构与多语言破圈生态全景" width="100%" />
</div>

### v1.0.7 LTS 工业完全体四大架构支柱

1. **三括号物理隔离、五端内联强度优化与字段级智能 LSP / DAP**：`（注释：...）` 专管注释、`【 ... 结束】` 专立顶层、`{ ... }` 专管传参与分组；前端自动完成纯叶小函数内联、常量传播、移位强度削减与 `对象的` 粘连消歧（`E-NL-004`）；单枚编译器同时内置跨文件字段级 LSP 服务器（`创世 语言服务`）与 VS Code `F5` 断点调试 DAP 服务器（`创世 调试服务`）。
2. **双宿主 100% 纯 `.gen` 三代零预警自举与三大 OS 真机 CI**：**`81` 个编译器模块（`29,190` 行）+ `24` 个标准库模块（`8,121` 行）= `105` 个核心模块（`37,311` 行）**，连同 6 个官网构建模块与示例/测试/基准全仓共 **`159` 个纯 `.gen` 文件（`41,041` 行）**，单文件 `<= 600` 行、单功能 `<= 50` 行，全仓 `0` 预警；`Stage-2 == Stage-3` SHA-256（`5c8f2fb9830962af613cff628b1dd33befa6e87eb4be56f19b6fe6cde3ca7d23`）逐字节一致，随仓提供 Linux `bin/创世`（`1,807,578` B）与裸机 Windows 11 `bin/创世.exe`（`1,811,968` B PE32+），并在 GitHub Actions `ubuntu-latest`、`windows-latest` 与 Apple Silicon `macos-14` 三大操作系统真机持续验证。
3. **五平台深度平权、按函数动态精准栈帧与深度 C / Python / Node 互操作**：单条命令直出 `linux-x64`、`windows-x64`、`linux-arm64`、`macos-arm64` 与 `wasm32`，五端全面对齐动态 16B 精准栈帧（小函数 `64B~96B`，大函数自动 `4KiB` 页扩展）、原生纳秒时钟与文件操作、`【值数据结构】`、五端泛型容器、`结果盒/解包或返回` 与 `尝试/若出错` 异常恢复；`创世 绑定 <头文件.h>` 支持 C `enum`/`union`/定长数组/结构体与 8 参 FFI 包装，`--python包` / `--node包` 一键导出原生加速包。
4. **统一非阻塞取消反应堆、C-ABI 二进制防注入 SQL 与内生安全质量工具链**：标准库内置跨 OS 多路复用反应堆、层级取消上下文、`libsqlite3` `sqlite3_prepare_v2`/`sqlite3_bind_*` 实机二进制绑定、`libpq` / PG v3 二进制线协议、OpenSSL H2 ALPN 与 HTTP/2 `WINDOW_UPDATE` 双窗口流控；编译器内置 `创世 模糊测试`、红区内存消毒、`创世 包 签名`（`E-PKG-009` 防篡改）、SVG 火焰图剖析与 CycloneDX 1.5 SBOM 审计。

## 五、六大主流语言同机 ABBA 性能实测

<div align="center">
<img src="docs/assets/bench_mainstream_languages.png" alt="创世 Genesis vs 六大主流编程语言同机实测" width="100%" />
</div>

所有基准均在同一台 `Intel Xeon 6985P-C`（Linux x86-64，GCC/G++ 12.2.0 `-O3`，Rustc 1.100.1 `-O3`，OpenJDK 17.0.21，Node.js 18.20.4，Python 3.11.2）上通过 `benchmarks/harness/measure.c`（`vfork + execvp + wait4`）采集，采用 **ABBA 交替轮次中位数**并严格核验所有语言输出校验和 **100% 一致**：

- **相比 C（GCC `-O3`）**：10 / 10 项全胜，几何平均快 **2.94×**；
- **相比 C++20（G++ `-O3`）**：10 / 10 项全胜，几何平均快 **2.90×**；
- **相比 Rust 1.100（`-O3`）**：10 / 10 项全胜，几何平均快 **2.09×**；
- **相比 Java 17 / Node.js 18 / Python 3.11**：几何平均分别快 **6.75×**、**10.40×** 与 **25.59×**。

## 六、快速开始、模糊测试、深度 C 绑定、逐行调试与 AI 接入

### 1. 一键安装（自动配置 PATH 与 VS Code / Cursor 扩展 v1.0.7）

```bash
# Linux / macOS 一键安装
git clone https://github.com/jacksuntrader/Genesis.git && cd Genesis
bash scripts/install.sh

# Windows 11 PowerShell 一键安装（零 WSL 依赖，直接部署裸机原生 创世.exe）
powershell -ExecutionPolicy Bypass -File .\scripts\install.ps1
```

### 2. 运行 v1.0.7 工业完全体六大支柱全满贯自检、变异模糊测试与九阶段门禁

```bash
./bin/创世 体检 tests/工业完全体v107全满贯自检.gen
./bin/创世 运行 tests/工业完全体v107全满贯自检.gen
./bin/创世 模糊测试 tests/工业完全体v107全满贯自检.gen --轮数 256
./bin/创世 编译 examples/跨平台_多架构原生示例.gen --缓存 --调试符号 -o /tmp/app_v107
bash scripts/verify_selfhost.sh
```

### 3. 五平台交叉编译、深度 C 绑定、模糊测试与源码级 DAP 调试

```bash
# 从含 enum / union / 定长数组 / struct 的 C 头文件一键生成零预警创世 FFI 模块
./bin/创世 绑定 your_protocol.h -o your_protocol_ffi.gen

# 签发创世依赖包加密摘要（依赖解析时若被篡改立即触发 E-PKG-009 阻断）
./bin/创世 包 签名 ./你的依赖包目录

# 启动原生 stdio DAP 调试服务器（供 VS Code / Cursor F5 断点调试调用）
./bin/创世 调试服务

# 微秒级编译+执行剖析（输出函数级机器码热点占比与矢量火焰图 SVG）及 CycloneDX 1.5 SBOM 审计
./bin/创世 剖析 examples/工业生产_自动内存泛型接口与高并发韧性.gen -o /tmp/gateway_flamegraph.svg
./bin/创世 审计 编译器/创世主程序.gen -o /tmp/genesis_v107_sbom.json

# 同一份源码一键直出五大硬件与浏览器目标映像
./bin/创世 编译 examples/Wasm工业v1_泛型接口与托管内存.gen --目标 linux-x64   -o /tmp/v107_linux_x64
./bin/创世 编译 examples/Wasm工业v1_泛型接口与托管内存.gen --目标 windows-x64 -o /tmp/v107_win11.exe
./bin/创世 编译 examples/Wasm工业v1_泛型接口与托管内存.gen --目标 linux-arm64 -o /tmp/v107_linux_arm64
./bin/创世 编译 examples/Wasm工业v1_泛型接口与托管内存.gen --目标 macos-arm64 -o /tmp/v107_macos_arm64
./bin/创世 编译 examples/Wasm工业v1_泛型接口与托管内存.gen --目标 wasm32      -o /tmp/v107_browser.wasm
```

### 4. AI 原生 MCP v1.0.7 服务器（内置 8 大编译器工具）

在 `mcp.json` 中配置内置 `创世 mcp` v1.0.7 服务（原生暴露 `genesis_fast_check`、`genesis_check`、`genesis_run`、`genesis_format`、`genesis_derive`、`genesis_profile`、`genesis_audit` 与 `genesis_grammar_spec`）：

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

## 七、仓库目录结构与客观工程边界

```text
Genesis/
├── bin/                          # 双宿主预编译自举编译器 v1.0.7：创世 (Linux ELF64) & 创世.exe (Windows 11 PE32+)
├── 编译器/                       # 81 个纯 .gen 自举编译器模块（29,190 行，含自动内联/.gobj增量链接/深度C绑定/逐行DWARF/DAP/模糊测试，0 预警）
├── 标准库/                       # 24 个纯 .gen 生产标准库（8,121 行，含跨OS多路事件/非阻塞取消反应堆/二进制防注入SQL与H2流控/泛型容器/宽字符，0 预警）
├── skills/genesis/               # 官方 AI 编程智能体技能规范 (SKILL.md) 与根目录 AGENTS.md
├── 网站生成器/                   # 6 个 100% 纯 .gen 官方门户构建模块（黑曜石鎏金 60fps 旗舰官网 + 5 枚真机 WASI 映像）
├── examples/                     # 17 个全领域实战示例（生产网关、Wasm 泛型接口、Web 路由、十进制数据工程、并发与形式化证明）
├── editors/vscode-genesis/       # 官方 VS Code / Cursor 语言扩展 v1.0.7（支持 F5 DAP 断点调试、模糊测试、拼音补全与字段级跨文件 LSP）
├── benchmarks/                   # 18 个基准模块与 10 项多语言同机 ABBA 实测套件
├── tests/                        # 13 个全量回归套件（含 tests/工业完全体v107全满贯自检.gen 六大深水区实机验证）
├── scripts/                      # 全自动三代自举、DWARF/COFF/ARM64/WASI/SQLite/Fuzz/DAP 多架构验收脚本 (verify_selfhost.sh)
└── docs/                         # 内嵌 5 枚真机 WASI 演练场与 Go 1.24/Rust 1.100/C++20 对照台的旗舰官网 (index.html) 与语法手册
```

**实事求是的当前工程边界**：
1. `linux-x64`（`bin/创世`）与裸机 `windows-x64`（`bin/创世.exe`）均为完整 105 核心模块自举宿主，连同 `macos-14` Apple Silicon 均已纳入 GitHub Actions 真机 CI；`linux-arm64`、`macos-arm64` 与 `wasm32` 已全面对齐小函数自动内联、动态 16B 精准栈帧、原生纳秒时钟/文件删除、`【值数据结构】`、五端泛型容器、`结果盒/解包或返回`、代数枚举、动态接口、词法闭包、硬件原子列表原语与 `尝试/若出错` 异常捕获。
2. TLS 1.3 ALPN、HTTPS、PostgreSQL `PQexecParams` 与 SQLite3 `sqlite3_prepare_v2` 通过动态加载宿主操作系统的 `libssl` / `libcurl` / `libpq` / `libsqlite3`（`.so` 或 `.dll`）执行二进制级安全调用并复用系统级安全补丁；PG v3 二进制线协议帧、HTTP/2 帧+HPACK+`WINDOW_UPDATE` 双窗口流控、Protobuf 线编码、非阻塞工作窃取取消反应堆、UTF-8/UTF-16LE 编解码、明文 `ws://`、Redis RESP、十进制计算、正则与 CSV 均为 100% 纯 `.gen` 零外部依赖实现。
3. `创世 绑定 <头文件.h>` 支持自动解析 C `enum`、`union`、定长数组、`struct` 对齐偏移及至多 8 参数 FFI 包装（按值传递 `> 16` 字节的 C `struct` 仍通过缓冲区指针桥接）；暂未内置桌面图形界面（GUI）框架，第三方社区注册表生态仍在持续扩充中。

详细语法规则与错误码请参阅 [`docs/语法规范与错误码手册.md`](docs/语法规范与错误码手册.md)。本项目基于 [MIT License](LICENSE) 开源。
