---
name: genesis
description: Write, verify, format, derive, profile, audit, and cross-compile production programs in 创世 (Genesis) v1.0.7 LTS — the zero-LLVM 100% self-hosted Chinese native systems programming language with Zero-GC recursive scope Drop Trees, hardware-atomic Arc, per-thread TLS exception isolation, generic structs, payload algebraic enums, dynamic interfaces, lexical closures, stateful epoll coroutines, streaming HTTP/1.1, SemVer dependency solving, and 5-target native compilation.
---
# 创世 (Genesis) v1.0.7 LTS Production Coding Agent Skill

## 1. Grammar & Type System Rules
1. **Tri-Bracket Physical Isolation** (half-width `[...]` and `(注释:...)` accepted with `--宽松` or `./bin/创世 格式化 <file.gen>`):
   - `（注释：...）`: Comments ONLY. Never use `()` for function calls or math grouping.
   - `【 ... 】`: Top-level declarations ONLY:
     - `【导入模块："路径.gen"】` or `【导入模块："路径.gen" 作为 别名】` (call via `别名::功能名{...}`)
     - `【全局常量：名称 = 字面量】` / `【全局变量：名称: 类型 = 初值】` (unlocked writes inside `启动线程` workers trigger `E-THREAD-001`)
     - `【精化类型：合法端口 = 整数 范围 80 到 65535】` (`E-REFINE-001`)
     - `【枚举：状态名 ... 枚举结束】` / `【代数枚举：结果名 变体A{字段: 类型} 变体B 代数枚举结束】`
     - `【数据结构：结构名 ... 数据结构结束】` / `【泛型数据结构：名{K, V} ... 泛型数据结构结束】`
     - `【接口：接口名 ... 接口结束】` + `【实现接口：接口名 为 具体类型名】` (`E-TRAIT-001`, wrap dynamic fat pointers via `封装接口{接口名, 具体类型名, 实例}`)
     - `【泛型功能：名称{T}{形参: T} 返回类型： T ... 功能结束】` (call via `名称{整数}{实参}`)
     - `【功能：名称{参数: 类型} 返回类型： 类型 ... 功能结束】` / `【私有功能：... 功能结束】` (`E-VIS-001`) / `【导出函数：... 功能结束】`
     - `【单元测试："说明" ... 单元测试结束】` / `【主程序 ... 主程序结束】`
   - `{ ... }`: Function arguments, generic type parameters, and arithmetic grouping `{甲 + 乙} * 丙`.
2. **Statement Keywords (inside functions/tests/main)**:
   - `要求：条件` / `确保：返回值 >= 0`
   - `固定值：名 = 表达式` / `可变值：名 = 初值` / `托管值：树 = 新建 组合树{...}` (Zero-GC recursive Drop Tree across nested structs/lists/strings/buffers; never return or alias a `托管值` -> `E-MEM-002` / `E-MEM-004`)
   - `定义闭包：名{参: 整数} 捕获{外层: 整数} 返回类型： 整数 ... 闭包结束` (type `函数闭包{整数, 返回：整数}`, invoke via `调用闭包{名, 实参}`)
   - `匹配：枚举值 分支：结果名_变体A{绑定变量} ... 分支：结果名_变体B ... 匹配结束` (exhaustive verification `E-MATCH-001`)
   - `退出时：清理功能{可选局部变量}` (LIFO deterministic `defer`)
   - `修改：变量 增加 1` (for struct fields write `修改：对象的字段 = 新值`)
   - `如果：条件 ... 否则如果：条件 ... 否则： ... 如果结束`
   - `循环：步 从 1 到 10 ... 循环结束` / `尝试： ... 若出错： ... 尝试结束` (per-thread TLS isolated `当前错误信息{}` & `最近异常调用栈{}`)
   - `验证：条件` / `返回：表达式`
3. **Zero-Warning Scale Gate**:
   - Every `.gen` file `<= 600` lines, every function `<= 50` lines, and include at least one `【单元测试："..." ... 单元测试结束】`.

## 2. Production CLI & MCP Toolchain (`v1.0.7`)
- Sub-millisecond incremental check: `./bin/创世 快检 file.gen --ai --宽松`
- Cached dependency-DAG native build: `./bin/创世 编译 app.gen --缓存 -o out`
- SemVer transitive dependency solver: `./bin/创世 包 解析`
- Native SVG FlameGraph profiler: `./bin/创世 剖析 file.gen -o flame.svg --ai`
- CycloneDX 1.5 SBOM & secret scanner: `./bin/创世 审计 file.gen -o sbom.json --ai`
- 5-target native build: `./bin/创世 编译 app.gen --目标 linux-x64|windows-x64|linux-arm64|macos-arm64|wasm32 -o out`

## v1.0.7 Production Additions
- `./bin/创世 模糊测试 <file.gen> --轮数 256` — Coverage-guided PRNG corpus mutation fuzzer with tail redzone canary memory sanitizer.
- `./bin/创世 调试服务` — Native stdio Debug Adapter Protocol (DAP) server for VS Code `F5` source-level debugging; pair with `--调试符号` for statement-level DWARF v4 `.debug_line` (`addr2line`), `DW_OP_fbreg` local variable offsets, and Win64 COFF `.symtab`.
- `./bin/创世 绑定 <header.h> -o <out.gen>` — Deep C header bindgen supporting `enum`, `union`, fixed-size array fields, `struct` alignment, and 8-arg FFI wrappers.
- `./bin/创世 包 签名 <pkg_dir>` — Generates SHA-256 publisher package signature enforced during `创世 包 解析` (`E-PKG-009` on tamper).
