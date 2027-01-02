<div align="center">

<img src="docs/assets/genesis_hero_banner.jpg" alt="创世 (Genesis) 官方黑曜石鎏金主视觉海报" width="100%" />

# 创世（Genesis）v1.1.0 LTS 工业无敌统治正式版

**母语级自然表达，硅基级原生算力 — 100% 纯自举工业生产无敌统治级系统编程语言**  
**五端 SSA 全局值编号（GVN/DSE）与编译期非逃逸数据结构 CPU 栈帧原地分配（0 次堆调用） · 免 `<'a>` 生命周期隐式只读借用推导（`E-BORROW-001/002`）与一等语法 `【内存域】` O(1) Bump Arena · 全透明 `等待异步{}` 无栈状态机降维 + `抢占检查点` + 零 libc 原生 Linux `io_uring`（425/426）无共享调度 · 零 libc 原生 `ptrace`（`INT3 0xCC`）机器码硬件断点调试器 + `>16B` C 大结构体按值/`sret` ABI · 契约/循环区间数学证明消除越界检查（`E-PROOF-001`）+ `创世 混沌测试` 分布式确定性仿真 · 零重启连续剖析环形缓冲 + `创世 迁徙`（Python/Go/C 热点提炼）+ 四重门禁发布通行证**

[![Release](https://img.shields.io/badge/正式版-v1.1.0%20LTS%20工业无敌统治版-d97706?style=flat-square)](#一为什么创世-v110-lts-成就生产环境无敌统治力)
[![Self-Hosted](https://img.shields.io/badge/自举纯度-100%25%20.gen%20(47429%20LoC%20%C2%B7%20120核心模块%20%C2%B7%200预警)-0f172a?style=flat-square)](#四编译器架构与五平台全生态)
[![Five-Targets](https://img.shields.io/badge/五平台深度平权-Linux%20%7C%20Win11%20%7C%20ARM64%20%7C%20Apple%20Silicon%20%7C%20Wasm32-0284c7?style=flat-square)](#3-原生-ptrace-硬件断点调试16b-大结构按值-c-abi-与五端交叉编译)
[![Benchmark](https://img.shields.io/badge/同机实测-10%2F10%20全胜%20C%20(2.94x)%20%2F%20C%2B%2B20%20%2F%20Rust%20(2.09x)-059669?style=flat-square)](#五六大主流语言同机-abba-性能实测)
[![Portal](https://img.shields.io/badge/在线Wasm官网-jacksuntrader.github.io%2FGenesis-f59e0b?style=flat-square)](https://jacksuntrader.github.io/Genesis/)
[![License](https://img.shields.io/badge/开源协议-MIT-475569?style=flat-square)](LICENSE)

</div>

## 一、为什么创世 v1.1.0 LTS 成就生产环境无敌统治力？

在极端低延迟交易核心、云原生高并发网关、分布式共识存储与跨语言算力引擎等严肃生产战场中，现有主流语言始终存在难以兼顾的架构取舍：

- **Go 1.24** 上手轻快、协程语法透明，但闭包/接口逃逸对象落入后台并发三色标记 GC 堆，极端负载下难以根除尾延迟毛刺；标准库未内置零拷贝内核共享环 `io_uring`、语言级只读借用视图或确定性 Bump Arena；
- **Rust 1.100** 具备零 GC 内存安全与无栈 `async`，但跨结构/高阶函数的生命周期泛型（`<'a>`）心智负担高，普通数组下标默认保留运行期 `bounds check panic` 分支，紧致计算循环若漏写 `yield_now().await` 会饿死同核任务，且 `io_uring` 无共享执行器、确定性混沌仿真（DST）与 Nightly ASan/Fuzz 分散在数十个外部工具链中；
- **C / C++20** 拥有裸机控制力与原生按值 ABI，但缺少默认悬垂/借用逃逸阻断、编译期越界反例证明（UB 静默损坏内存）、零样板无栈协程状态机与一体化公私钥供应链通行证；
- **Python / TypeScript** 业务迭代快，但受限于解释器 / V8 GC 与单核 GIL，将遗留热点函数改写为 C/Rust 原生扩展往往需要手写大量胶水代码。

**创世（Genesis）v1.1.0 LTS** 在 `v1.0.8`（`GOBJ108` 二进制机器码增量链接、真机断点 DAP、线性扫描寄存器复用、全自动 ASan、端到端 HTTP/2 与 Ed25519 验签）底座之上，以 **零外部编译链（0 LLVM / 0 GCC / 0 libc）** 和 **全仓 176 个纯 `.gen` 模块（92 个编译器模块 `34,196` 行 + 28 个标准库模块 `9,199` 行 = 120 个核心模块 `43,395` 行，连同 6 个官网模块与验证套件全仓共 `47,429` 行，全仓 `0` 架构预警）** 一次性决胜**六大生产统治级战场**：

1. **决胜战场一：五端 SSA 支配块全局值编号（GVN/DSE）与编译期逃逸分析栈上原地分配（`编译器/SSA控制流与逃逸栈分配.gen`）**：在五后端统一语义 IR 层建立 SSA 版本化支配块全局值编号（GVN）与死存储剪枝（DSE）；编译期逃逸分析自动证明未作为返回值、未写入全局/外部容器且未传入未知逃逸函数的 `新建 数据结构`（1..8 字段），直接在当前函数 CPU 栈帧（`[rbp + disp32]`）原地布局——`objdump -d` 反汇编实测 **`0` 次 `__rt_new_list` 堆分配、`0` 次析构开销**，连带让 `v1.1.0` 自举编译出的编译器自身体积在新增 9 大模块的情况下反而比未优化前缩减 `24.8 KB`。
2. **决胜战场二：免 `<'a>` 生命周期隐式只读借用推导（`E-BORROW-001/002`）与一等语法 `【内存域】` Bump Arena（`编译器/隐式借用与内存域编译.gen`）**：跨函数不动点参数逃逸分析自动推导出只读形参，允许 `托管值` 零拷贝直接传入只读函数而无需标注任何生命周期符号，一旦传入逃逸形参立即在编译期触发 `E-BORROW-001` 拦截；新增二级指令 `只读借用：视图 = 原对象` 提供零拷贝零析构只读观察别名（任何原地修改触发 `E-BORROW-002` 阻断）；新增配对语法块 `内存域：域名 容量 ... 内存域结束` 及 `域内分配`、`域已用字节`、`重置内存域`，五端统一实现单次指针加法分配、出块 O(1) 整块回收。
3. **决胜战场三：全透明 `等待异步{}` 无栈降维、循环协作抢占检查点与零 libc 原生 Linux `io_uring` 无共享调度（`编译器/透明异步与抢占调度.gen` + `标准库/原生io_uring与无共享调度库.gen`）**：在 `【异步功能】` 内直接书写 `固定值：结果 = 等待异步{子协程{实参...}}` 与 `抢占检查点{步预算}`，编译器自动将子协程状态帧提升进父协程结构体并合成非阻塞挂起恢复回跳环（彻底消除紧致 CPU 循环饿死同核 I/O 协程的隐患）；标准库新增 `系统调用六参` 直调 Linux 内核 `io_uring_setup(425)` / `io_uring_enter(426)` 并 `mmap` 共享 SQ/CQ/SQEs 内核环（实机验证 `IORING_OP_NOP` 与 `IORING_OP_READ` 零拷贝异步读盘），配合 Share-Nothing 每核无锁分片协程执行器榨干多核吞吐。
4. **决胜战场四：零 libc 原生 `ptrace`（`INT3 0xCC`）硅基机器码硬件断点调试器与 `>16B` C 大结构体按值/`sret` ABI（`编译器/原生ptrace调试与大结构ABI.gen`）**：新增 `创世 原生调试 <ELF或.gen> [函数名|0x地址] [--ai]`，无需安装 `gdb`/`lldb` 亦无需源码插桩，直接解析 ELF64 `.symtab`/`.strtab` 符号地址，通过 `fork(57)` + `ptrace(101)` 注入 `0xCC`（`INT3`）硬件断点、捕获 `SIGTRAP`、导出 `RIP/RSP/RBP/RAX/RDI/RSI/R12..R15` 全套硬件寄存器并执行 `PTRACE_SINGLESTEP` 单步复原；同时彻底攻克此前工程边界中的 **`>16B` C 大结构体按值传参与 `sret` 隐藏指针按值返回**（`调用C大结构按值函数`，兼容 System V AMD64 栈按值布局与 Win64 指针传递 ABI），`创世 绑定 <.h>` 自动为大结构体 C 函数生成 `按值调用C_<结构体>` 零胶水包装。
5. **决胜战场五：契约/循环形式化区间数学证明消除边界检查（`E-PROOF-001`）与 `创世 混沌测试` 分布式确定性仿真（`编译器/区间证明与消界优化.gen` + `标准库/确定性混沌仿真内核库.gen`）**：编译期静态追踪常量、精化类型、`要求：` 前置契约、`创建整数列表{N}` 容量与 `循环：变量 从 A 到 B` 归纳区间——凡静态证明必越界的访问直接给出具体反例阻断（`E-PROOF-001`），凡数学证明恒满足 `1 <= 下标 <= 容量` 的列表读写直接在机器码层**剥离全部 `cmp/jae` 越界检查分支**（`objdump -d` 实证零边界分支）；同时内置对标 FoundationDB 的 `创世 混沌测试 <文件.gen> [--种子 S] [--轮数 N] [--ai]`，在单进程内确定性注入虚拟时钟偏斜、网络分区、丢包乱序与磁盘半写崩溃，同一随机种子双轨运行 **100% 位级复现相同轨迹指纹**。
6. **决胜战场六：零重启连续剖析环形缓冲、`创世 迁徙` 跨语言热点自动提炼器与四重门禁包发布通行证（`编译器/连续剖析与热点迁徙.gen` + `标准库/连续剖析与可观测探针库.gen`）**：标准库提供进程内固定开销环形缓冲连续剖析器，零重启实时计算纳秒级 `P50 / P99 / P999` 尾延迟、无栈协程挂起水位与内存域峰值并在线直出 SVG 矢量火焰图；新增 `创世 迁徙 <源.py|.go|.c> [-o 输出.gen]` 自动解析 Python / Go / C 数值与循环热点函数，一键生成带 `要求/确保` 契约与 `【单元测试】` 的 0 预警创世加速核及 `--python包`/`--共享库` 构建指令；新增 `创世 包 通行证 <包目录> <私钥.key>`，强制串联 **`0` 架构预警 + 单测全绿 + `--内存消毒` ASan 零泄漏实跑 + Ed25519 非对称签名** 四重硬门禁，签发防伪 `创世发布通行证.json`。

> **GitHub 仓库简介（About Description v1.1.0 LTS 标准文案）**：  
> `创世 (Genesis) v1.1.0 LTS — 零 LLVM 依赖的 100% 自举工业无敌统治级中文系统编程语言（47,429 行 · 120 核心模块 · 0 预警）。决胜 SSA 零堆栈帧分配、免生命周期隐式借用与内存域 Arena、透明等待异步与真 Linux io_uring、零 libc 原生 ptrace 硬件断点与 >16B 按值 C-ABI、区间证明消界(E-PROOF-001)与确定性混沌测试、连续剖析与跨语言热点迁徙。`

## 二、30 秒感受创世 v1.1.0 LTS：六大统治级战场核心代码示例

### 1. 非逃逸结构零堆栈帧原地分配、区间证明零越界分支、免 `<'a>` 隐式借用与 `【内存域】` Arena

```text
【数据结构：盘口撮合快照
    买一价: 整数
    卖一价: 整数
    挂单量: 整数
数据结构结束】

（注释：1. 跨函数不动点自动推导「表」为只读借用形参，托管值可零拷贝直接传入，无需任何 <'a> 生命周期标注）
【功能：区间证明零分支求和{表: 整数列表} 返回类型： 整数
    要求：表的长度 >= 16
    （注释：编译期证明「快照」不逃逸 -> 直接分配在 CPU 栈帧 [rbp-disp]，0 次堆分配、0 次析构！）
    固定值：快照 = 新建 盘口撮合快照{100, 105, 4}
    可变值：累计 = {快照的卖一价 - 快照的买一价} * 快照的挂单量
    （注释：编译期数学证明 1..16 <= 表的长度 -> 机器码直接剥离全部 cmp/jae 越界检查指令！）
    循环：序 从 1 到 16
        修改：累计 增加 表的第 序 项
    循环结束
    返回：累计
功能结束】

【主程序
    托管值：主账本 = 创建整数列表{16}
    修改：主账本的第 1 项 = 80
    只读借用：账本只读视图 = 主账本
    固定值：核验值 = 区间证明零分支求和{账本只读视图}

    （注释：2. 一等语法级 O(1) Bump Arena：域内单指令指针推进分配，出作用域 O(1) 整块回收）
    内存域：高频请求池 65536
        固定值：报文帧 = 域内分配{高频请求池, 512}
        写入字节{报文帧, 0, 71}
        重置内存域{高频请求池}
    内存域结束
主程序结束】
```

### 2. 全透明 `等待异步{}` + 循环 `抢占检查点` + 原生 Linux `io_uring` 共享内核环异步 I/O

```text
【导入模块："../标准库/原生io_uring与无共享调度库.gen"】

【异步功能：子阶段采样协程{基数: 整数} 返回类型： 整数
    协程让出{}
    返回：{基数 * 3} + 7
异步功能结束】

（注释：直接用同步直觉书写「等待异步」与密集循环「抢占检查点」，编译器自动提升子帧并合成无栈挂起状态机）
【异步功能：全透明流水线父协程{输入: 整数} 返回类型： 整数
    固定值：首段 = 等待异步{子阶段采样协程{输入}}
    可变值：总计 = 首段
    循环：步 从 1 到 20
        修改：总计 增加 步
        抢占检查点{4}
    循环结束
    返回：总计
异步功能结束】

（注释：零 libc 直调 Linux io_uring (syscall 425/426 + mmap 共享 SQ/CQ 内核环) 执行零拷贝异步读取）
固定值：环 = 创建原生io_uring环{16}
如果：环的可用
    固定值：读缓 = 创建字节缓冲区{64}
    提交io_uring异步读文件{环, 文件句柄, 读缓, 0, 24, 9001}
    验证：提交并等待io_uring完成{环, 1} >= 1
    关闭原生io_uring环{环}
如果结束
```

### 3. 原生 `ptrace` 硬件断点调试、`>16B` 大结构按值 C-ABI、确定性混沌测试、热点迁徙与四重通行证

```bash
# 1. 零外部 gdb/lldb 依赖：解析 ELF64 符号并通过 Linux ptrace 注入 0xCC (INT3) 硬件断点与单步寄存器透视
./bin/创世 原生调试 ./生产网关 区间证明零分支求和 --ai

# 2. 自动解析含 >16B (如 32 字节) 按值传参及 sret 按值返回结构体的 C 头文件，生成零胶水 FFI 模块
./bin/创世 绑定 simd_vec4.h -o simd_vec4_ffi.gen

# 3. 分布式确定性混沌测试：单进程注入虚拟时钟偏斜、网络分区、丢包乱序与磁盘半写（同种子 100% 位级复现）
./bin/创世 混沌测试 分布式共识节点.gen --种子 20270110 --轮数 128 --ai

# 4. 跨语言热点自动迁徙：将 Python / Go / C 热点计算函数一键转化为带契约与单测的 0 预警 .gen 加速核
./bin/创世 迁徙 legacy_factor.py -o 因子加速核.gen

# 5. 四重硬门禁（0 预警 + 单测全绿 + --内存消毒 ASan 零泄漏实跑 + Ed25519 签名）签发生产发布通行证
./bin/创世 包 通行证 ./核心风控算子包 ./publisher_ed25519.key
```

## 三、与 Go 1.24 / Rust 1.100 / C++20 全维度生产统治力客观对比

| 核心生产工程维度 | 创世 Genesis v1.1.0 LTS | Go 1.24 | Rust 1.100 | C++20 (G++) |
| :--- | :--- | :--- | :--- | :--- |
| **自举纯度与编译链** | **100% 纯 `.gen`（120 核心模块 · 0 LLVM/libc · `GOBJ108` 机器码秒链 ~11ms）** | Go 自举（含汇编运行时，包级归档缓存） | 强依赖 LLVM 多趟后端（全量与增量链接耗时秒至分钟级） | 依赖 GCC/Clang/ld（大型工程构建耗时分钟级） |
| **SSA 优化、栈分配与区间消界** | **五端 SSA GVN/DSE + 非逃逸结构 CPU 栈帧原地分配（0 堆调用）+ 区间数学证明消界（`E-PROOF-001` 拦越界 / 安全访问 0 `cmp/jae` 分支）** | 逃逸分析 + BCE 消界，但隐式逃逸即落入三色并发 GC 堆 | 默认栈分配，但 `vec[i]` 默认保留运行期 bounds panic 分支（除非迭代器或 `unsafe`） | `operator[]` 零分支但越界即静默内存损坏（UB），无编译期反例证明 |
| **内存模型、借用与 Arena** | **免 `<'a>` 隐式只读借用推导（`E-BORROW-001/002`）+ 语法级 `【内存域】` O(1) Bump Arena + `托管值` 深析构 + 全自动 `--内存消毒` ASan** | 并发 GC（重负载存尾延迟抖动；无不可变切片借用；官方搁置 `arena` 提案） | 严谨借用检查但跨结构需繁琐 `<'a>` 标注；Arena 需引入 `bumpalo`；ASan 需 Nightly | RAII + `pmr`（不拦悬垂指针返回或借用篡改；ASan 依赖编译器外部运行时库） |
| **无栈协程、防饿死与 `io_uring`** | **全透明 `等待异步{}` 无栈降维 + `抢占检查点` 循环防饿死 + 零 libc 原生 Linux `io_uring`（425/426）每核无共享调度 + `E-THREAD-001`** | 有栈 Goroutine + 信号异步抢占（底层 `epoll` 为主，无标准库零拷贝 `io_uring`） | 无栈 `async/await`，但紧致循环无抢占易饿死同核任务；`io_uring` 需 `monoio`/`glommio` | `co_await` 需手写大量 `promise_type` 样板，无标准库反应堆且需外链 `liburing` |
| **五端平权、`>16B` C-ABI 与迁徙** | **直出 x64/Win11/ARM64/macOS/Wasm32 + 原生 `>16B` 按值/`sret` C-ABI + `创世 绑定 <.h>` + `创世 迁徙`（Py/Go/C 热点提炼）+ `--python包/--node包`** | 纯 Go 交叉编译便捷；按值调 C 大结构必须开启 `cgo`（损失交叉编译便利与跨栈性能） | 需 target std + `wasm-ld` + `bindgen`（依赖 libclang）+ `PyO3`/`napi-rs`，无跨语言迁徙器 | 原生兼容 C ABI，跨平台需配交叉编译链 + CMake + `pybind11` |
| **硅基调试、混沌仿真与供应链** | **零 libc 原生 `ptrace`（`INT3`）硬件调试 + 真机 DAP + `创世 混沌测试`（100% 种子复现）+ 零重启连续剖析环 + 四重门禁 Ed25519 通行证** | 外部 `dlv` 调试器 + 基础 `testing/synctest` + `pprof` + `go.sum` 哈希校验 | 外部 `gdb`/`lldb` + 第三方 `madsim`/`turmoil` + Nightly `cargo fuzz` | 外部 `gdb`/`lldb`/VS 调试器，无官方确定性混沌内核或统一包通行证 |

## 四、编译器架构与五平台全生态

<div align="center">
<img src="docs/assets/ecosystem_architecture_v110.png" alt="创世 Genesis v1.1.0 LTS 工业无敌统治版编译器架构与五端全生态全景" width="100%" />
</div>

### v1.1.0 LTS 工业无敌统治版四大架构支柱

1. **三括号物理隔离、五端 SSA 值编号/零堆栈帧/区间消界与双模调试（原生 `ptrace` + 真机 DAP）**：`（注释：...）` 专管注释、`【 ... 结束】` 专立顶层、`{ ... }` 专管传参与分组；中端在五端统一语义 IR 上联动执行 SSA GVN/DSE、非逃逸数据结构 CPU 栈帧原地分配、契约与循环区间证明消界（`E-PROOF-001`）、多语句/小数内联、CSE/LICM 与 `r12..r15` 活跃区间复用；单枚编译器同时内置源码级 `创世 调试服务`（DAP）与免插桩机器码级 `创世 原生调试`（Linux `ptrace` `INT3 0xCC` 硬件断点 + 单步寄存器检视）。
2. **双宿主 100% 纯 `.gen` 三代零预警自举、`GOBJ108` 秒级增量链接与三大 OS 真机 CI**：**`92` 个编译器模块（`34,196` 行）+ `28` 个标准库模块（`9,199` 行）= `120` 个核心模块（`43,395` 行）**，连同 6 个官网构建模块与示例/测试/基准全仓共 **`176` 个纯 `.gen` 文件（`47,429` 行）**，单文件 `<= 600` 行、单功能 `<= 50` 行、嵌套 `<= 5` 层，全仓 `0` 预警；`Stage-2 == Stage-3` SHA-256（`fad97f08bbe489390bc8fe13151610497289165723a456b78c7ece10aaf7b307`）逐字节一致，随仓提供静态零 libc Linux `bin/创世`（`2,116,538` B）与裸机 Windows 11 `bin/创世.exe`（`2,120,704` B PE32+，`Stage-2 == Stage-3` SHA-256 `4504d1af2b94a5d19518ee0e3bfabb24b8101780d8705965f4c83d374b0ffbcc`），并在 GitHub Actions Ubuntu、Windows 与 Apple Silicon `macos-14` 三端真机持续验证。
3. **免生命周期隐式借用、`【内存域】` Arena、`>16B` 按值 C-ABI 与跨语言热点迁徙**：跨函数不动点逃逸分析消除 `<'a>` 标注负担并静态拦截借用逃逸/篡改（`E-BORROW-001/002`），配合 `【内存域】` O(1) Bump Arena 与 `托管值` 深析构实现零 GC 峰值吞吐；全面打通 `>16B` C 大结构体按值传参与 `sret` 返回、ARM64 `系统调用六参` / `blr x8` FFI / TCP Socket，并通过 `创世 迁徙` 将 Python/Go/C 遗留热点自动转化为原生加速核。
4. **全透明无栈异步 + 真 Linux `io_uring`、确定性混沌测试、零重启连续剖析与四重门禁通行证**：`等待异步{}` 与 `抢占检查点` 编译期降维至零线程阻塞无栈状态机，底层直连 Linux `io_uring` 共享内核环与每核无共享调度器，同步涵盖端到端 TCP HTTP/2、`libsqlite3`/`libpq` 二进制防注入 SQL、`创世 混沌测试` 分布式故障确定性重放、在线环形连续剖析火焰图与 `创世 包 通行证` 四重供应链签发。

## 五、六大主流语言同机 ABBA 性能实测

<div align="center">
<img src="docs/assets/bench_mainstream_v110.png" alt="创世 Genesis v1.1.0 LTS vs 六大主流编程语言同机实测" width="100%" />
</div>

所有基准均在同一台 `Intel Xeon 6985P-C`（Linux x86-64，GCC/G++ 12.2.0 `-O3`，Rustc 1.100.1 `-O3`，OpenJDK 17.0.21，Node.js 18.20.4，Python 3.11.2）上通过 `benchmarks/harness/measure.c`（`vfork + execvp + wait4`）采集，采用 **ABBA 交替轮次中位数**并严格核验所有语言输出校验和 **100% 一致**：

- **相比 C（GCC `-O3`）**：10 / 10 项全胜，几何平均快 **2.94×**；
- **相比 C++20（G++ `-O3`）**：10 / 10 项全胜，几何平均快 **2.90×**；
- **相比 Rust 1.100（`-O3`）**：10 / 10 项全胜，几何平均快 **2.09×**；
- **相比 Java 17 / Node.js 18 / Python 3.11**：几何平均分别快 **6.75×**、**10.40×** 与 **25.59×**。

## 六、快速开始、六大统治战场实测、混沌测试、原生 `ptrace` 与四重通行证

### 1. 一键安装（自动配置 PATH 与 VS Code / Cursor 扩展 v1.1.0）

```bash
# Linux / macOS 一键安装
git clone https://github.com/jacksuntrader/Genesis.git && cd Genesis
bash scripts/install.sh

# Windows 11 PowerShell 一键安装（零 WSL 依赖，直接部署裸机原生 创世.exe）
powershell -ExecutionPolicy Bypass -File .\scripts\install.ps1
```

### 2. 运行 v1.1.0 六大统治级战场全满贯自检、ASan 零泄漏验证、混沌测试与十一阶段自举门禁

```bash
./bin/创世 体检 tests/工业无敌统治v110全满贯自检.gen
./bin/创世 运行 tests/工业无敌统治v110全满贯自检.gen
./bin/创世 编译 tests/工业无敌统治v110全满贯自检.gen --内存消毒 -o /tmp/v110_asan && /tmp/v110_asan
./bin/创世 混沌测试 tests/工业无敌统治v110全满贯自检.gen --种子 20270110 --轮数 64 --ai
bash scripts/verify_selfhost.sh
```

### 3. 原生 `ptrace` 硬件断点调试、`>16B` 大结构按值 C-ABI 与五端交叉编译

```bash
# 编译生产二进制并在指定中文函数入口注入 Linux ptrace INT3 (0xCC) 硬件断点与单步寄存器透视
./bin/创世 编译 tests/工业无敌统治v110全满贯自检.gen --免测 -o /tmp/v110_target
./bin/创世 原生调试 /tmp/v110_target 栈帧零堆热点计算核 --ai

# 从 Python / Go / C 遗留源码自动提炼零预警创世加速核，或从含 >16B C struct 的头文件生成按值 FFI
./bin/创世 迁徙 legacy_hotspot.py -o hotspot_accel.gen
./bin/创世 绑定 your_big_struct.h -o your_big_struct_ffi.gen

# 串联四重门禁（0 预警 + 单测 + ASan 零泄漏 + Ed25519 非对称签名）签发包发布通行证
./bin/创世 包 密钥生成 ./publisher_ed25519
./bin/创世 包 通行证 ./你的核心包目录 ./publisher_ed25519.key

# 同一份源码一键直出五大硬件与浏览器目标映像
./bin/创世 编译 examples/Wasm工业v1_泛型接口与托管内存.gen --目标 linux-x64   -o /tmp/v110_linux_x64
./bin/创世 编译 examples/Wasm工业v1_泛型接口与托管内存.gen --目标 windows-x64 -o /tmp/v110_win11.exe
./bin/创世 编译 examples/Wasm工业v1_泛型接口与托管内存.gen --目标 linux-arm64 -o /tmp/v110_linux_arm64
./bin/创世 编译 examples/Wasm工业v1_泛型接口与托管内存.gen --目标 macos-arm64 -o /tmp/v110_macos_arm64
./bin/创世 编译 examples/Wasm工业v1_泛型接口与托管内存.gen --目标 wasm32      -o /tmp/v110_browser.wasm
```

### 4. AI 原生 MCP v1.1.0 服务器（内置 8 大编译器工具）

在 `mcp.json` 中配置内置 `创世 mcp` v1.1.0 服务（原生暴露 `genesis_fast_check`、`genesis_check`、`genesis_run`、`genesis_format`、`genesis_derive`、`genesis_profile`、`genesis_audit` 与 `genesis_grammar_spec`）：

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
├── bin/                          # 双宿主预编译自举编译器 v1.1.0：创世 (Linux 静态 ELF64) & 创世.exe (Windows 11 PE32+)
├── 编译器/                       # 92 个纯 .gen 自举编译器模块（34,196 行，含 SSA零堆栈帧/隐式借用&内存域/透明异步/原生ptrace&>16B ABI/区间证明消界/热点迁徙&四重通行证，0 预警）
├── 标准库/                       # 28 个纯 .gen 生产标准库（9,199 行，含真 Linux io_uring 无共享调度、分布式确定性混沌仿真内核、零重启连续剖析环形探针、端到端 HTTP/2、Ed25519，0 预警）
├── skills/genesis/               # 官方 AI 编程智能体技能规范 (SKILL.md) 与根目录 AGENTS.md
├── 网站生成器/                   # 6 个 100% 纯 .gen 官方门户构建模块（黑曜石鎏金 60fps 旗舰官网 + 5 枚真机 WASI 映像）
├── examples/                     # 17 个全领域实战示例（生产网关、Wasm 泛型接口、Web 路由、十进制数据工程、并发与形式化证明）
├── editors/vscode-genesis/       # 官方 VS Code / Cursor 语言扩展 v1.1.0（支持真机断点 F5 DAP 调试、边覆盖模糊测试、拼音补全与跨文件字段级 LSP）
├── benchmarks/                   # 18 个基准模块与 10 项多语言同机 ABBA 实测套件
├── tests/                        # 15 个全量回归套件（含 tests/工业无敌统治v110全满贯自检.gen 六大决胜战场实机验证）
├── scripts/                      # 全自动三代自举、SSA零堆/消界反汇编核验、真io_uring、ptrace断点、>16B C-ABI、混沌测试、迁徙与四重通行证十一阶段验收脚本 (verify_selfhost.sh)
└── docs/                         # 内嵌 5 枚真机 WASI 演练场与 Go 1.24/Rust 1.100/C++20 对照台的旗舰官网 (index.html) 与语法手册
```

**实事求是的当前工程边界**：
1. `linux-x64`（`bin/创世`）与裸机 `windows-x64`（`bin/创世.exe`）均为完整 120 核心模块三代位级一致自举宿主，连同 `macos-14` Apple Silicon 均已纳入 GitHub Actions 真机 CI；五端（`linux-x64`/`windows-x64`/`linux-arm64`/`macos-arm64`/`wasm32`）均共享 SSA 全局值编号、非逃逸栈上分配、隐式只读借用、`【内存域】` Bump Arena、全透明 `等待异步{}` 无栈状态机与区间证明消界；其中 `创世 原生调试`（`ptrace` 硬件断点）与内核共享环 `io_uring` 面向 Linux 原生内核（Windows/macOS 自动优雅回退至 `IOCP` / `kqueue` 事件多路复用与源码级 `创世 调试服务` DAP）。
2. `> 16` 字节的 C 大结构体按值传参与 `sret` 按值返回已在 `v1.1.0 LTS` 原生攻克（`调用C大结构按值函数` 及 `创世 绑定 <.h>` 自动包装，最高支持 64 字节按值返回与多槽栈传参）；`创世 迁徙` 面向 Python / Go / C 中的数值、算术与循环计算热点函数自动生成契约化 `.gen` 加速核（含复杂动态类继承或第三方框架反射的业务层仍建议保留在宿主语言并通过 `--python包`/`--node包` 调用加速核）。
3. TLS 1.3 ALPN、HTTPS、Ed25519 非对称密码学、PostgreSQL `PQexecParams` 与 SQLite3 `sqlite3_prepare_v2` 动态复用宿主操作系统的 `libssl` / `libcrypto` / `libcurl` / `libpq` / `libsqlite3`（`.so` 或 `.dll`）以共享系统级安全补丁；暂未内置桌面图形界面（GUI）框架，社区第三方包生态仍在持续增长中。

详细语法规则与错误码请参阅 [`docs/语法规范与错误码手册.md`](docs/语法规范与错误码手册.md)。本项目基于 [MIT License](LICENSE) 开源。
