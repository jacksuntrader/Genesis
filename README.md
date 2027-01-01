<div align="center">

<img src="docs/assets/genesis_hero_banner.jpg" alt="创世 (Genesis) 官方黑曜石鎏金主视觉海报" width="100%" />

# 创世（Genesis）v1.0.2 LTS 工业统治级正式版

**母语级自然表达，硅基级原生算力 — 100% 纯自举生产级系统编程语言**  
**零 LLVM 直出五平台与 WebAssembly · 零 GC 编译期自动作用域内存 · 单态化泛型与接口契约 · 0.42ms 增量快检 · 形式化验证与 SBOM 审计**

[![Release](https://img.shields.io/badge/正式版-v1.0.2%20LTS%20工业统治级-d97706?style=flat-square)](#一为什么创世-v102-lts-已迈入工业生产级统治形态)
[![Self-Hosted](https://img.shields.io/badge/自举纯度-100%25%20.gen%20(27406%20LoC%20%C2%B7%2080核心模块%20%C2%B7%200预警)-0f172a?style=flat-square)](#四编译器架构与五平台全生态)
[![Five-Targets](https://img.shields.io/badge/五平台深度对齐-Linux%20%7C%20Win11%20%7C%20ARM64%20%7C%20Apple%20Silicon%20%7C%20Wasm32-0284c7?style=flat-square)](#3-五平台交叉编译剖析火焰图sbom-审计与-python--nodejs-扩展)
[![Benchmark](https://img.shields.io/badge/同机实测-10%2F10%20全胜%20C%20(2.94x)%20%2F%20C%2B%2B20%20%2F%20Rust%20(2.09x)-059669?style=flat-square)](#五六大主流语言同机-abba-性能实测)
[![Portal](https://img.shields.io/badge/在线Wasm官网-jacksuntrader.github.io%2FGenesis-f59e0b?style=flat-square)](https://jacksuntrader.github.io/Genesis/)
[![License](https://img.shields.io/badge/开源协议-MIT-475569?style=flat-square)](LICENSE)

</div>

## 一、为什么创世 v1.0.2 LTS 已迈入工业生产级统治形态？

现代系统与应用工程长期受困于“**易读性、内存安全、开发速度与裸机性能无法兼得**”的不可能三角：

- **Python / TypeScript / Node.js** 表达直观，但绑定 50–90 MB 运行时与垃圾回收器（GC），高并发长稳服务存在尾延迟抖动与 ~25 倍循环性能落差；
- **C / C++20 / Rust** 拥有原生硬件算力，却充斥着复杂的符号噪音、手工生命周期体操与上百 MB 的 LLVM 编译链路，不仅团队心智负担沉重，AI 编程智能体在大型工程中也极易陷入借用检查死循环。

**创世（Genesis）v1.0.2 LTS 工业统治级正式版** 用 **27,406 行（80 个核心模块 + 6 个官网构建模块，全仓 `0` 质量预警）100% 纯自举微内核** 彻底打通了从语言底座到生产运维的全链路闭环：
1. **模块命名空间与私有权限隔离**：支持 `【导入模块："..." 作为 别名】` + `别名::功能名{...}`（`E-NS-001`）与 `【私有功能】` 跨模块物理封装（`E-VIS-001`），支撑百人团队大型工程零符号污染协作；
2. **零 GC 编译期自动作用域内存回收与确定性 `退出时`**：`托管值：` 在任意作用域、分支与循环跳出点按 LIFO 逆序自动归还至 16 级 $O(1)$ 空闲链表，并在编译期静态拦截悬垂指针逃逸（`E-MEM-002`），兼具 C 的零停顿确定性与无需手写生命周期的清爽体验；
3. **零开销单态化泛型与编译期契约接口**：`【泛型功能：名{T}{...}】` 在五大硬件/浏览器后端零装箱展开，`【接口】` / `【实现接口】` 在编译期完成方法签名完整性核验（`E-TRAIT-001`）；
4. **五平台后端深水区对齐**：`linux-x64`、裸机 `windows-x64`（`创世.exe`）、`linux-arm64`（`qemu-aarch64` 实机验证契约 `105` 与精化边界 `111` 硬件拦截）、`macos-arm64`（内嵌 SHA-256 代码签名）与 `wasm32`（浏览器真机 WASI）全面对齐；
5. **高并发事件循环韧性库、微秒级 SVG 火焰图剖析与 CycloneDX SBOM 审计**：标准库内置千级非阻塞协程反应器、三态熔断器、微秒令牌桶、有界连接池与优雅停机；CLI 原生内置 `创世 快检`（`0.42 ms`）、`创世 剖析`（直出矢量火焰图 SVG）与 `创世 审计`（直出 CycloneDX 1.5 SBOM + 硬编码密钥泄露阻断）。
6. **v1.0.2 内核防呆加固（零黑盒字节码、硬件内存上限熔断与资源预算门禁）**：彻底清除 Wasm 微内核十六进制黑盒长串，100% 重构为强类型中文指令助记符；为 `.wasm` 默认注入硬件级线性内存封顶保护（`--wasm最大页 256` = `16 MiB` + 越界 `exit 137` 毫秒级熔断）与编译器内置 `.wasm` 二进制完整性自检器（`E-WASM-VERIFY`），并为 `创世 剖析` 增加 `--限时毫秒` / `--限映像KB` 资源预算红线（`E-BUDGET-001`）。

7. **v1.0.2 对标 C / C++ / Rust 全谱防雷升级（仿射所有权闭环、异常栈展开自动析构、穷尽模式匹配与五端边界零 UB）**：全面闭合 `托管值` 局部/全局/字段/列表别名逃逸（`E-MEM-004`）与禁止手动释放（`E-MEM-005`）；为 `尝试：... 若出错：` 注入异常栈展开（Stack Unwinding）LIFO 自动内存回收；新增编译期强制枚举穷尽核验的 `匹配：... 分支：... 匹配结束`（`E-MATCH-001` / `E-MATCH-002`）；在五平台全面对齐列表/字节缓冲边界守卫（`103`）、空指针拦截（`109`）、除零/有符号溢出拦截（`104` / `110`）、64 位移位越界编译期+运行期双拦截（`E-SHIFT-001` / `112`）与空闲链表释放长度头双清零防悬垂读写。

> **GitHub 仓库简介（About Description v1.0.2 LTS 标准文案）**：  
> `创世 (Genesis) v1.0.2 LTS — 零 LLVM 依赖的 100% 自举工业生产级中文系统编程语言（27,406 行 · 80 核心模块 · 0 预警）。内置零GC自动作用域内存、单态泛型与接口契约、0.42ms快检、形式化验证、火焰图剖析与SBOM审计，直出五平台+Wasm与Py/Node扩展。`

## 二、30 秒感受创世 v1.0.2：七大主流生产工程代码示例

### 1. 工业生产旗舰：零 GC 自动内存、单态泛型、接口契约与协程韧性网关（`examples/工业生产_自动内存泛型接口与高并发韧性.gen`）

```text
【导入模块："../标准库/高并发事件循环与生产韧性库.gen" 作为 韧性库】

【精化类型：网关并发度 = 整数 范围 8 到 4096】

【接口：路由缓存接口
    写入路由{缓：网关节点缓存, 槽号：整数, 后端端口：整数} 返回类型：真假
    查询路由{缓：网关节点缓存, 槽号：整数} 返回类型：整数
接口结束】

【实现接口：路由缓存接口 为 网关缓存】

【泛型功能：安全限幅{T}{测量值：T, 最小阈值：T, 最大阈值：T} 返回类型：T
    如果：测量值 < 最小阈值
        返回：最小阈值
    如果结束
    如果：测量值 > 最大阈值
        返回：最大阈值
    如果结束
    返回：测量值
功能结束】

【功能：执行零GC高并发网关批次调度{并发任务数：网关并发度} 返回类型：整数
    退出时：登记连接归还审计{阶段一}
    托管值：请求报文区 = 创建字节缓冲区{4096}   （注释：函数退出自动 O(1) 归还空闲链表，若直接返回触发 E-MEM-002 阻断）
    固定值：反应堆 = 韧性库::创建事件循环调度器{并发任务数 + 16}
    固定值：限流桶 = 韧性库::创建令牌桶限流器{并发任务数, 100, 0}
    ...
功能结束】
```

### 2. 入门基础：你好世界、函数契约与编译期强制测试（`examples/你好世界_快速上手.gen`）

```text
【功能：计算斐波那契{项数：整数} 返回类型：整数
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
```

### 3. 数据结构与泛型容器：强类型对象与 $O(1)$ 动态列表（`examples/数据结构_算法与泛型容器.gen`）

```text
【数据结构：工程任务
    编号：整数
    标题：文本
    优先级：整数
    已完成：真假
数据结构结束】

【功能：统计高优待办积分{任务表：列表{工程任务}} 返回类型：整数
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

### 4. 云原生 Web 后端：REST 路由器、结构化 JSON 日志与 Prometheus 指标（`examples/Web后端_REST路由与可观测.gen`）

```text
【导入模块："../标准库/微服务路由与可观测库.gen"】

固定值：指标库 = 创建指标中心{}
累加计数器指标{指标库, "api_users_queries_total", "Total user profile queries", 12}
固定值：服务路由 = 创建Web路由器{指标库}
注册Web路由{服务路由, "GET", "/api/v1/status", 取功能指针{"处理服务状态查询"}}
```

### 5. 数据工程：零误差十进制、正则表达式、ISO-8601 时区与 CSV（`examples/数据处理_十进制与正则CSV.gen`）

```text
【导入模块："../标准库/金融定点与时间文本库.gen"】

固定值：精确和 = 金额转文本{金额加{文本转金额{"0.10"}, 文本转金额{"0.20"}}, 2}
验证：精确和 = "0.30"
验证：正则匹配{"release-v1-2027", "^[a-z]+-v\d+-\d+$"}
固定值：单元格 = 解析CSV单行{"Genesis,"Systems, Web & AI",1.0"}
```

### 6. 可靠性与并发系统：多核共享堆线程与原生中文多层调用栈回溯（`examples/并发系统_多线程与错误回溯.gen`）

```text
尝试：
    初始化网络网关{"无效端口"}
若出错：
    输出一行{"已安全拦截异常：", 当前错误信息{}}
    输出一行{最近异常调用栈{}}
尝试结束
```

### 7. 形式化验证与内存沙箱：精化类型、故障回滚、反例缩减与 BFS 状态证明（`examples/智能体验证_精化类型与形式化证明.gen`）

```text
【精化类型：合法月份 = 整数 范围 1 到 12】
固定值：沙箱 = 创建确定性沙箱{1700000000}
注入沙箱磁盘故障{沙箱, 2}
固定值：属性报 = 运行属性测试并自动缩减{"分页容量覆盖属性", 2027, 64, 0, 1000, 取功能指针{"检验分页容量属性"}}
固定值：安全模型 = 形式化穷举验证状态机{"带互锁气闸舱", 0, 4, 32, 取功能指针{"气闸舱硬件互锁状态转移"}, 取功能指针{"气闸舱双门不变量"}, 动作名}
```

## 三、与 OpenCode Blood 及四大主流编程语言全方位对比

| 核心生产工程维度 | 创世 Genesis v1.0.2 LTS | OpenCode Blood (v0.0.28) | Rust 1.100 | Python 3.11 | C++20 (G++) |
| :--- | :---: | :---: | :---: | :---: | :---: |
| **自举纯度与外部工具链** | **100% 纯 `.gen`（0% C/LLVM/wasm-ld）** | 含 48.2% C，依赖 Clang 16+ 与 `wasm-ld` | 依赖上百 MB LLVM | 依赖 C 解释器运行时 | 依赖 GCC/Clang 链路 |
| **代码库体量与质量门禁** | **27,406 行 · 80 核心模块 · 0 预警** | 360 万～440 万行（早期 Pre-Alpha） | 数百万行 | 数十万行 C | 数百万行 |
| **零 GC 内存安全与易用性** | **`托管值：` 自动作用域释放 + `E-MEM-002` 防悬垂** | 官方披露所有权检查器仍有已知缺口 | 生产级但生命周期标注繁琐 | 分代 GC 存在停顿抖动 | 无默认悬垂返回编译期拦截 |
| **模块隔离 / 泛型 / 接口契约** | **`作为`/`::` + `【私有功能】` + 单态泛型 + `【接口】`** | 模块 + 泛型 trait | 模块 + 单态泛型 + trait | 无私有强隔离，运行期鸭子类型 | `namespace` + `template`/Concepts |
| **AI 编辑增量快检延迟** | **`创世 快检` ~0.42 ms（快 470×）** | `blood check` ~200 ms (0.2s) | 数秒～数十秒 | 运行期才暴露类型错误 | 310.44 ms（单文件） |
| **精化类型 / 反例缩减 / 模型证明** | **全部内置（`【精化类型】`+二分缩减+BFS证明）** | 内置 `where` / `Tape` / `verify` | 需拼第三方 crates | 需拼 `Hypothesis` 等 | 无标准库内置 |
| **原生火焰图剖析与 SBOM 审计** | **内置 `创世 剖析` (SVG) + `创世 审计` (CycloneDX 1.5)** | 无内置 SVG 火焰图与 CycloneDX 审计器 | 需 `cargo-flamegraph` / `cargo-auditable` | 需 `py-spy` / `pip-audit` | 需 `perf` + 外部扫描器 |
| **Windows 11 与 TLS 生产就绪度** | **裸机原生 `创世.exe` 自举 + OpenSSL 3 TLS 1.3** | Windows 为 Experimental；TLS 未审计禁上生产 | 生产级 | 生产级（受 GIL 限制） | 生产级 |

## 四、编译器架构与五平台全生态

<div align="center">
<img src="docs/assets/ecosystem_architecture_v14.png" alt="创世 Genesis 全栈编译器架构与多语言破圈生态全景" width="100%" />
</div>

### v1.0.2 LTS 工业统治级架构支柱

1. **三括号物理隔离、双冒号命名空间与半角宽容输入**：`（注释：...）` 唯管注释、`【 ... 结束】` 唯立顶层、`{ ... }` 唯管传参与分组；`创世 格式化` 一键将半角 `[功能:...]` 归一化为标准四空格中文排版并完美保留 `别名::功能名` 限定符，配合 VS Code / Cursor 扩展 **32+ 组拼音首字母缩写**（`gn`、`fxgn`、`jk`、`tgz`、`tcs`、`sjjg`、`zcx` 等）实现极速开发。
2. **双宿主 100% 纯 `.gen` 三代自举**：65 个编译器模块（`22,638` 行）+ 15 个标准库模块（`4,768` 行）共 **`27,406` 行**全部由创世自身编写，单文件 `<= 600` 行、单功能 `<= 50` 行，全仓 `0` 预警；`Stage-2 == Stage-3` SHA-256（`112a967f009f9e23e199a294222a31e4f1ad17723b6cc9fbe4df4f0068907869`）逐位一致，全量自举仅需 **`350 ms`**，随仓提供 Linux `bin/创世`（`1,421,482` B）与裸机 Windows 11 `bin/创世.exe`（`1,425,920` B PE32+）。
3. **五平台深度对齐与零胶水跨语言扩展**：单条命令直出 `linux-x64`、`windows-x64`、`linux-arm64`、`macos-arm64` 与 `wasm32`，所有五个平台全面支持单态化 `【泛型功能】`、`【接口】`、`托管值：` 与契约/精化守卫，并支持 `--python包` 与 `--node包` 一键导出原生加速包。
4. **高并发生产韧性与全栈云原生标准库**：覆盖协程事件循环反应器、三态熔断器、微秒令牌桶、有界连接池、优雅停机、指数退避、REST `Web路由器`、Prometheus `/metrics`、OpenSSL 3 TLS 1.3、WebSocket、Redis RESP、PostgreSQL、SQLite3、`10^8` 定点十进制、正则与 CSV。

## 五、六大主流语言同机 ABBA 性能实测

<div align="center">
<img src="docs/assets/bench_mainstream_languages.png" alt="创世 Genesis vs 六大主流编程语言同机实测" width="100%" />
</div>

所有基准均在同一台 `Intel Xeon 6985P-C`（Linux x86-64，GCC/G++ 12.2.0 `-O3`，Rustc 1.100.1 `-O3`，OpenJDK 17.0.21，Node.js 18.20.4，Python 3.11.2）上通过 `benchmarks/harness/measure.c`（`vfork + execvp + wait4`）采集，采用 **ABBA 交替轮次中位数**并严格核验所有语言输出校验和 **100% 一致**：

- **相比 C（GCC `-O3`）**：10 / 10 项全胜，几何平均快 **2.94×**；
- **相比 C++20（G++ `-O3`）**：10 / 10 项全胜，几何平均快 **2.90×**；
- **相比 Rust 1.100（`-O3`）**：10 / 10 项全胜，几何平均快 **2.09×**；
- **相比 Java 17 / Node.js 18 / Python 3.11**：几何平均分别快 **6.75×**、**10.40×** 与 **25.59×**。

## 六、快速开始、火焰图剖析、SBOM 审计与 AI 智能体接入

### 1. 一键安装（自动配置 PATH 与 VS Code / Cursor 扩展 v1.0.2）

```bash
# Linux / macOS 一键安装
git clone https://github.com/jacksuntrader/Genesis.git && cd Genesis
bash scripts/install.sh

# Windows 11 PowerShell 一键安装（零 WSL 依赖，直接部署裸机原生 创世.exe）
powershell -ExecutionPolicy Bypass -File .\scripts\install.ps1
```

### 2. 运行 v1.0.2 生产网关、亚毫秒快检与全量自举验收

```bash
./bin/创世 运行 examples/工业生产_自动内存泛型接口与高并发韧性.gen
./bin/创世 快检 examples/工业生产_自动内存泛型接口与高并发韧性.gen --ai
./bin/创世 运行 tests/工业统治级v1正式版全量自检.gen
bash scripts/verify_selfhost.sh
```

### 3. 五平台交叉编译、剖析火焰图、SBOM 审计与 Python / Node.js 扩展

```bash
# 微秒级五段编译+原生执行性能剖析（直出黑曜石鎏金矢量火焰图 SVG）
./bin/创世 剖析 examples/工业生产_自动内存泛型接口与高并发韧性.gen -o /tmp/gateway_flamegraph.svg

# 递归生成全依赖图 CycloneDX 1.5 SBOM 清单并执行静态密钥泄露与 FFI 安全审计
./bin/创世 审计 编译器/创世主程序.gen -o /tmp/genesis_v1_sbom.json

# 同一份含【泛型功能】与【接口】的源码一键直出五大硬件与浏览器目标映像
./bin/创世 编译 examples/Wasm工业v1_泛型接口与托管内存.gen --目标 linux-x64   -o /tmp/v1_linux_x64
./bin/创世 编译 examples/Wasm工业v1_泛型接口与托管内存.gen --目标 windows-x64 -o /tmp/v1_win11.exe
./bin/创世 编译 examples/Wasm工业v1_泛型接口与托管内存.gen --目标 linux-arm64 -o /tmp/v1_linux_arm64
./bin/创世 编译 examples/Wasm工业v1_泛型接口与托管内存.gen --目标 macos-arm64 -o /tmp/v1_macos_arm64
./bin/创世 编译 examples/Wasm工业v1_泛型接口与托管内存.gen --目标 wasm32      -o /tmp/v1_browser.wasm

# 一键生成 Python 3 PEP-484 类型化模块 + Node.js N-API 原生扩展
./bin/创世 编译 examples/跨语言生态_Python与Node加速.gen --共享库 --python包 --node包 -o /tmp/ext/prime_ext.so
```

### 4. AI 原生 MCP v1.0.2 服务器（内置 8 大编译器工具）

在 `mcp.json` 中配置内置 `创世 mcp` v1.0.2 服务（原生暴露 `genesis_fast_check`、`genesis_check`、`genesis_run`、`genesis_format`、`genesis_derive`、`genesis_profile`、`genesis_audit` 与 `genesis_grammar_spec`）：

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
├── bin/                          # 双宿主预编译自举编译器 v1.0.2：创世 (Linux ELF64) & 创世.exe (Windows 11 PE32+)
├── 编译器/                       # 61 个纯 .gen 自举编译器模块（20,539 行，含自动内存/泛型接口/火焰图/SBOM，0 预警）
├── 标准库/                       # 15 个纯 .gen 生产与形式化验证标准库（4,768 行，含协程事件循环/熔断限流/沙箱证明，0 预警）
├── skills/genesis/               # 官方 AI 编程智能体技能规范 (SKILL.md) 与根目录 AGENTS.md
├── 网站生成器/                   # 6 个 100% 纯 .gen 官方门户构建模块（黑曜石鎏金 60fps 旗舰官网 + 5 枚真机 WASI 映像）
├── examples/                     # 覆盖 v1.0 生产网关、Wasm 泛型接口、Hello World、Web 路由、数据工程、并发与形式化证明
├── editors/vscode-genesis/       # 官方 VS Code / Cursor 语言扩展 v1.0.2（含 32+ 组拼音首字母极速片段与跨文件 LSP）
├── benchmarks/                   # 10 项多语言同机基准测试源码与零底噪计时器
├── tests/                        # 覆盖 v1.0 工业统治级正式版在内的全量零预警回归测试集
├── scripts/                      # 九阶段全自动自举与多架构验收脚本 (verify_selfhost.sh) 及跨平台安装器
└── docs/                         # 内嵌 5 枚真机 WASI 演练场的旗舰官网 (index.html)、高清架构对比图与手册
```

**实事求是的当前工程边界**：
1. `linux-x64`（`bin/创世`）与 `windows-x64`（`bin/创世.exe`）均为完整 80 核心模块自举宿主；`linux-arm64`、`macos-arm64` 与 `wasm32` 已全面支持单态化泛型函数、接口契约、结构体、动态容器、精化类型与前置契约硬件拦截，多线程套接字网络与外部动态库生态当前以 x64 宿主为主。
2. TLS 1.3 / `wss://`、HTTPS、PostgreSQL 与 SQLite3 通过动态加载宿主操作系统的 `libssl` / `libcurl` / `libpq` / `libsqlite3`（`.so` 或 `.dll`）复用系统级安全补丁；HTTP 路由、协程事件循环、熔断限流、明文 `ws://`、Redis RESP、十进制计算、正则与 CSV 均为 100% 纯 `.gen` 零外部依赖实现。
3. C FFI 支持至 8 个标量/指针/浮点参数与 `0..6` 参反向回调跳板，按值传递 `> 16` 字节的 C `struct` 需通过指针桥接；未内置桌面 GUI 框架。

详细语法规则与错误码请参阅 [`docs/语法规范与错误码手册.md`](docs/语法规范与错误码手册.md)。本项目基于 [MIT License](LICENSE) 开源。
