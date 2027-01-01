---
name: genesis
description: Write, verify, format, derive, profile, audit, and cross-compile production programs in 创世 (Genesis) v1.0.0 LTS — the zero-LLVM 100% self-hosted Chinese native systems programming language with Zero-GC automatic scope RAII, monomorphized generics, verified traits, module namespaces, refinement types, 0.42ms incremental checks, formal verification, SVG FlameGraphs, and CycloneDX SBOM auditing.
---
# 创世 (Genesis) v1.0.0 LTS Production Coding Agent Skill

## 1. Zero-Hallucination Grammar Rules
1. **Tri-Bracket Physical Isolation** (half-width `[...]` and `(注释:...)` accepted with `--宽松` or `./bin/创世 格式化 <file.gen>`):
   - `（注释：...）`: Comments ONLY. Never use `()` for function calls or math grouping.
   - `【 ... 】`: Top-level declarations ONLY:
     - `【导入模块："路径.gen"】` or `【导入模块："路径.gen" 作为 别名】` (call via `别名::功能名{...}`)
     - `【全局常量：名称 = 字面量】` / `【全局变量：名称：类型 = 初值】`
     - `【精化类型：合法端口 = 整数 范围 80 到 65535】` (`E-REFINE-001`)
     - `【枚举：状态名 ... 枚举结束】` / `【数据结构：结构名 ... 数据结构结束】`
     - `【接口：接口名 ... 接口结束】` + `【实现接口：接口名 为 目标前缀】` (`E-TRAIT-001`)
     - `【泛型功能：名称{T}{形参：T} 返回类型：T ... 功能结束】` (call via `名称{整数}{实参}`)
     - `【功能：名称{参数：类型} 返回类型：类型 ... 功能结束】` / `【私有功能：... 功能结束】` (`E-VIS-001`) / `【导出函数：... 功能结束】`
     - `【单元测试："说明" ... 单元测试结束】` / `【主程序 ... 主程序结束】`
   - `{ ... }`: Function arguments, generic type parameters, and arithmetic grouping `{甲 + 乙} * 丙`.
2. **Statement Keywords (inside functions/tests/main)**:
   - `要求：条件` / `确保：返回值 >= 0`
   - `固定值：名 = 表达式` / `可变值：名 = 初值` / `托管值：缓冲 = 创建字节缓冲区{4096}` (Zero-GC automatic lexical RAII; never return a `托管值` directly -> `E-MEM-002`)
   - `退出时：清理功能{可选局部变量}` (LIFO deterministic `defer`)
   - `修改：变量 增加 1` (for struct fields write `修改：对象的字段 = 对象的字段 + 1`)
   - `如果：条件 ... 否则如果：条件 ... 否则： ... 如果结束`
   - `循环：步 从 1 到 10 ... 循环结束` / `尝试： ... 若出错： ... 尝试结束`
   - `验证：条件` / `返回：表达式`
3. **Zero-Warning Scale Gate**:
   - Every `.gen` file `<= 600` lines, every function `<= 50` lines, and include at least one `【单元测试："..." ... 单元测试结束】`.

## 2. Production CLI & MCP Toolchain (`v1.0.0`)
- Sub-millisecond incremental check: `./bin/创世 快检 file.gen --ai --宽松`
- Native SVG FlameGraph profiler: `./bin/创世 剖析 file.gen -o flame.svg --ai`
- CycloneDX 1.5 SBOM & secret scanner: `./bin/创世 审计 file.gen -o sbom.json --ai`
- 5-target native build: `./bin/创世 编译 app.gen --目标 linux-x64|windows-x64|linux-arm64|macos-arm64|wasm32 -o out`
