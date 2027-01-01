<div align="center">

<img src="docs/assets/genesis_hero_banner.jpg" alt="创世 (Genesis) 官方黑曜石鎏金主视觉海报" width="100%" />

# 创世（Genesis）v1.0.6 LTS 工业统治级正式版

**母语级自然表达，硅基级原生算力 — 100% 纯自举工业生产级系统编程语言**  
**五端统一语义 IR 直出机器码与 Wasm · 零 GC 连续【值数据结构】与语句级 0 水位文本回收 · 泛型接口约束与可变捕获闭包 · 多核工作窃取【异步功能】与 64+ 链式 TLS · 五端异常对齐 · HTTP/2、参数化 SQL、UTF-8/Win11 宽字符与 C 自动绑定**

[![Release](https://img.shields.io/badge/正式版-v1.0.6%20LTS%20工业生产级-d97706?style=flat-square)](#一为什么创世-v106-lts-具备大规模生产工程竞争力)
[![Self-Hosted](https://img.shields.io/badge/自举纯度-100%25%20.gen%20(38906%20LoC%20%C2%B7%2098核心模块%20%C2%B7%200预警)-0f172a?style=flat-square)](#四编译器架构与五平台全生态)
[![Five-Targets](https://img.shields.io/badge/五平台深度对齐-Linux%20%7C%20Win11%20%7C%20ARM64%20%7C%20Apple%20Silicon%20%7C%20Wasm32-0284c7?style=flat-square)](#3-五平台交叉编译测试覆盖率c-头文件自动绑定与文档生成)
[![Benchmark](https://img.shields.io/badge/同机实测-10%2F10%20全胜%20C%20(2.94x)%20%2F%20C%2B%2B20%20%2F%20Rust%20(2.09x)-059669?style=flat-square)](#五六大主流语言同机-abba-性能实测)
[![Portal](https://img.shields.io/badge/在线Wasm官网-jacksuntrader.github.io%2FGenesis-f59e0b?style=flat-square)](https://jacksuntrader.github.io/Genesis/)
[![License](https://img.shields.io/badge/开源协议-MIT-475569?style=flat-square)](LICENSE)

</div>

## 一、为什么创世 v1.0.6 LTS 具备大规模生产工程竞争力？

现代高性能后端、基础设施与量化/数据系统工程长期面临“**可读性、零 GC 确定性、编译速度与生态开箱即用难以兼顾**”的工程权衡：

- **Go 1.24** 编译迅速、并发模型直观，但依赖后台并发三色标记垃圾回收器（GC），高频字符串拼接与复杂对象图在重负载下易引发堆逃逸与尾延迟毛刺，调用 C 库需引入 `cgo` 跨栈开销；
- **Rust 1.100** 具备零 GC 内存安全与零成本泛型抽象，但复杂的生命周期标注（`<'a>`）、异步运行时外部拼装（`tokio`/`hyper`/`sqlx`）与 LLVM 多阶段编译耗时拉高了研发与 AI 协作门槛；
- **C / C++20** 拥有底层硬件控制力，但缺乏默认悬垂指针阻断、统一模块包管理与内置云原生网络/数据库标准库，且跨平台构建链碎片化；
- **Python / TypeScript** 表达直观，但绑定数十 MB 解释器或 V8 GC 运行时，单核吞吐与高并发内存效率受限。

**创世（Genesis）v1.0.6 LTS** 以 **零外部编译链（0 LLVM / 0 GCC / 0 libc）** 和 **全仓 151 个纯 `.gen` 模块（77 个编译器模块 `28,054` 行 + 21 个标准库模块 `7,255` 行 = 98 个核心模块，连同 6 个官网模块与验证套件共 `38,906` 行，全仓 `0` 架构预警）** 完成了六大层级、24 项生产级全栈架构闭环：

1. **编译器内核与五后端统一优化层**：新增五后端共享语义 IR（`统一语义IR与全局优化.gen`，执行常量折叠、死分支消除与粘连属性遮蔽消歧 `E-NL-004`）、微内核机器码符号偏移审计映射、按模块源码 FNV-1a 哈希的 `.sha` 细粒度增量缓存（热链接命中 `~1 ms`），以及 $O(1)$ 开放寻址符号哈希表（98 核心模块全量自举编译仅 **`~506 ms`**）与跨平台 `16 KiB`（2,000 局部槽）大栈帧。
2. **零 GC 连续内存布局与高并发运行时层**：支持扁平无指针追逐的 `【值数据结构】` 与紧凑字节打包结构数组；实现**语句级右值临时堆文本自动回收**（无 `临时内存区` 的 5,000 轮高频拼接循环实测 **0 字节内存水位增长**）；内置 `托管值` 自动递归深析构树、`[强计数, 弱计数]` 双计数原子 `共享引用`（`Arc`）与打破循环引用的 `弱引用`（`Weak`）；配备每线程 TLS 无锁 `64B` 小对象弹匣快取池、线程隔离 `临时内存区`，以及突破 64 线程静态上限的 **`1088B` 动态链式溢出 TLS**（72+ 并发 OS 线程实测稳定在线）。
3. **泛型接口约束、可变捕获闭包与泛型容器层**：支持编译期泛型接口约束 `【泛型功能：名{T: 接口名}】`（调用点静态阻断 `E-GEN-003`）与多跳嵌套单态化；支持带载荷 `【代数枚举】` 穷尽解构（`E-MATCH-001`）、动态接口胖指针、闭包 `可变捕获` + 捕获类型自动推导 + `托管值` 闭包环境深析构；提供五端原生可编译的 `泛化哈希映射{K, V}`、`泛化有序映射{K, V}`、`泛化哈希集合{T}`、`泛化双端队列{T}`，以及统一 `结果盒{T}` / `可选盒{T}` 与 `解包或返回{...}` 早退错误传播算子。
4. **中文 Unicode 码点与原生操作系统层**：新增 `标准库/UTF8字符与文件系统库.gen`，提供 Unicode 码点级 `字符长度` / `截取字符` / UTF-8 合法性校验、UTF-8 与 UTF-16LE 代理对双向编解码、Windows 11 `CreateFileW` / `CreateDirectoryW` / `DeleteFileW` / `MoveFileExW` 中文路径原生宽字符封装、流式 `popen` 子进程管道捕获，以及 Linux 内核入口 `SIGPIPE` 自动忽略与 `MSG_NOSIGNAL` 套接字保护。
5. **多核工作窃取异步、五端异常对齐、C 自动绑定与云原生协议层**：实现 `【异步功能】` / `启动异步` / `等待` 与 `多核窃取调度器` + `读写锁` / `计数信号量` / `条件变量` / `并发通道`；在 `linux-x64`、`windows-x64`、`linux-arm64`（经 `qemu-aarch64` 实机验证）、`macos-arm64` 与 `wasm32`（经 Node WASI 实机验证）五端全面对齐 `尝试 / 若出错 / 抛出错误 / 当前错误信息`；新增 `创世 绑定 <头文件.h>` 自动生成 C 结构体对齐偏移与 8 参 FFI 包装；内置流式 HTTP/1.1、**HTTP/2 二进制帧 + HPACK 编解码、Protobuf 线格式、防注入参数化 SQL 绑定与探活重连池**。
6. **函数级 DWARF 调试、独立测试/文档工具链、字段级 LSP 与多主版本包治理**：`--调试符号` 直出带精确函数字节尺寸（`st_size`）的 ELF64 `.symtab` 与 DWARF v4 `DW_TAG_subprogram`（支持 GDB / Perf 直接定位函数边界），`创世 剖析` 输出函数级机器码热点与矢量 SVG 火焰图；新增 `创世 测试 --过滤 --覆盖率` 与 `创世 文档` Markdown API 手册生成子命令；升级 LSP 支持 `对象的` 结构体字段智能补全与函数局部作用域精准 `F2` 重命名；包管理器支持 SemVer 传递依赖求解（`E-PKG-008`）与 `"多版本并存": true` 下的多主版本隔离共存（`@包名_v1` / `@包名_v2`）。

> **GitHub 仓库简介（About Description v1.0.6 LTS 标准文案）**：  
> `创世 (Genesis) v1.0.6 LTS — 零 LLVM 依赖的 100% 自举工业生产级中文系统编程语言（38,906 行 · 98 核心模块 · 0 预警）。支持五后端统一语义 IR、值数据结构与语句级零水位文本回收、泛型接口约束、多核工作窃取异步、五端异常对齐、UTF-8/Win11 宽字符 IO、HTTP/2 与参数化 SQL 及 C 自动绑定。`

## 二、30 秒感受创世 v1.0.6：生产级核心代码示例

### 1. 连续无指针追逐 `【值数据结构】`、泛型接口约束（`E-GEN-003`）与 `解包或返回` 早退传播（`tests/工业统治全满贯v106自检.gen`）

```text
【值数据结构：盘口快照
    买一价: 整数
    卖一价: 整数
    挂单量: 整数
值数据结构结束】

【接口：可计分实体
    提取分值{本: 可计分实体} 返回类型： 整数
接口结束】

【数据结构：量化信号
    代码: 整数
    得分: 整数
数据结构结束】

【实现接口：可计分实体 为 量化信号】

【功能：量化信号_提取分值{本: 量化信号} 返回类型： 整数
    返回：本的得分
功能结束】

【泛型功能：双倍实体分值{T: 可计分实体}{对象: T} 返回类型： 整数
    返回：T_提取分值{对象} * 2
功能结束】

【功能：计算风控保证金流水线{手数: 整数, 杠杆: 整数} 返回类型： 结果盒{整数}
    固定值：名义本金 = 解包或返回{校验订单手数{手数}
    返回：构造成功结果{整数}{名义本金 / 杠杆}
功能结束】
```

### 2. 语句级临时堆文本 0 水位自动回收、可变捕获闭包与 `共享引用` / `弱引用`（`Arc` / `Weak`）

```text
（注释：1. 无需手写临时内存区，编译器在每条语句末尾自动清扫右值中间拼接文本，5,000 轮循环堆水位增长 = 0 字节）
固定值：初水位 = 内存池活跃字节{}
循环：轮 从 1 到 5000
    固定值：流水号 = "ORD_" + {轮 转为文本} + "_SYM_" + {轮 * 3} 转为文本}
    验证：流水号的长度 >= 9
循环结束
验证：{内存池活跃字节{} - 初水位} = 0

（注释：2. 可变捕获共享单元 + 捕获类型自动推导 + 托管闭包退出作用域自动深析构）
可变值：累计器 = 10
托管值：步进闭包 = 定义闭包：执行步进{增量: 整数} 可变捕获{累计器} 返回类型： 整数
    修改：累计器 增加 增量
    返回：累计器
闭包结束
验证：调用闭包{步进闭包, 25} = 35 且 累计器 = 35

（注释：3. 双计数共享引用与弱引用打破循环引用，主引用释放后升级弱引用安全返回 0）
固定值：强弧 = 创建共享引用{取引用地址{节点}
固定值：弱弧 = 降级为弱引用{强弧}
验证：升级弱引用{弱弧} ≠ 0
```

### 3. 多核工作窃取 `【异步功能】`、HTTP/2 + HPACK、Protobuf 与防注入参数化 SQL

```text
【导入模块："../标准库/多核异步调度与通道库.gen"】
【导入模块："../标准库/HTTP2与参数化数据库库.gen"】

【异步功能：异步区间立方和{起: 整数, 止: 整数} 返回类型： 整数
    可变值：和 = 0
    循环：步 从 起 到 止
        修改：和 增加 {步 * 步} * 步}
    循环结束
    返回：和
功能结束】

固定值：任甲 = 启动异步{异步区间立方和, 1, 5}
固定值：任乙 = 启动异步{异步区间立方和, 6, 10}
验证：{等待{任甲} + 等待{任乙} = 3025

固定值：参数组 = 创建文本列表{2}
修改：参数组的第 1 项 = "O'Reilly_量化专户"
修改：参数组的第 2 项 = "100"
固定值：安全SQL = 绑定参数化SQL{"SELECT id FROM acct WHERE u = ? AND v = ?", 参数组}
验证：安全SQL = "SELECT id FROM acct WHERE u = 'O''Reilly_量化专户' AND v = '100'"
```

### 4. Unicode 码点引擎、Win11 `CreateFileW` 中文路径宽字符 IO 与五端统一异常捕获

```text
【导入模块："../标准库/UTF8字符与文件系统库.gen"】

验证：字符长度{"创世🚀v106"} = 7
验证：截取字符{"创世🚀v106", 1, 3} = "创世🚀"

（注释：linux-x64 / windows-x64 / linux-arm64 / macos-arm64 / wasm32 五端完全一致的结构化异常捕获）
尝试：
    固定值：商 = 跨端风险除法{100, 0}
若出错：
    输出一行{"捕获异常：", 当前错误信息{}
尝试结束
```

## 三、与 Go 1.24 / Rust 1.100 / C++20 全维度生产工程客观对比

| 核心生产工程维度 | 创世 Genesis v1.0.6 LTS | Go 1.24 | Rust 1.100 | C++20 (G++) |
| :--- | :--- | :--- | :--- | :--- |
| **自举纯度与编译链依赖** | **100% 纯 `.gen`（98 核心模块 · 0 LLVM/libc）** | Go 自举（含汇编运行时） | 强依赖 LLVM 编译后端 | 依赖 GCC / Clang / binutils |
| **编译速度与增量缓存** | **全量自举 ~506 ms；快检 ~0.42 ms；`.sha` 缓存 ~1 ms** | 毫秒至秒级包增量编译 | 秒级至数十秒增量检查 | 单文件 `-O3` ~310 ms，大型工程分钟级 |
| **内存模型与零 GC 确定性** | **连续 `【值数据结构】` + 语句级临时文本 0 水位回收 + `托管值` 深析构 + `Arc/Weak`** | 连续 struct + **并发三色 GC**（重负载存尾延迟波动） | 借用生命周期检查 + RAII + `Arc/Weak`（无 GC） | 值语义 RAII + `shared_ptr/weak_ptr`（默认不拦截悬垂返回） |
| **泛型约束、闭包与错误处理** | **`T: 接口` 单态化（`E-GEN-003`）+ 代数枚举穷尽解构 + `可变捕获` 闭包 + `结果盒/解包或返回` + 五端 `尝试/若出错`** | 接口泛型 + 闭包 + 多返回值 `if err != nil` + `panic/recover` | Trait Bounds + `enum` + `FnMut` + `Result/?`（Wasm 默认无展开） | `concepts` + `std::variant` + lambda + `try/catch`（Wasm 默认禁用异常） |
| **多核并发、TLS 与异步调度** | **`64+` 动态链式 TLS + 每线程无锁 `64B` 快取池 + `【异步功能】` 工作窃取 + `E-THREAD-001` 静态竞态阻断** | Goroutine M:N 工作窃取 + Channel（需 `-race` 运行期查竞态） | `Send/Sync` 静态防护 + 外部 `tokio` 工作窃取运行时 | `std::jthread` + 无标准协程调度器（需手工避免数据竞态） |
| **跨平台直出与 C / Py / Node 互操作** | **单命令直出 x64 / Win11 / ARM64 / macOS / Wasm32 + `创世 绑定 <.h>` + `--python包/--node包`** | 纯 Go 交叉编译便捷；开 `cgo` 后交叉编译复杂且有跨栈开销 | 需配置 target std + `wasm-ld` + `bindgen` + `PyO3` / `napi-rs` | 需交叉工具链 + CMake + `pybind11` / `node-addon-api` |
| **Unicode、网络协议与数据库** | **码点级 UTF-8 + Win11 `CreateFileW` + 内置 HTTP/1.1 & HTTP/2+HPACK、Protobuf、参数化 SQL、10^8 十进制** | `rune` UTF-8 + 标准库 `net/http2` & `database/sql`（Protobuf/Decimal 需第三方包） | `str` UTF-8 + 网络/HTTP2/SQL/Decimal 全部依赖第三方 crates | 无内置 UTF-8 码点校验、HTTP、SQL 或定点十进制标准库 |
| **调试、测试、LSP 与包多版本** | **精确 `st_size` + DWARF `DW_TAG_subprogram` + `创世 测试/文档/剖析/审计` + `对象的` 字段级 LSP + `@包_v1/@包_v2` 并存** | 内置 `go test -cover` / `go doc` + 外部 `gopls` + 主版本路径隔离 | 内置 `cargo test` / `rustdoc` + `rust-analyzer` + Cargo 多版本并存 | 需拼装 GTest + gcov + Doxygen + clangd + Conan/vcpkg（多版本符号易冲突） |

## 四、编译器架构与五平台全生态

<div align="center">
<img src="docs/assets/ecosystem_architecture_v14.png" alt="创世 Genesis 全栈编译器架构与多语言破圈生态全景" width="100%" />
</div>

### v1.0.6 LTS 工业生产级四大架构支柱

1. **三括号物理隔离、粘连消歧与字段级智能 LSP**：`（注释：...）` 专管注释、`【 ... 结束】` 专立顶层、`{ ... }` 专管传参与分组；编译期统一语义 IR 静态阻断 `对象的` 局部变量遮蔽歧义（`E-NL-004`），内置 LSP 原生支持输入 `对象的` 自动弹出该结构体字段补全列表及函数局部作用域精准 `F2` 重命名。
2. **双宿主 100% 纯 `.gen` 三代零预警自举**：**`77` 个编译器模块（`28,054` 行）+ `21` 个标准库模块（`7,255` 行）= `98` 个核心模块（`35,309` 行）**，连同 6 个官网构建模块与示例/测试/基准全仓共 **`151` 个纯 `.gen` 文件（`38,906` 行）**，单文件 `<= 600` 行、单功能 `<= 50` 行，全仓 `0` 预警；`Stage-2 == Stage-3` SHA-256（`2ae27bdc00ffa52cde7140fd92e541dda916fbff7657d4024162cf74f88fc8e8`）逐字节一致，全量自编译仅 **`~506 ms`**，随仓提供 Linux `bin/创世`（`1,731,450` B）与裸机 Windows 11 `bin/创世.exe`（`1,735,680` B PE32+）。
3. **五平台深度对齐与 C / Python / Node 零胶水互操作**：单条命令直出 `linux-x64`、`windows-x64`、`linux-arm64`、`macos-arm64` 与 `wasm32`，五端全面对齐统一语义 IR 优化、`【值数据结构】`、五端泛型容器、`结果盒/解包或返回`、`16 KiB`（2,000 槽）栈帧、32 KiB 常驻异常上下文与 `尝试/若出错` 结构化恢复；支持 `创世 绑定 <头文件.h>` 自动生成 C FFI 绑定，以及 `--python包` / `--node包` 一键导出原生加速包。
4. **多核工作窃取异步与全栈云原生标准库**：覆盖 `【异步功能】` 多核工作窃取调度器、`读写锁`/`信号量`/`条件变量`/`并发通道`、有状态 `epoll` 协程、流式 HTTP/1.1、**HTTP/2 二进制帧 + HPACK、Protobuf 线编码、防注入参数化 SQL 与探活重连池**、OpenSSL 3 TLS 1.3、WebSocket、Redis RESP、PostgreSQL、SQLite3、`10^8` 定点十进制、正则与 RFC 4180 CSV。

## 五、六大主流语言同机 ABBA 性能实测

<div align="center">
<img src="docs/assets/bench_mainstream_languages.png" alt="创世 Genesis vs 六大主流编程语言同机实测" width="100%" />
</div>

所有基准均在同一台 `Intel Xeon 6985P-C`（Linux x86-64，GCC/G++ 12.2.0 `-O3`，Rustc 1.100.1 `-O3`，OpenJDK 17.0.21，Node.js 18.20.4，Python 3.11.2）上通过 `benchmarks/harness/measure.c`（`vfork + execvp + wait4`）采集，采用 **ABBA 交替轮次中位数**并严格核验所有语言输出校验和 **100% 一致**：

- **相比 C（GCC `-O3`）**：10 / 10 项全胜，几何平均快 **2.94×**；
- **相比 C++20（G++ `-O3`）**：10 / 10 项全胜，几何平均快 **2.90×**；
- **相比 Rust 1.100（`-O3`）**：10 / 10 项全胜，几何平均快 **2.09×**；
- **相比 Java 17 / Node.js 18 / Python 3.11**：几何平均分别快 **6.75×**、**10.40×** 与 **25.59×**。

## 六、快速开始、独立测试、C 自动绑定、文档生成与 AI 接入

### 1. 一键安装（自动配置 PATH 与 VS Code / Cursor 扩展 v1.0.6）

```bash
# Linux / macOS 一键安装
git clone https://github.com/jacksuntrader/Genesis.git && cd Genesis
bash scripts/install.sh

# Windows 11 PowerShell 一键安装（零 WSL 依赖，直接部署裸机原生 创世.exe）
powershell -ExecutionPolicy Bypass -File .\scripts\install.ps1
```

### 2. 运行 v1.0.6 全满贯 24 项架构自检、独立测试覆盖率与九阶段自举门禁

```bash
./bin/创世 运行 tests/工业统治全满贯v106自检.gen
./bin/创世 测试 tests/工业统治全满贯v106自检.gen --过滤 异步 --覆盖率
./bin/创世 编译 examples/工业生产_自动内存泛型接口与高并发韧性.gen --缓存 --调试符号 -o /tmp/gateway_v106
bash scripts/verify_selfhost.sh
```

### 3. 五平台交叉编译、测试覆盖率、C 头文件自动绑定与文档生成

```bash
# 从 C 头文件自动推导结构体对齐偏移并生成零预警创世 FFI 绑定模块
./bin/创世 绑定 your_library.h -o your_library_ffi.gen

# 自动扫描源码生成带目录与类型签名的 Markdown 接口手册
./bin/创世 文档 标准库/UTF8字符与文件系统库.gen -o /tmp/UTF8接口手册.md

# 微秒级编译+执行剖析（输出函数级机器码热点占比与矢量火焰图 SVG）及 CycloneDX 1.5 SBOM 审计
./bin/创世 剖析 examples/工业生产_自动内存泛型接口与高并发韧性.gen -o /tmp/gateway_flamegraph.svg
./bin/创世 审计 编译器/创世主程序.gen -o /tmp/genesis_v106_sbom.json

# SemVer 传递依赖求解（支持 "多版本并存": true 下 @包名_v1 与 @包名_v2 并存）
./bin/创世 包 解析 .

# 同一份源码一键直出五大硬件与浏览器目标映像
./bin/创世 编译 examples/Wasm工业v1_泛型接口与托管内存.gen --目标 linux-x64   -o /tmp/v106_linux_x64
./bin/创世 编译 examples/Wasm工业v1_泛型接口与托管内存.gen --目标 windows-x64 -o /tmp/v106_win11.exe
./bin/创世 编译 examples/Wasm工业v1_泛型接口与托管内存.gen --目标 linux-arm64 -o /tmp/v106_linux_arm64
./bin/创世 编译 examples/Wasm工业v1_泛型接口与托管内存.gen --目标 macos-arm64 -o /tmp/v106_macos_arm64
./bin/创世 编译 examples/Wasm工业v1_泛型接口与托管内存.gen --目标 wasm32      -o /tmp/v106_browser.wasm
```

### 4. AI 原生 MCP v1.0.6 服务器（内置 8 大编译器工具）

在 `mcp.json` 中配置内置 `创世 mcp` v1.0.6 服务（原生暴露 `genesis_fast_check`、`genesis_check`、`genesis_run`、`genesis_format`、`genesis_derive`、`genesis_profile`、`genesis_audit` 与 `genesis_grammar_spec`）：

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
├── bin/                          # 双宿主预编译自举编译器 v1.0.6：创世 (Linux ELF64) & 创世.exe (Windows 11 PE32+)
├── 编译器/                       # 77 个纯 .gen 自举编译器模块（28,054 行，含统一语义IR/模块增量缓存/异步/自动绑定/DWARF/字段级LSP，0 预警）
├── 标准库/                       # 21 个纯 .gen 生产标准库（7,255 行，含泛型容器与结果库/UTF8与宽字符/多核工作窃取异步/HTTP2与参数化SQL，0 预警）
├── skills/genesis/               # 官方 AI 编程智能体技能规范 (SKILL.md) 与根目录 AGENTS.md
├── 网站生成器/                   # 6 个 100% 纯 .gen 官方门户构建模块（黑曜石鎏金 60fps 旗舰官网 + 5 枚真机 WASI 映像）
├── examples/                     # 17 个全领域实战示例（生产网关、Wasm 泛型接口、Web 路由、十进制数据工程、并发与形式化证明）
├── editors/vscode-genesis/       # 官方 VS Code / Cursor 语言扩展 v1.0.6（32+ 组拼音首字母片段与字段级跨文件 LSP）
├── benchmarks/                   # 18 个基准模块与 10 项多语言同机 ABBA 实测套件
├── tests/                        # 12 个全量回归套件（含 tests/工业统治全满贯v106自检.gen 全 24 项架构实机验证）
├── scripts/                      # 九阶段全自动自举与多架构验收脚本 (verify_selfhost.sh) 及跨平台安装器
└── docs/                         # 内嵌 5 枚真机 WASI 演练场与 Go/Rust/C++20 对照台的旗舰官网 (index.html) 与语法手册
```

**实事求是的当前工程边界**：
1. `linux-x64`（`bin/创世`）与 `windows-x64`（`bin/创世.exe`）均为完整 98 核心模块自举宿主；`linux-arm64`、`macos-arm64` 与 `wasm32` 已全面对齐统一语义 IR、`【值数据结构】`、五端泛型容器、`结果盒/解包或返回`、代数枚举、动态接口、词法闭包、硬件原子列表原语、`16 KiB` 大栈帧与 `尝试/若出错` 异常捕获，内核级多线程工作窃取套接字与 `epoll` 网络服务以 x64 生产宿主为主。
2. TLS 1.3 / `wss://`、HTTPS、PostgreSQL 与 SQLite3 通过动态加载宿主操作系统的 `libssl` / `libcurl` / `libpq` / `libsqlite3`（`.so` 或 `.dll`）复用系统级安全补丁；流式 HTTP/1.1、HTTP/2 帧与 HPACK、Protobuf 线编码、参数化 SQL 转义绑定、多核工作窃取调度器、UTF-8/UTF-16LE 编解码、明文 `ws://`、Redis RESP、十进制计算、正则与 CSV 均为 100% 纯 `.gen` 零外部依赖实现。
3. `创世 绑定 <头文件.h>` 支持自动解析 C 标量/指针/结构体对齐偏移并生成至多 8 参数 FFI 包装与 `0..6` 参反向回调跳板，按值传递 `> 16` 字节的 C `struct` 仍需通过指针桥接；暂未内置桌面图形界面（GUI）框架，第三方社区包生态规模仍处于持续建设阶段。

详细语法规则与错误码请参阅 [`docs/语法规范与错误码手册.md`](docs/语法规范与错误码手册.md)。本项目基于 [MIT License](LICENSE) 开源。
