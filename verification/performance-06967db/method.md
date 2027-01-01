# 复测方法

固定 BloodHand 提交 `06967db0c3cf116894873879115645e845ec73ec` 的 `dist/BloodHand-Windows-x64-3650ace-paired.zip` 和 [FreeHand 0.2.2](https://github.com/microsoft/FreeHand/tree/3650ace04a9d71e786bea5e60e77171f7be65fb5)。使用 Windows x64、同一套 Git Bash、Blood 0.0.26 和同版标准库。按[开发指南](../../docs/development.md)准备工具链。使用独立的上游检出和 Python 环境，不接入个人会话。不要在公开结果里保存启动票据、个人配置、任务日志或模型密钥。

## 构建及隔离

从项目根目录在 Git Bash 执行。路径变量使用 `E:/...` 形式的绝对路径。`OUT` 是不存在的新目录，`BASE` 是旧包的独立解压目录。`BH_REFERENCE` 指向直接运行上游的 Python，`FH_SOURCE` 和 `FH_LIB` 分别指向上游 `src` 和独立 Python 库目录。`TB_ROOT` 存放固定公开题，`BLOODHAND_BROWSER` 指向 Edge 程序，`BLOODHAND_BASH` 指向 Git Bash。原生程序和资源必须配套，桌面宿主与核心放在一起。`BLOODHAND_DESKTOP_CC` 是可编译 WebView2 宿主的 Clang。

```bash
set -eu
export BLOOD_JOBS=2 BLOOD_NO_VERDICT_CACHE=1
export TRIAL_HOME="$OUT/runs" BLOODHAND_HOME="$OUT/home"
export BH_BEFORE="$BASE/bloodhand.exe" BH_CANDIDATE="$OUT/bloodhand.exe"
export BLOODHAND_ASSETS="$OUT/assets" BLOODHAND_TEST_ENGINE="$BH_CANDIDATE" BLOODHAND_TEST_MCP="$OUT/trials.exe"
mkdir -p "$TRIAL_HOME" "$BLOODHAND_HOME"
cp -R "$BASE/assets" "$BLOODHAND_ASSETS"
blood check --all-errors
blood build bloodhand.main --release --opt 3 --lto thin -o "$BH_CANDIDATE"
(cd desktop && BLOOD_CC="$BLOODHAND_DESKTOP_CC" blood build bloodhand_desktop.main --release --opt 3 --lto thin -o "$OUT/bloodhand-desktop.exe")
(cd web && blood build bloodhand_web.root --emit cdylib --target wasm32-unknown-unknown --opt 3 -o "$BLOODHAND_ASSETS/app.wasm")
(cd bench && blood build trials.main --dev -o "$BLOODHAND_TEST_MCP")
export BLOODHAND_ASSETS="$(cygpath -am assets)"
export BLOODHAND_DESKTOP="$OUT/bloodhand-desktop.exe"
blood test --engine native -k bloodhand_web. -k handui. --timeout 120
blood test --engine native -k bloodhand. -k trials. --timeout 120
(cd desktop && BLOOD_CC="$BLOODHAND_DESKTOP_CC" blood test --engine native -k bloodhand_desktop. --timeout 120)
blood lint
blood run bloodhand.main -- --version
"$BH_CANDIDATE" upstream check --source "${FH_SOURCE%/src}"
export BLOODHAND_ASSETS="$OUT/assets"
```

## 固定工作负载

在旧源码的临时检出中额外放入 [interactive_perf_tests.blood](../../src/interactive_perf_tests.blood) 从文件开始到第一个 `test` 之前的三个基准函数。只加同样的输入，不移植新版实现。新旧源码各执行两次 `blood bench`，交换顺序，输出到不同文件，核对交集里每一行的 `ck`。这个值通常来自总长度或条数，内容一致性另由回放与完整字节检查验证。正式复测避开其他编译任务，两个版本使用相同参数。`allocs`、`heap_bytes` 和 `buffer_copies` 统计一次迭代中的分配和复制。不要把累计分配字节当进程驻留集。

```bash
blood bench --samples 15 --warmup-ms 300 --min-ms 145 --save "$OUT/after.json" -k bench_
blood bench --samples 21 --warmup-ms 450 --min-ms 240 --save "$OUT/final-micro.json" -k bench_
"$BLOODHAND_TEST_MCP" compare 15 "$OUT/compare.json"
"$BLOODHAND_TEST_MCP" local-cost 11 "$OUT/local-cost.json"
"$BLOODHAND_TEST_MCP" workers "$OUT/workers.json"
BLOOD_THREADS=20 "$BLOODHAND_TEST_MCP" workers-ready "$OUT/workers-ready.json"
```

- [流式和历史基准](../../src/interactive_perf_tests.blood)提供同一批 1,001 个 SSE 事件、1,000 条历史索引和包含 384 对工具消息的长会话。`trace_scan` 和 `trace_prefix` 在同一程序内分别不缓存和缓存前缀，交替更改最后一条消息。`trace_append_scan` 和 `trace_append_prefix` 在连续 16 次追加后重新从短序列开始。四项都保留完整记录逻辑，只计消息分段、比对和更新，不含完整请求的最终哈希、模型请求和磁盘写入。
- [控制器对照](../../bench/src/compare.blood)在同一批文件上逐次交替先后顺序，预热一次，验证条数和输出字节。网页分页请求额外检查最近 32 轮、568 条旧消息摘要和下一页游标。`local-cost` 的 Bash 是独立登录 shell，保留原启动脚本、环境和命令行为。CPU 仅记控制器，不含它启动的工具。
- [多进程对照](../../bench/src/worker_costs.blood)测 1、5、10 和 20 个等待标准输入的核心进程。另在两个 BloodHand 版本中对同一历史连续读取 12 次，每次检查全部 1,200 条消息的输出字节。`max_overlap` 是实测同时处在读取阶段的最多进程数。`wall_us` 从最早一组开始读取到最后一组完成。`workers` 允许启动错峰。`workers-ready` 等所有进程完成预热后用 `std.sync.Latch` 一起开始，记录 `start_spread_us` 并断言全部进程的计时窗口重叠。线程设置仅用于采样器，子进程保持应用默认值。这是独立控制器并发读取同一会话的测试，不向模型并发发起请求。工作集求和可能重复计算共享页。各进程完成读取后采样值之和不代表系统瞬时峰值。

同源码比较链接方式时，把 `BH_BEFORE` 临时指向 ThinLTO 成品，只改核心的链接模式。其余程序参数、资源和比较顺序相同。第一批测试和最后一次成品测试采用四类请求，最后补充的 `recent-32` 作为第五类请求独立核对。所有成品测量均不清空系统文件缓存。

```bash
blood build bloodhand.main --release --opt 3 --lto full -o "$OUT/full.exe"
BH_BEFORE="$BH_CANDIDATE" BH_CANDIDATE="$OUT/full.exe" "$BLOODHAND_TEST_MCP" compare 9 "$OUT/link-options.json"
```

## 浏览器和桌面

```bash
BH_CANDIDATE="$BH_BEFORE" BLOODHAND_ASSETS="$BASE/assets" "$BLOODHAND_TEST_MCP" browser-load "$TRIAL_HOME/edge-before"
"$BLOODHAND_TEST_MCP" browser-load "$TRIAL_HOME/edge-after"
"$BLOODHAND_TEST_MCP" browser "$TRIAL_HOME/regression"
"$BLOODHAND_TEST_MCP" terminal
"$BLOODHAND_TEST_MCP" mcp
for plan in bench/ui-3650ace.tsv bench/ui-layout-3650ace.tsv bench/ui-tools-3650ace.tsv bench/ui-images-3650ace.tsv; do
  "$BLOODHAND_TEST_MCP" ui-pair "$TRIAL_HOME/$(basename "$plan" .tsv)" "$(cygpath -am "$plan")"
done
```

[Edge 计时](../../bench/src/browser_load.blood)每次重建 1,000 个背景会话及一个 600 轮的目标会话。目标记录逐轮包含表格、代码和 Unicode。以 1440 × 900 打开 32 轮、加载到 64 和 96 轮。每档执行 17 次 `Input.insertText` 和 5 次侧栏收放，去掉各自第一次。每档检查正文控件数、输入框的完整值和窗口宽度。侧栏计时包含收放及实际 DOM 确认。输入计时从发出命令到浏览器确认，包含调试协议和调度开销，不能解读为显示器呈现一帧的时间。交换先后顺序，在另两个全新目录重跑。`ScriptDuration` 等是累计值，JS 堆、底层存储区和 DOM 计数是采样值，均不能代表整个应用内存。

体积对照另复制一份 `$OUT/assets`，在 `web/` 使用相同入口和目标，指定 `--opt s` 编译到副本中的 `app.wasm`。分别对体积版、速度版和上一版执行 `browser-load`，记录完整 `cost.json`。

在允许短暂打开测试窗口时分别执行下列两行。

```bash
BH_CANDIDATE="$BH_BEFORE" BLOODHAND_ASSETS="$BASE/assets" "$BLOODHAND_TEST_MCP" desktop-cost "$OUT/desktop-old.json"
"$BLOODHAND_TEST_MCP" desktop-cost "$OUT/desktop-new.json"
```

`desktop-cost` 启动带 `--probe` 的隔离桌面，等待真实 WebView2 就绪和拖放注册，随后自动退出。通过同目录中的 `bloodhand-desktop.exe` 打开客户端，所以两端都要同时切换可执行文件和资源。用独立配置的服务 PID 补充已脱离父进程的后台服务。工作集和专用字节报告启动到退出之间的采样最高值，短命进程可能错过采样。该测试会短暂显示桌面窗口。

## 真实模型任务

仅在已授权的本机 Magpie 路由可用时运行 `ui-live` 和下面的轮换。使用 `group/deepseek-v4.1-flash`、High。四道公开题各轮换三次，固定题面与起始文件，对所有尝试评分。[首轮方法](../performance-method-3650ace.md)说明题源、Windows 路径适配和各项交付判定。

```bash
"$BLOODHAND_TEST_MCP" ui-pair "$TRIAL_HOME/live-ui" "$(cygpath -am bench/ui-live-3650ace.tsv)"
"$BLOODHAND_TEST_MCP" handoff "$OUT/handoff.json"
"$BLOODHAND_TEST_MCP" prepare
"$BLOODHAND_TEST_MCP" rotation "$OUT/rotation.json"
"$BLOODHAND_TEST_MCP" rotation-summary "$OUT/rotation.json" "$OUT/distribution.json"
```

`remaining_ms` 是总耗时减去模型计时和累计工具计时的有符号差，含调度、磁盘、启动和计时范围差异。比较时保留慢样本和失败记录，分别报告耗时和交付质量。


## 生产循环回放

对**本次轮换**输出的 `rotation-…` 完整目录执行以下离线测试。`ROTATION_DIR` 取 `rotation` 打印的根目录，下一级为 `1`、`2`、`3`。保持目录位置和原始内容。起始消息、工具结果和提示会引用这些路径。为复现原题工具描述的用户名占位，回放子进程采用采集时相同的用户名环境。

```bash
(
  unset LOGNAME USER USERNAME LNAME
  export BLOODHAND_ASSETS="$(cygpath -am assets)"
  export BLOODHAND_ROTATION_INPUT="$(cygpath -aw "$ROTATION_DIR")"
  export BLOODHAND_ROTATION_REPORT="$OUT/replay.json"
  blood test --engine native -k 'bloodhand.replay the three FreeHand rotations' --timeout 150 --show-output
  test -s "$BLOODHAND_ROTATION_REPORT"
)
```

[RecordedLoop](../../src/loop_replay_tests.blood) 从官方首个请求取得已录制的初始输入。`answer_loop` 本身执行计量、调度、工具回传、持久化和结束判断。模型与 Bash 处于录制回放状态，测试不会再次执行这些命令。工具说明与参数、消息顺序、最终答复、可见摘要和 token 总量都参与校验。仅对齐提示中的隔离记录路径、JSON 对象成员顺序及计量行末尾的运行分钟数。测试还会主动改变一次调用 ID，要求比较器必须拒绝它。

[重建检查](../../src/loop_replay_tests.blood) 另行读取两版 BloodHand 的真实请求，用最终代码在临时目录生成全新追踪记录。逐项比对记录字段，只有写入时刻 `ts` 不参与。每个请求根据独立的内容表和增量链重建，正文必须逐字节相等。仅保存计数和布尔判定。测试目录里可能有提示词、命令、路径和模型输出，验证后清理。
