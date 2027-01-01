---
name: genesis
description: Write, verify, format, derive, and cross-compile programs in 创世 (Genesis) v15.0 — the zero-LLVM 100% self-hosted Chinese native systems programming language with refinement types, sub-millisecond SHA-256 incremental checks, deterministic effect sandboxes, property-based counterexample shrinking, and BFS formal model checking.
---
# 创世 (Genesis) v15.0 Coding Agent Skill

## 1. Zero-Hallucination Grammar Rules
1. **Tri-Bracket Physical Isolation** (half-width `[...]` and `(注释:...)` are accepted with `--宽松` or normalized via `./bin/创世 格式化 <file.gen>`):
   - `（注释：...）`: Comments ONLY. Never use `()` for function calls or math grouping.
   - `【 ... 】`: Top-level declarations ONLY:
     - `【导入模块："相对路径或@包名/模块.gen"】`
     - `【全局常量：名称 = 字面量】` / `【全局变量：名称: 类型 = 初值】`
     - `【精化类型：合法月份 = 整数 范围 1 到 12】`
     - `【枚举：状态名 ... 枚举结束】`
     - `【数据结构：结构名 ... 数据结构结束】`
     - `【功能：名称{参数: 类型} 返回类型： 类型 ... 功能结束】` (or `【导出函数：... 功能结束】`)
     - `【单元测试："说明" ... 单元测试结束】`
     - `【主程序 ... 主程序结束】`
   - `{ ... }`: Function call arguments `功能名{参一, 参二}` and arithmetic grouping `{甲 + 乙} * 丙`.
2. **Statement Keywords (inside functions/tests/main)**:
   - `要求：布尔条件` (top-of-function precondition) / `确保：返回值 >= 0` (postcondition)
   - `固定值：名 = 表达式` / `可变值：名 = 初值` / `修改：名 = 新值` (or `修改：变量 增加 1` for local/global vars; for struct fields always write `修改：对象的字段 = 新值`)
   - `如果：条件 ... 否则如果：条件 ... 否则： ... 如果结束`
   - `循环：步 从 1 到 10 ... 循环结束` / `循环：条件 ... 循环结束`
   - `尝试： ... 若出错： ... 尝试结束`
   - `验证：布尔条件` / `返回：表达式`
3. **Natural Language Accessors (No `.` / `[]` / `==` / `&&`)**:
   - Struct field: `任务的优先级`
   - 1-based list element & length: `列表的第 1 项`, `列表的长度`
   - Comparisons & logic: `=`, `≠`, `<`, `<=`, `>`, `>=`, `≈`, `且`, `或`, `非`
4. **Zero-Warning Scale Gate**:
   - Keep every `.gen` file `<= 600` lines, every `【功能】` `<= 50` lines, and include at least one `【单元测试："..." ... 单元测试结束】`.

## 2. Sub-Millisecond Agent Feedback Loop
- Fast incremental check (JSON output): `./bin/创世 快检 path/to/file.gen --ai --宽松`
- Auto-format half-width input: `./bin/创世 格式化 path/to/file.gen`
- Compile-time JSON/SQL/Debug derivation: `./bin/创世 派生 path/to/model.gen -o path/to/model_derived.gen`
- Run with all unit tests & contracts: `./bin/创世 运行 path/to/file.gen --宽松`
- Cross-compile & ecosystem export:
  - `./bin/创世 编译 app.gen --目标 linux-x64|windows-x64|linux-arm64|macos-arm64|wasm32 -o out`
  - `./bin/创世 编译 ext.gen --共享库 --python包 --node包 -o build/ext.so`
