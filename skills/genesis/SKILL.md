---
name: genesis
description: Write, verify, format, derive, profile, audit, fuzz, chaos-test, migrate, debug (via DAP or zero-libc native ptrace INT3), and cross-compile production programs in 创世 (Genesis) v1.1.0 LTS — the zero-LLVM 100% self-hosted Chinese native systems programming language with SSA GVN/DSE & non-escaping CPU stack allocation, lifetime-free implicit read-only borrows & Bump Arenas, transparent stackless await + preemption + Linux io_uring, >16B by-value C struct ABI, proof-driven bounds-check elimination, deterministic chaos simulation, cross-language hotspot migration, and 4-gate Ed25519 release passports.
---
# 创世 (Genesis) v1.1.0 LTS Production Coding Agent Skill

## 1. Grammar & Type System Rules
1. **Tri-Bracket Physical Isolation** (half-width `[...]` and `(注释:...)` accepted with `--宽松` or `./bin/创世 格式化 <file.gen>`):
   - `（注释：...）`: Comments ONLY. Never use `()` for function calls or math grouping.
   - `【 ... 】`: Top-level declarations ONLY:
     - `【导入模块："路径.gen"】` or `【导入模块："路径.gen" 作为 别名】` (call via `别名::功能名{...}`)
     - `【全局常量：名称 = 字面量】` / `【全局变量：名称: 类型 = 初值】` (unlocked writes inside `启动线程` workers trigger `E-THREAD-001`)
     - `【精化类型：合法端口 = 整数 范围 80 到 65535】` (`E-REFINE-001`)
     - `【枚举：状态名 ... 枚举结束】` / `【代数枚举：结果名 变体A{字段: 类型} 变体B 代数枚举结束】`
     - `【值数据结构：名 ... 值数据结构结束】` / `【数据结构：结构名 ... 数据结构结束】` (non-escaping `新建 数据结构` with `1..8` fields automatically allocates in CPU stack frames with `0` heap calls) / `【泛型数据结构：名{K, V} ... 泛型数据结构结束】`
     - `【接口：接口名 ... 接口结束】` + `【实现接口：接口名 为 具体类型名】` (`E-TRAIT-001`, wrap dynamic fat pointers via `封装接口{接口名, 具体类型名, 实例}`)
     - `【泛型功能：名称{T}{形参: T} 返回类型： T ... 功能结束】` (call via `名称{整数}{实参}`)
     - `【异步功能：名称{参数: 类型} 返回类型： 整数 ... 异步功能结束】` (supports `协程让出{}`, transparent `等待异步{子协程{...}}` child-frame hoisting, and `抢占检查点{步预算}` loop time-slice preemption, lowering into a zero-thread-blocking stackless state machine)
     - `【功能：名称{参数: 类型} 返回类型： 类型 ... 功能结束】` / `【私有功能：... 功能结束】` (`E-VIS-001`) / `【导出函数：... 功能结束】`
     - `【单元测试："说明" ... 单元测试结束】` / `【主程序 ... 主程序结束】`
   - `{ ... }`: Function arguments, generic type parameters, and arithmetic grouping `{甲 + 乙} * 丙`.
2. **Statement Keywords (inside functions/tests/main)**:
   - `要求：条件` / `确保：返回值 >= 0` (contracts also feed the `v1.1.0` interval proof engine to eliminate proven-safe list bounds checks or reject proven OOB with `E-PROOF-001`)
   - `固定值：名 = 表达式` / `可变值：名 = 初值` / `托管值：树 = 新建 组合树{...}` (`托管值` can be passed zero-copy into read-only functions without `<'a>` annotations; passing to an escaping parameter triggers `E-BORROW-001`)
   - `只读借用：视图 = 原变量` (immutable zero-copy zero-drop view; mutating through `视图` triggers `E-BORROW-002`)
   - `内存域：域名 容量表达式 ... 内存域结束` (paired O(1) Bump Arena block using `域内分配{域名, 字节}`, `域已用字节{域名}`, `重置内存域{域名}`)
   - `等待异步{子协程{实参...}}` / `抢占检查点{步预算}` / `协程让出{}` (stackless async primitives inside `【异步功能】`)
   - `定义闭包：名{参: 整数} 捕获{外层: 整数} 返回类型： 整数 ... 闭包结束` (type `函数闭包{整数, 返回：整数}`, invoke via `调用闭包{名, 实参}`)
   - `匹配：枚举值 分支：结果名_变体A{绑定变量} ... 分支：结果名_变体B ... 匹配结束` (`E-MATCH-001`)
   - `退出时：清理功能{可选局部变量}` / `修改：变量 增加 1` / `如果：... 如果结束` / `循环：步 从 1 到 10 ... 循环结束` / `尝试： ... 若出错： ... 尝试结束` / `验证：条件` / `返回：表达式`
3. **Zero-Warning Scale Gate**:
   - Every `.gen` file `<= 600` lines, every function `<= 50` lines, nesting depth `<= 5`, and include at least one `【单元测试："..." ... 单元测试结束】`.

## 2. Production CLI & MCP Toolchain (`v1.1.0 LTS`)
- Sub-millisecond incremental check: `./bin/创世 快检 file.gen --ai --宽松`
- `GOBJ108` binary incremental build (with SSA GVN/DSE, stack allocation & BCE): `./bin/创世 编译 app.gen --缓存 -o out`
- Auto-instrumented AddressSanitizer (`E-ASAN-UAF` 114 / `E-ASAN-REDZONE` 115 / `E-ASAN-DBL` 116 / `E-ASAN-LEAK` 117 / `SIGSEGV` 139): `./bin/创世 编译 app.gen --内存消毒 -o out`
- Zero-libc native Linux `ptrace` (`INT3 0xCC`) hardware breakpoint & register debugger: `./bin/创世 原生调试 binary_or_gen [fn_name|0xaddr] --ai`
- Deterministic distributed chaos simulator (100% seed-reproducible): `./bin/创世 混沌测试 file.gen --种子 20270110 --轮数 128 --ai`
- Cross-language hotspot migrator (`Python` / `Go` / `C` -> 0-warning `.gen` kernel): `./bin/创世 迁徙 hotspot.py -o accel.gen`
- Deep C header bindgen (`enum` / `union` / fixed arrays / `>16B` by-value & `sret` `struct`): `./bin/创世 绑定 header.h -o out.gen`
- 4-Gate release passport (`0` warnings + tests + ASan zero-leak + Ed25519 signature): `./bin/创世 包 通行证 pkg_dir prefix.key`
- 5-target native build: `./bin/创世 编译 app.gen --目标 linux-x64|windows-x64|linux-arm64|macos-arm64|wasm32 -o out`
