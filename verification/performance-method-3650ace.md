# BloodHand 性能对照复现方法

本轮只在 Windows 11 x64 上执行。行为基准是 FreeHand 0.2.2 Preview 的 [3650ace](https://github.com/microsoft/FreeHand/tree/3650ace04a9d71e786bea5e60e77171f7be65fb5)。优化前的 BloodHand 为 [功能验收版](closure-windows-3650ace.json)，保留其程序、资源与最初的源码快照。当前提交目录是优化后工作区。公开题由 [Terminal-Bench legacy](https://github.com/harbor-framework/terminal-bench/tree/4e1e52fc6ce5f00ac0cfc5572e015a0d2c7aaf4e/legacy) 提供，题目和评分输入由 [Blood 工具](../bench/src/prepare.blood) 校验。

## 构建和运行

使用项目锁定的 Blood 0.0.26 与同版标准库。使用 Git Bash 和绝对路径，将 `BH_BEFORE` 指向上一版核心，`BH_CANDIDATE`、`BLOODHAND_DESKTOP` 指向新程序输出位置，`BLOODHAND_ASSETS` 指向资源目录。将 `BLOODHAND_TEST_MCP` 设为待构建的测试程序。`BLOODHAND_BASH` 指向同一个 Git Bash。两次微基准及两次 `local-cost` 的输出分别使用不同文件保存。独立的 `BLOODHAND_HOME`、`TRIAL_HOME` 及 `TB_ROOT` 分别用于测试配置、工作区和公开输入。构建需要能找到兼容的 Windows Clang 与 LLD，宿主的 C 编译器可按本机配置单独选择。

```sh
export BLOOD_NO_VERDICT_CACHE=1
blood check --all-errors
blood lint
blood build bloodhand.main --release --opt 3 --lto thin -o "$BH_CANDIDATE"
(cd desktop && BLOOD_CC="$BLOODHAND_DESKTOP_CC" blood build bloodhand_desktop.main --release --opt 3 --lto thin -o "$BLOODHAND_DESKTOP")
./bloodhand build-web
(cd bench && blood build trials.main --dev -o "$BLOODHAND_TEST_MCP")
export BLOODHAND_TEST_ENGINE="$BH_CANDIDATE"
blood run bloodhand.main -- --version
blood test --engine native -k bloodhand. -k trials. --timeout 120
blood test --engine native -k handui. -k bloodhand_web. --timeout 120
(cd desktop && BLOOD_CC="$BLOODHAND_DESKTOP_CC" blood test --engine native -k bloodhand_desktop. --timeout 120)
```

若要比较上游，`BH_REFERENCE` 指向与独立环境同版的 Python。Windows 做进程内存测量时使用 `sys._base_executable`，确认采样 PID 就是执行 Python 代码的进程，避免只测到虚拟环境启动器。`FH_SOURCE` 指向上游检出的 `src`，`FH_LIB` 指向该环境的 `site-packages`。基准以参数向子进程注入独立目录，运行前核实选中的目录和版本。禁止使用日常会话、原版私有配置和密钥。执行在线部分需要已授权、可用的本机 Magpie 路由。

## 固定输入测量

```sh
blood bench --samples 15 --warmup-ms 350 --min-ms 150 --save "$TRIAL_HOME/micro.json" -k bench_
blood bench --samples 21 --warmup-ms 400 --min-ms 200 --save "$TRIAL_HOME/reverse.json" -k bench_
"$BLOODHAND_TEST_MCP" compare 15 "$TRIAL_HOME/compare.json"
"$BLOODHAND_TEST_MCP" local-cost 15 "$TRIAL_HOME/local-cost.json"
"$BLOODHAND_TEST_MCP" controls 9 "$TRIAL_HOME/controls.json"
```

- 对旧源码和新源码各运行两轮相同的 `blood bench`。首轮旧版在先，反向轮新版在先，每版写入不同的 JSON 文件。两边都放入 `src/throughput.blood`、`client/src/throughput.blood`、`web/src/throughput.blood` 三个纯基准文件。使用 `ck` 检查基准的返回量，比较 `median_ns`、`p95_ns`、`allocs`、`heap_bytes` 与 `buffer_copies`。分配字节为单次迭代中的累计分配量。峰值驻留集是另一个指标。网页基准运行的是原生编译的 Blood 视图构造与状态更新，不含网络往返、WASM 加载或浏览器合成时间。
- [`compare`](../bench/src/compare.blood) 对同一文件集交替先后顺序。一次预热后记录 15 组。会话列表每次启动新进程，另外三项复用两个独立控制器。每次核对预期行数和完整输出字节，失败立即中止。记录用户态与内核态合计 CPU 时间。为区分编译收益，另以旧源码按相同 O3、ThinLTO 编译的程序为 `BH_BEFORE` 再比较 11 组。操作系统文件缓存不清空。
- [`local-cost`](../bench/src/local_cost.blood) 交替执行 `--version`，并在独立控制器内请求 `shell` 执行同一条 `printf local-bash-739`。检查退出码和文本，禁用共享给模型。数值覆盖控制器往返、启动 Git Bash、命令和回读。CPU 只统计控制器本身，未合并子进程。内存为测量后的控制器快照。
- [`controls`](../bench/src/controlled.blood) 在相同输入下比较 FreeHand 与优化版的版本、千会话列表及 1、6、20 个空闲进程。分别记录工作集与专用内存。多个进程的工作集之和会重复计入共享页面。
- 等编译和其他计时任务退出后再运行下一项。从单次异常或小于样本波动的差距不能推出稳定收益。压缩包大小、启动、热路径 CPU、用户耗时分开考察。

## 公开任务与交付检查

```sh
"$BLOODHAND_TEST_MCP" prepare
"$BLOODHAND_TEST_MCP" rotation "$TRIAL_HOME/rotation.json"
"$BLOODHAND_TEST_MCP" rotation-summary "$TRIAL_HOME/rotation.json" "$TRIAL_HOME/distribution.json"
"$BLOODHAND_TEST_MCP" handoff "$TRIAL_HOME/handoff.json"
"$BLOODHAND_TEST_MCP" live
"$BLOODHAND_TEST_MCP" terminal
"$BLOODHAND_TEST_MCP" mcp
```

[`rotation`](../bench/src/rotation.blood) 在每轮、每题中分别重建三个工作区，使用独立的配置和相同的 High 推理等级。每题三次，顺序按轮次与任务编号轮换，每个版本恰有一次处在第一、第二、第三位置。仅按原有 Windows 适配将容器的 `/app` 根目录换成相对工作目录，不提供额外提示。审计工作在任务计时之外执行。记录原题、初始文件及规范化第一请求的摘要，并从记录重建每一次请求。公开原题验收沿用 Blood 中移植的评分规则，不等同于官方 Linux 容器平台认证。

| 原题 | 交付检查 | 附加检查 |
| --- | --- | --- |
| fix-git | 两个目标文件 | 分支、合并关系、改动范围、工作区是否干净 |
| log-summary-date-ranges | 汇总 CSV 的 15 个计数 | 输入日志未变 |
| constraints-scheduling | 生成的日程满足题目约束 | 输入日历未变 |
| sqlite-db-truncate | 八组目标里匹配多于六组 | 源库未变，另列唯一匹配数 |

`elapsed_ms` 是整个任务进程的外部计时。`model_ms` 来自框架自己的模型累计时钟，`tools_ms` 来自日志中的工具耗时之和。`remaining_ms` 保留有符号差值，含启动、记录、磁盘、等待和时钟重叠等因素。它不能直接表示框架 CPU 开销。命令和调用次数由模型自选，不能据此判定交付质量。失败和慢样本均保留，评分与额外检查分开统计。原始目录只在本机临时使用，仓库证据不保存完整会话和本机登录链接。
