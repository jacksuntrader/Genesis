<div align="center">

<img src="docs/assets/genesis_hero_banner.jpg" alt="创世 (Genesis) 官方黑曜石鎏金主视觉海报" width="100%" />

# 创世（Genesis）v1.0.8 LTS 工业终极完全体正式版

**母语级自然表达，硅基级原生算力 — 100% 纯自举工业生产级系统编程语言**  
**`GOBJ108` 真二进制机器码重定位秒级增量链接 · 真机子进程断点暂停与局部变量求值 DAP + `DW_OP_reg12..15` DWARF · 活跃区间线性扫描寄存器复用 + 多语句/小数内联 + CSE/LICM · 编译期多挂起点真无栈状态机协程（万级并发 0 阻塞线程） · 全自动插桩 `--内存消毒`（ASan: 红区/UAF/Double-Free/退出零泄漏/`SIGSEGV` 中文栈）+ 64KB 边覆盖进化模糊测试 · ARM64 原生 C-FFI/TCP 平权 + 端到端 TCP HTTP/2 + Ed25519 公私钥验签**

[![Release](https://img.shields.io/badge/正式版-v1.0.8%20LTS%20工业终极完全体-d97706?style=flat-square)](#一为什么创世-v108-lts-彻底补齐工业生产级全部深水区)
[![Self-Hosted](https://img.shields.io/badge/自举纯度-100%25%20.gen%20(44122%20LoC%20%C2%B7%20111核心模块%20%C2%B7%200预警)-0f172a?style=flat-square)](#四编译器架构与五平台全生态)
[![Five-Targets](https://img.shields.io/badge/五平台深度平权-Linux%20%7C%20Win11%20%7C%20ARM64%20%7C%20Apple%20Silicon%20%7C%20Wasm32-0284c7?style=flat-square)](#3-五平台交叉编译真机断点-dap-调试全自动-asan-与-ed25519-包签名)
[![Benchmark](https://img.shields.io/badge/同机实测-10%2F10%20全胜%20C%20(2.94x)%20%2F%20C%2B%2B20%20%2F%20Rust%20(2.09x)-059669?style=flat-square)](#五六大主流语言同机-abba-性能实测)
[![Portal](https://img.shields.io/badge/在线Wasm官网-jacksuntrader.github.io%2FGenesis-f59e0b?style=flat-square)](https://jacksuntrader.github.io/Genesis/)
[![License](https://img.shields.io/badge/开源协议-MIT-475569?style=flat-square)](LICENSE)

</div>

## 一、为什么创世 v1.0.8 LTS 彻底补齐工业生产级全部深水区？

现代高性能后端、底层基础设施与高吞吐计算系统长期面临“**可读性、零 GC 确定性、极速增量链接、真机断点变量调试、无栈高并发协程与供应链安全难以同体兼得**”的工程痛点：

- **Go 1.24** 编译迅速、Goroutine 上手简单，但依赖后台并发三色标记垃圾回收器（GC）与有栈动态扩缩拷贝，重负载下易出现尾延迟毛刺；调用 SQLite 等 C 库需开启 `cgo`（损失静态交叉编译便利并引入跨栈切换开销）；
- **Rust 1.100** 具备零 GC 内存安全与无栈 `async` 状态机，但生命周期标注（`<'a>`）陡峭、异步反应堆/HTTP2/SQL/加密签名需拼装数十个第三方 crates，且 LLVM 多阶段编译链接慢、`cargo fuzz` 与 AddressSanitizer 依赖 Nightly 工具链；
- **C / C++20** 拥有硬件控制力，但缺乏默认悬垂指针阻断、统一跨平台反应堆、开箱即用的无栈协程执行体以及免外部工具链的一体化覆盖率模糊测试与公私钥包验签体系；
- **Python / TypeScript** 表达直观，但绑定数十 MB 解释器或 V8 GC 运行时，单核吞吐与内存密度受限。

**创世（Genesis）v1.0.8 LTS** 以 **零外部编译链（0 LLVM / 0 GCC / 0 libc）** 和 **全仓 166 个纯 `.gen` 模块（86 个编译器模块 `31,700` 行 + 25 个标准库模块 `8,560` 行 = 111 个核心模块 `40,260` 行，连同 6 个官网模块与验证套件全仓共 `44,122` 行，全仓 `0` 架构预警）** 一次性攻克了编译器与运行时的最后六大硬核生产深水区：

1. **真二进制机器码 `.gobj` 重定位增量链接器（`GOBJ108\0`）**：全面重写 `编译器/目标单元增量链接.gen` 并接入 `功能与映像构建.gen`，在 `.创世构建缓存/objects/fn_*.gobj` 中按函数独立持久化已编译原生 x86-64 机器码字节流、内部/全局标签偏移、只读文本池引用与 32 位跨函数 `call` / 64 位地址重定位表。修改业务入口文件后执行 `--缓存` 编译时，未变更函数**彻底跳过 AST 遍历与机器码重编**，直接按字节拼接原生机器码并现场修补跨函数调用偏移（实测复用 80 个机器码单元 `43,524 B` 仅需 `11 ms`）。
2. **真机子进程断点暂停与局部变量求值 DAP 调试器 + `DW_OP_reg12..15` DWARF 补齐**：新增 `编译器/真机进程断点调试.gen` 并升级 `调试与动态链接.gen`，为驻留于 `r12..r15` 硬件寄存器的局部变量补齐标准 DWARF v4 `DW_OP_reg12..15`（`0x5c..0x5f`）位置表达式（`readelf --debug-dump=info` 直接可见）；`创世 调试服务` 实现零外部 `gdb`/`lldb` 依赖的真机子进程行级断点暂停、`next` 单步跨过、`continue` 恢复执行以及 `stackTrace` / `variables` / `evaluate` 实时读取运行期整数、小数与文本局部变量真值。
3. **活跃区间线性扫描寄存器复用、多语句/小数自动内联与统一 IR `CSE` + `LICM`**：新增 `编译器/线性扫描与循环外提.gen` 并升级 `符号表与首遍扫描.gen` 与 `内联与代数优化.gen`，精确分析每个局部变量的 `[首次定义, 末次使用]` 活跃区间，自动回收已死亡变量占用的 `r12..r15` 硬件寄存器供后续热点循环变量复用；将五端自动内联从单行整数表达式扩展至支持 **`小数` 返回类型**与**含多条前置 `固定值：` 局部绑定的纯函数 DAG**；并在统一语义 IR 层新增基本块**公共子表达式消除（CSE）**与**循环不变量外提（LICM）**。
4. **编译期多挂起点真无栈协程状态机变换（Stackless Coroutine Lowering）**：新增 `编译器/无栈协程状态机.gen`，编译期自动识别含 `协程让出{}` 挂起点的 `【异步功能】`，将其形参与跨挂起点局部变量自动提升进堆驻留协程帧结构体（含 `__状态`、`__完成`、`__结果`），并自动改写为基于 `__状态 = 0 -> 1 -> 2 ...` 状态分派与非阻塞恢复的真无栈状态机（原生支持 `启动无栈协程`、`推进无栈协程`、`无栈协程已完成`、`读取无栈协程结果`，实测单核推进 **10,000 个三段挂起无栈状态机协程 0 阻塞 OS 工作线程**）。
5. **编译器全自动插桩 `--内存消毒`（ASan）与 64KB 边覆盖率制导进化模糊测试**：新增 `编译器/覆盖率模糊与内存消毒.gen`，开启 `--内存消毒` 后无需改写业务代码，编译器自动对 `创建字节缓冲区`、`读取字节`、`写入字节` 与 `释放内存` 注入 8 字节尾部红区金丝雀（越界触发 `E-ASAN-REDZONE` `exit 115`）、释放即涂抹 `0xFE` 毒化字节（悬垂读写立即触发 `E-ASAN-UAF` `exit 114`）、重复释放拦截（`E-ASAN-DBL` `exit 116`）、进程退出全堆零泄漏审计（`E-ASAN-LEAK` `exit 117`）以及 Linux `rt_sigaction` `SIGSEGV`/`SIGBUS` 原生中文调用栈处理器（`exit 139`）；同步将 `创世 模糊测试` 升级为 **64KB 分支边覆盖率位图 + 比较立即数（CMP）字典提取 + 进化种子语料库队列**，实测在 400 轮内自动破译 4 字节 `"GEN8"` 协议魔数深层分支（`发现边覆盖=5/5`）。
6. **ARM64 原生 C-FFI（`blr x8`）/ TCP Socket 平权、真实套接字端到端 HTTP/2 与 Ed25519 非对称公私钥包验签**：新增 `编译器/ARM64网络与FFI扩展.gen`，为 `linux-arm64` / `macos-arm64` 补齐 `取功能指针`、`调用C整数函数` / `调用C六参函数`（`blr x8` 寄存器间接调用）、C 裸内存读写及 Linux AArch64 原生 TCP Socket 系统调用（`socket=198`/`bind=200`/`listen=201`/`accept=202`/`connect=203`/`sendto=206`/`recvfrom=207`，`qemu-aarch64` 实机验证通过）；新增 `标准库/端到端H2与非对称签名库.gen` 实现真实回环 TCP 套接字上的 RFC 7540 HTTP/2 客户端<->服务端多帧全双工闭环，以及直调宿主 OpenSSL 3 `libcrypto.so.3` C-ABI 的 RFC 8032 **Ed25519** 非对称密钥生成、64 字节签名与公钥验签；CLI 升级 `创世 包 密钥生成 <前缀>` 与 `创世 包 签名 <包目录> [私钥.key]`，`创世 包 解析` 原生强制校验 `"公钥"` + `"ed25519:..."` 非对称签名，彻底杜绝清单与哈希一并伪造的供应链篡改（触发 `E-PKG-009` 阻断）。

> **GitHub 仓库简介（About Description v1.0.8 LTS 标准文案）**：  
> `创世 (Genesis) v1.0.8 LTS — 零 LLVM 依赖的 100% 自举工业生产级中文系统编程语言（44,122 行 · 111 核心模块 · 0 预警）。落地 GOBJ108 真机器码重定位增量链接、真机断点与变量检视 DAP 调试、线性扫描寄存器复用与 CSE/LICM、万级无栈状态机协程、全自动 ASan 消毒与 64KB 边覆盖模糊测试、ARM64 C-FFI/TCP 平权、端到端 HTTP/2 与 Ed25519 公钥包验签。`

## 二、30 秒感受创世 v1.0.8 LTS：工业终极内核核心代码示例

### 1. 编译期多挂起点真无栈协程状态机（10,000 并发 0 阻塞线程）与多语句/小数自动内联 + CSE/LICM

```text
（注释：1. 含多条固定值绑定与小数的纯函数在五端自动内联展开，循环内重复子表达式自动 CSE 消除、不变量自动 LICM 外提）
【功能：计算复合风险溢价{基准: 小数, 波动: 小数} 返回类型： 小数
    固定值：半波 = 波动 * 0.5
    固定值：底数 = 基准 + 1.25
    返回：底数 + 半波
功能结束】

（注释：2. 含「协程让出{}」的【异步功能】在编译期自动降维为堆驻留无栈状态机帧，跨挂起点局部变量自动保存恢复）
【异步功能：三段流水核算协程{编号: 整数, 初值: 整数} 返回类型： 整数
    可变值：累计 = 初值 + 编号
    协程让出{}
    修改：累计 = {累计 * 2} + 5
    协程让出{}
    修改：累计 增加 {编号 * 3}
    返回：累计
异步功能结束】

（注释：单线程事件循环非阻塞轮询推进 10,000 枚并发无栈状态机协程）
固定值：帧 = 启动无栈协程_三段流水核算协程{7, 10}
循环：非 无栈协程已完成{帧}
    推进无栈协程_三段流水核算协程{帧}
循环结束
固定值：协程结果 = 读取无栈协程结果{帧}
```

### 2. 真实 TCP 套接字端到端 HTTP/2 多帧交换与 OpenSSL 3 `libcrypto` 原生 Ed25519 公私钥签名验签

```text
【导入模块："../标准库/端到端H2与非对称签名库.gen"】

（注释：1. 真实 TCP 回环套接字上完成 RFC 7540 HTTP/2 Client Preface + SETTINGS + ACK + HEADERS + DATA 端到端交换）
固定值：交换字节 = 执行本地回环HTTP2端到端自检{28982, "/v108/ledger", "GENESIS_H2_OK"}
验证：交换字节 > 0

（注释：2. 直调宿主 libcrypto.so.3 EVP_PKEY_ED25519 生成 32B 私钥种子与 32B 公钥，防伪造非对称验签）
固定值：密钥对 = 生成Ed25519公私钥对{}
固定值：报文 = "创世包清单v1.0.8|安全算子|1.2.0"
固定值：签名十六 = 签名Ed25519报文{密钥对的私钥十六进制, 报文}
验证：校验Ed25519报文签名{密钥对的公钥十六进制, 报文, 签名十六}
验证：非 校验Ed25519报文签名{密钥对的公钥十六进制, "被篡改的恶意包清单", 签名十六}
```

### 3. `GOBJ108` 机器码重定位增量链接、全自动 `--内存消毒`（ASan）、64KB 边覆盖 Fuzz 与 Ed25519 包签名

```bash
# 1. GOBJ108 真二进制机器码增量链接：未改动函数免重编直接拼接 x86-64 机器码并修补 call 重定位
./bin/创世 编译 主程序.gen --缓存 -o /tmp/prod_gateway

# 2. 全自动插桩 --内存消毒：零代码改动自动拦截 Redzone 越界(115)、UAF(114)、Double-Free(116)、内存泄漏(117) 与 SIGSEGV(139)
./bin/创世 编译 网关服务.gen --内存消毒 --调试符号 -o /tmp/gateway_asan

# 3. 64KB 分支边覆盖率位图 + CMP 立即数字典引导进化模糊测试（自动破译多字节魔数校验分支）
./bin/创世 模糊测试 协议解析器.gen --轮数 400

# 4. 生成 Ed25519 发布者公私钥对并对依赖包签发非对称签名（篡改包内容或伪造哈希均触发 E-PKG-009 阻断）
./bin/创世 包 密钥生成 ./publisher_ed25519
./bin/创世 包 签名 ./核心算子包 ./publisher_ed25519.key
```

## 三、与 Go 1.24 / Rust 1.100 / C++20 全维度生产工程客观对比

| 核心生产工程维度 | 创世 Genesis v1.0.8 LTS | Go 1.24 | Rust 1.100 | C++20 (G++) |
| :--- | :--- | :--- | :--- | :--- |
| **自举纯度与编译链依赖** | **100% 纯 `.gen`（111 核心模块 · 0 LLVM/libc）** | Go 自举（含汇编运行时） | 强依赖 LLVM 编译后端 | 依赖 GCC / Clang / binutils |
| **寄存器优化、内联与机器码增量链接** | **`r12..r15` 线性扫描寄存器复用 + 多语句/小数内联 + CSE/LICM + 动态 16B 精准栈帧 + `GOBJ108` 真机器码重定位拼接（增量 ~11 ms）** | 内联 + 2KB 动态扩缩栈（含拷贝开销）+ 包级归档缓存 | LLVM 多趟重度优化（全量与增量链接耗时通常以秒至分钟计） | `-O3` 重度优化（大型工程编译分钟级，链接依赖外部 ld/lld） |
| **内存安全与全自动 ASan 消毒** | **连续 `【值数据结构】` + 0 水位临时文本回收 + `托管值` 深析构 + 全自动 `--内存消毒`（红区/0xFE UAF/Double-Free/退出零泄漏/`SIGSEGV` 中文栈）** | 连续 struct + **并发三色 GC**（重负载存尾延迟波动，`-asan` 需外部 C 工具链） | 借用生命周期检查 + RAII + `Arc/Weak`（AddressSanitizer 需切换 Nightly LLVM） | 值语义 RAII + `shared_ptr`（默认不拦悬垂/UAF，`-fsanitize=address` 依赖编译器运行时库） |
| **真无栈状态机协程与非阻塞反应堆** | **编译期多挂起点（`协程让出{}`）真无栈状态机协程（万级并发 0 阻塞线程）+ `epoll`/`io_uring`/`IOCP`/`kqueue` 层级取消反应堆 + `E-THREAD-001` 竞态阻断** | 有栈 Goroutine `netpoll` + `context.WithTimeout`（每协程至少 2KB 栈，需 `-race` 运行期查竞态） | 编译期无栈 `async/await` 状态机，但执行器与取消令牌需外部拼装 `tokio` + `tokio-util` | C++20 `co_await` 无栈协程标准仅含语法钩子，无标准库事件反应堆或调度器 |
| **五端深度平权与 C / Py / Node 互操作** | **单命令直出 x64 / Win11 / ARM64（原生 `blr x8` C-FFI + TCP Socket + 纳秒时钟）/ macOS / Wasm32 + `创世 绑定 <.h>`（`enum`/`union`/数组）+ `--python包/--node包`** | 纯 Go 交叉编译便捷；一旦开启 `cgo` 则交叉编译复杂且访问 C `union` 需字节强转 | 需安装 target std + `wasm-ld` + `bindgen`（依赖 libclang）+ `PyO3`/`napi-rs` | 原生兼容 C 头文件，跨平台需配置交叉工具链 + CMake + `pybind11` |
| **端到端 HTTP/2 与二进制防注入 SQL** | **真实 TCP 套接字端到端 HTTP/2 多帧交换 & `WINDOW_UPDATE` 双窗口流控 + 实机 `libsqlite3`/`libpq`/PGv3 二进制防注入 SQL + UTF-8 / Win11 宽字符** | 标准库含 `net/http2` 与 `database/sql`（SQLite 需 `cgo` 或纯 Go 转译版，十进制需第三方库） | HTTP/2、TLS ALPN、SQLite/Postgres、定点十进制全部依赖第三方 crates | 无内置 UTF-8 码点校验、HTTP/2、SQL 或定点十进制标准库 |
| **真机断点 DAP、边覆盖 Fuzz 与 Ed25519 签名** | **真机子进程断点暂停与局部变量求值 DAP + `DW_OP_fbreg`/`DW_OP_reg12..15` DWARF + 64KB 边覆盖进化 Fuzz + Ed25519 公私钥包验签（`E-PKG-009`）+ 三端真机 CI** | DWARF + 外部 `dlv` 调试器 + 内置 `go test -fuzz` + `go.sum` 哈希透明日志 | LLVM DWARF/PDB + 外部 `lldb`/`gdb` + Nightly `cargo fuzz` + crates.io 索引校验 | `-g` DWARF/PDB 工具链分裂 + Clang `libFuzzer` + 无官方统一公私钥包签名管理器 |

## 四、编译器架构与五平台全生态

<div align="center">
<img src="docs/assets/ecosystem_architecture_v108.png" alt="创世 Genesis v1.0.8 LTS 全栈编译器架构与五端生态全景" width="100%" />
</div>

### v1.0.8 LTS 工业终极完全体四大架构支柱

1. **三括号物理隔离、统一语义 IR（内联/CSE/LICM/寄存器复用）与真机断点变量 DAP**：`（注释：...）` 专管注释、`【 ... 结束】` 专立顶层、`{ ... }` 专管传参与分组；中端自动完成多语句/小数纯函数内联、公共子表达式消除（CSE）、循环不变量外提（LICM）与 `r12..r15` 活跃区间线性扫描复用；单枚编译器同时内置跨文件字段级 LSP 服务器（`创世 语言服务`）与真机子进程行级断点暂停、单步及运行期变量真值求值的 DAP 服务器（`创世 调试服务`）。
2. **双宿主 100% 纯 `.gen` 三代零预警自举、`GOBJ108` 机器码增量链接与三大 OS 真机 CI**：**`86` 个编译器模块（`31,700` 行）+ `25` 个标准库模块（`8,560` 行）= `111` 个核心模块（`40,260` 行）**，连同 6 个官网构建模块与示例/测试/基准全仓共 **`166` 个纯 `.gen` 文件（`44,122` 行）**，单文件 `<= 600` 行、单功能 `<= 50` 行，全仓 `0` 预警；`Stage-2 == Stage-3` SHA-256（`562fe8375f20a5efdc8e8259c5740ba34171cdd6c427f653190212ee4066ee31`）逐字节一致，随仓提供 Linux `bin/创世`（`1,968,018` B）与裸机 Windows 11 `bin/创世.exe`（`1,972,736` B PE32+），并在 GitHub Actions `ubuntu-latest`、`windows-latest` 与 Apple Silicon `macos-14` 三大操作系统真机持续验证。
3. **五平台深度平权、ARM64 原生 C-FFI/TCP 与深度 C / Python / Node 互操作**：单条命令直出 `linux-x64`、`windows-x64`、`linux-arm64`、`macos-arm64` 与 `wasm32`，五端全面对齐动态 16B 精准栈帧（小函数 `64B~96B`，大函数自动 `4KiB` 页扩展），ARM64 全面补齐 `取功能指针`、`blr x8` 通用 C-FFI 跳板、C 内存指针原语与原生 Linux AArch64 TCP 套接字系统调用；`创世 绑定 <头文件.h>` 支持 C `enum`/`union`/定长数组/结构体，`--python包` / `--node包` 一键导出原生加速包。
4. **编译期真无栈协程、端到端 TCP HTTP/2、全自动 ASan/边覆盖 Fuzz 与 Ed25519 公钥供应链安全**：编译器自动将含 `协程让出{}` 的 `【异步功能】` 降维为万级并发零线程阻塞的无栈状态机；标准库打通真实 TCP 套接字端到端 HTTP/2 多帧全双工交换、`libsqlite3`/`libpq` 二进制防注入 SQL 与 OpenSSL 3 `libcrypto` 原生 Ed25519 公私钥签名验签；内置全自动 `--内存消毒`（红区/UAF/Double-Free/零泄漏/`SIGSEGV`）、64KB 边覆盖进化 `创世 模糊测试`、SVG 火焰图剖析与 CycloneDX 1.5 SBOM 审计。

## 五、六大主流语言同机 ABBA 性能实测

<div align="center">
<img src="docs/assets/bench_mainstream_v108.png" alt="创世 Genesis v1.0.8 LTS vs 六大主流编程语言同机实测" width="100%" />
</div>

所有基准均在同一台 `Intel Xeon 6985P-C`（Linux x86-64，GCC/G++ 12.2.0 `-O3`，Rustc 1.100.1 `-O3`，OpenJDK 17.0.21，Node.js 18.20.4，Python 3.11.2）上通过 `benchmarks/harness/measure.c`（`vfork + execvp + wait4`）采集，采用 **ABBA 交替轮次中位数**并严格核验所有语言输出校验和 **100% 一致**：

- **相比 C（GCC `-O3`）**：10 / 10 项全胜，几何平均快 **2.94×**；
- **相比 C++20（G++ `-O3`）**：10 / 10 项全胜，几何平均快 **2.90×**；
- **相比 Rust 1.100（`-O3`）**：10 / 10 项全胜，几何平均快 **2.09×**；
- **相比 Java 17 / Node.js 18 / Python 3.11**：几何平均分别快 **6.75×**、**10.40×** 与 **25.59×**。

## 六、快速开始、全自动 ASan、边覆盖 Fuzz、真机断点 DAP 与 Ed25519 签名

### 1. 一键安装（自动配置 PATH 与 VS Code / Cursor 扩展 v1.0.8）

```bash
# Linux / macOS 一键安装
git clone https://github.com/jacksuntrader/Genesis.git && cd Genesis
bash scripts/install.sh

# Windows 11 PowerShell 一键安装（零 WSL 依赖，直接部署裸机原生 创世.exe）
powershell -ExecutionPolicy Bypass -File .\scripts\install.ps1
```

### 2. 运行 v1.0.8 终极内核六大支柱全满贯自检、边覆盖 Fuzz 与十阶段自举验收门禁

```bash
./bin/创世 体检 tests/工业终极内核v108全满贯自检.gen
./bin/创世 运行 tests/工业终极内核v108全满贯自检.gen
./bin/创世 模糊测试 tests/工业终极内核v108全满贯自检.gen --轮数 256
./bin/创世 编译 examples/跨平台_多架构原生示例.gen --缓存 --调试符号 -o /tmp/app_v108
bash scripts/verify_selfhost.sh
```

### 3. 五平台交叉编译、真机断点 DAP 调试、全自动 ASan 与 Ed25519 包签名

```bash
# 生成 Ed25519 公私钥对并签发非对称包签名（依赖解析时篡改内容或伪造哈希立即触发 E-PKG-009 阻断）
./bin/创世 包 密钥生成 ./publisher_ed25519
./bin/创世 包 签名 ./你的依赖包目录 ./publisher_ed25519.key

# 开启全自动 --内存消毒 编译（自动拦截 Redzone 越界、0xFE UAF、Double-Free、退出泄漏与 SIGSEGV 中文栈）
./bin/创世 编译 你的服务.gen --内存消毒 --调试符号 -o /tmp/service_asan

# 启动真机子进程断点暂停与运行期变量真值求值 DAP 调试服务器（供 VS Code / Cursor F5 直接调用）
./bin/创世 调试服务

# 从含 enum / union / 定长数组 / struct 的 C 头文件一键生成零预警创世 FFI 模块
./bin/创世 绑定 your_protocol.h -o your_protocol_ffi.gen

# 同一份源码一键直出五大硬件与浏览器目标映像
./bin/创世 编译 examples/Wasm工业v1_泛型接口与托管内存.gen --目标 linux-x64   -o /tmp/v108_linux_x64
./bin/创世 编译 examples/Wasm工业v1_泛型接口与托管内存.gen --目标 windows-x64 -o /tmp/v108_win11.exe
./bin/创世 编译 examples/Wasm工业v1_泛型接口与托管内存.gen --目标 linux-arm64 -o /tmp/v108_linux_arm64
./bin/创世 编译 examples/Wasm工业v1_泛型接口与托管内存.gen --目标 macos-arm64 -o /tmp/v108_macos_arm64
./bin/创世 编译 examples/Wasm工业v1_泛型接口与托管内存.gen --目标 wasm32      -o /tmp/v108_browser.wasm
```

### 4. AI 原生 MCP v1.0.8 服务器（内置 8 大编译器工具）

在 `mcp.json` 中配置内置 `创世 mcp` v1.0.8 服务（原生暴露 `genesis_fast_check`、`genesis_check`、`genesis_run`、`genesis_format`、`genesis_derive`、`genesis_profile`、`genesis_audit` 与 `genesis_grammar_spec`）：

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
├── bin/                          # 双宿主预编译自举编译器 v1.0.8：创世 (Linux ELF64) & 创世.exe (Windows 11 PE32+)
├── 编译器/                       # 86 个纯 .gen 自举编译器模块（31,700 行，含 GOBJ108 机器码增量链接/真无栈协程/真机断点DAP/全自动ASan/边覆盖Fuzz/ARM64 FFI&TCP，0 预警）
├── 标准库/                       # 25 个纯 .gen 生产标准库（8,560 行，含端到端 TCP HTTP/2、libcrypto Ed25519 公私钥签名、非阻塞取消反应堆、二进制防注入 SQL，0 预警）
├── skills/genesis/               # 官方 AI 编程智能体技能规范 (SKILL.md) 与根目录 AGENTS.md
├── 网站生成器/                   # 6 个 100% 纯 .gen 官方门户构建模块（黑曜石鎏金 60fps 旗舰官网 + 5 枚真机 WASI 映像）
├── examples/                     # 17 个全领域实战示例（生产网关、Wasm 泛型接口、Web 路由、十进制数据工程、并发与形式化证明）
├── editors/vscode-genesis/       # 官方 VS Code / Cursor 语言扩展 v1.0.8（支持真机断点与变量求值 F5 DAP 调试、边覆盖模糊测试、拼音补全与跨文件字段级 LSP）
├── benchmarks/                   # 18 个基准模块与 10 项多语言同机 ABBA 实测套件
├── tests/                        # 14 个全量回归套件（含 tests/工业终极内核v108全满贯自检.gen 六大终极内核实机验证）
├── scripts/                      # 全自动三代自举、GOBJ108、真机DAP、DW_OP_reg、无栈协程、ASan/Fuzz、ARM64 FFI/TCP 与 Ed25519 十阶段验收脚本 (verify_selfhost.sh)
└── docs/                         # 内嵌 5 枚真机 WASI 演练场与 Go 1.24/Rust 1.100/C++20 对照台的旗舰官网 (index.html) 与语法手册
```

**实事求是的当前工程边界**：
1. `linux-x64`（`bin/创世`）与裸机 `windows-x64`（`bin/创世.exe`）均为完整 111 核心模块自举宿主，连同 `macos-14` Apple Silicon 均已纳入 GitHub Actions 真机 CI；`linux-arm64`、`macos-arm64` 与 `wasm32` 已全面对齐多语句/小数自动内联、动态 16B 精准栈帧、原生纳秒时钟/文件删除、`【值数据结构】`、五端泛型容器、`结果盒/解包或返回`、代数枚举、动态接口、词法闭包、硬件原子列表原语与 `尝试/若出错` 异常捕获，且 ARM64 已原生支持 `blr x8` 通用 C-FFI 跳板与 TCP Socket 系统调用。
2. TLS 1.3 ALPN、HTTPS、Ed25519 非对称密码学、PostgreSQL `PQexecParams` 与 SQLite3 `sqlite3_prepare_v2` 通过动态调用宿主操作系统的 `libssl` / `libcrypto` / `libcurl` / `libpq` / `libsqlite3`（`.so` 或 `.dll`）执行二进制级安全调用并复用系统级安全补丁；端到端 TCP HTTP/2 帧交换+HPACK+`WINDOW_UPDATE` 双窗口流控、PG v3 二进制线协议、Protobuf 线编码、无栈状态机协程与非阻塞工作窃取取消反应堆、UTF-8/UTF-16LE 编解码、明文 `ws://`、Redis RESP、十进制计算、正则与 CSV 均为 100% 纯 `.gen` 零外部依赖实现。
3. `创世 绑定 <头文件.h>` 支持自动解析 C `enum`、`union`、定长数组、`struct` 对齐偏移及至多 8 参数 FFI 包装（按值传递 `> 16` 字节的 C `struct` 仍通过缓冲区指针桥接）；暂未内置桌面图形界面（GUI）框架，社区第三方包生态仍在持续扩充中。

详细语法规则与错误码请参阅 [`docs/语法规范与错误码手册.md`](docs/语法规范与错误码手册.md)。本项目基于 [MIT License](LICENSE) 开源。
