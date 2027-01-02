# 开发与验证

[安装和配置](README.md) · [使用手册](usage.md) · [贡献指南](../CONTRIBUTING.md)

## 从源码运行

使用 [Blood 0.0.26](https://github.com/anomalyco/blood/releases/tag/v0.0.26)、同版标准库和兼容的 C 工具链。编译器、源代码提交和各平台归档的 SHA-256 见[版本锁](../upstream.lock.json)。Windows 需要 Git Bash，默认桌面端还需要 WebView2 Runtime。可以通过 `BLOODHAND_BASH` 指定 Bash 的绝对路径。

先确保 `blood --version` 的版本正确。在项目根目录运行以下命令。首次编译会生成本地缓存，Web 和默认桌面入口按文件时间决定是否重建 `assets/app.wasm`。

```powershell
.\bloodhand.cmd --version
.\bloodhand.cmd doctor
.\bloodhand.cmd desktop
```

在 Bash 下，可以分别运行 `./bloodhand`、`./bloodhand web --no-open` 或 `./bloodhand desktop`。`./bloodhand build-web` 强制重建 WebAssembly。Windows 默认使用 O3 和 ThinLTO。快速调试可用 `BLOODHAND_BUILD=dev ./bloodhand desktop`。启动器按源码、依赖、编译模式和处理器目标在 `.local/bin/` 下隔离产物，已有任务可以继续使用原程序。

## 应用图标

网页与 Linux 使用 [B01 的 SVG](../assets/mark.svg)。Blood 0.0.26 的 `svg` 包尚不支持径向渐变，桌面开发资源中保留了用 Chromium 从该 SVG 导出的 [1024 × 1024 透明 PNG](../desktop/mark.png)。更新图形时，先替换 SVG，再用透明背景、1 倍缩放、1024 × 1024 的方形视口导出同稿 PNG。两者都不加底色或额外边距。

在仓库根目录运行 `blood run bloodhand.main -- upstream icons`。Blood 从母图生成两份内容相同的 Windows ICO 和 macOS 应用的 ICNS。桌面端直接使用 ICO 内的 64 像素 PNG 绘制角标。运行 `blood test --frozen --engine native -k 'bloodhand.workbench administration application icon' --timeout 120` 检查一致性。Windows 启动器根据两个图标的内容分别重建核心和桌面程序。

## 代码目录

| 目录 | 责任 |
| --- | --- |
| [src](../src/) | 核心循环、CLI、终端界面、本地服务和更新器 |
| [client](../client/) | 多个界面共享的状态与操作 |
| [web](../web/) | 编译为 WebAssembly 的浏览器和桌面界面 |
| [desktop](../desktop/) | 桌面窗口、系统集成和备用原生界面 |
| [assets](../assets/) | 提示词、界面资源、语言文件及平台桥接 |
| [bench](../bench/) | 双端验收、性能测量和上游审查工具 |
| [verification](../verification/) | 可复核的数据、报告和上游核对清单 |

第一方程序、测试和工具使用 Blood。平台接口、必要脚本和第三方资源的归属见[第三方声明](../THIRD_PARTY_NOTICES.md)。

## 本地检查

单元测试应离线执行。下列命令在 Bash 中运行。测试命令依次执行，避免同一工作区的并发测试互相替换。

```bash
blood check --all-errors
blood lint
blood run bloodhand.main -- --version
export BLOOD_NO_VERDICT_CACHE=1
blood test --engine native -k bloodhand. -k bloodhand_web. -k handui. -k trials. --timeout 120
(cd desktop && blood test --engine native -k bloodhand_desktop. --timeout 120)
```

## 可选集成测试

BloodHand 单端和与 FreeHand 的双端实测统一使用本机 Magpie 的 `group/deepseek-v4.1-flash`，`reasoning_effort` 设为 `low`。请在独立测试配置中指定这两个值，不要沿用日常配置。历史 High 数据仅用于复现原记录，不能直接与 Low 耗时比较。

下述检查需要单独的 `BLOODHAND_HOME` 和临时测试项目。真实模型会发起计费请求，也可能执行本地命令。只使用为验收准备的配置，不要提交生成的会话、凭据或访问网址。

设置 `BLOODHAND_TEST_ENGINE` 指向刚构建的核心程序，才能执行更新器回滚、控制进程、ACP 和 MCP 的子进程检查。原生客户端真实终端验收使用 `BH_DESK_TTY_ENGINE`，真实模型验收使用 `BH_DESK_TEST_CORE`。两种验收均需另设隔离的 `BLOODHAND_HOME` 和 `BH_DESK_TEST_CWD`，并为模型验收准备合计 75 的 `input.csv`。未指定时仅运行离线分支。

测试 MCP 标准输入输出及持久进程时，在 `bench/` 用 `blood build trials.main -o <测试程序路径>` 构建工具，设置 `BLOODHAND_TEST_MCP` 为该可执行文件的绝对路径。`serve-counter` 提供本机计数服务，`serve-redirects` 提供回环重定向检查。`serve-incomplete` 检查收到不完整响应时的等待和取消。服务均由测试启动。真实 TCP 连接、子进程、锁和磁盘读写均在本机完成。未设置程序路径时，这些检查可能提前返回，不能据此确认子进程行为。设置 `BLOOD_NO_VERDICT_CACHE=1` 可关闭测试结果复用。`BLOODHAND_SUMMARY_ROUNDS` 控制摘要回滚保留后续消息的重复轮数。

在独立工作目录运行 `bloodhand.cmd desktop --probe` 时，Windows 会检查 WebView2 宿主是否已解除 DWM 隐藏且位于显示器内。设置 `BLOODHAND_TRAY_PROBE=1` 后，程序会检查托盘图标、菜单回调、隐藏及最小化后的恢复，并依次设置角标 1、2 和 0。清零后，`WM_GETICON` 必须返回非零的原图标句柄。该检查会短时创建原生窗口。复测时还需对照同一任务栏按钮的实际画面，确认红色数字已消失。

Blood UI 在 Windows 上等到首个非空绘制帧才显示窗口，原生绘制层位于 WebView2 子窗口上方。因此宿主只在角落绘制一个几乎透明的点。验收时还需从桌面快捷方式打开并确认能看到、操作聊天页，避免原生背景覆盖网页。

`blood run trials.main -- continuation` 在独立的测试配置里生成含 `ROSE-314` 的多轮记录。只把该次试验产生的 `sessions/<会话>/log/outputs/compaction-*.json` 设为 `BLOODHAND_OVERFLOW_ARCHIVE`，再用 `blood test --engine native -k "bloodhand.summary overflow" --timeout 200 --show-output` 验收。此选项会将该归档交给本机 Magpie 的 `group/deepseek-v4.1-flash` Low，使用真实模型生成摘要并继续答题。不要指向私人会话。未设置时只检查是否应当压缩，不发请求。测试输入直接调用溢出恢复分支，不要求供应商真的拒绝超长请求。

在 `bench/` 分别运行 `blood run trials.main -- editor`、`editor-parallel`、`editor-interrupt` 和 `mcp`。前三项会请求真实模型。`BH_CANDIDATE` 指向核心，`TRIAL_HOME` 指向独立验收目录，`TB_ROOT` 指向题库，`BLOODHAND_ASSETS` 指向资源目录。前三项分别将运行目录打印到终端。将这三个目录依次设为 `BLOODHAND_EDITOR_SESSION`、`BLOODHAND_EDITOR_PAIR` 和 `BLOODHAND_EDITOR_CANCEL`，再跑第一组原生测试即可复核实际消息顺序和输出文件。原始记录可能包含命令、消息与私有路径，保存在本机。

在 `bench/` 运行 `blood run trials.main -- handoff <输出 JSON 路径>`，让两个框架各自用 Web 和命令行交替继续同一对话。设置 `BH_REFERENCE` 和 `BH_CANDIDATE` 等对照环境变量。将本轮 `handoff-…` 所在完整目录设为 `BLOODHAND_HANDOFF` 可在原生测试中复核两个会话。WSL 下可将 `BLOODHAND_WSL_FIXTURE` 设为测试专用的 Windows 挂载目录，覆盖盘符及 WSL 共享路径。

双端浏览器驱动和前五份固定操作清单的运行步骤见[双端验收](../verification/paired-3650ace.md#边界与复现)。另有 [关于页](../bench/ui-about-3650ace.tsv) 和 [Bash 转流式回复](../bench/ui-status-3650ace.tsv) 两份清单。后者与 [实时问答](../bench/ui-live-3650ace.tsv) 会发起真实请求，使用相同的 Low 配置。检查运行中的状态行时，同时核对行数、工具展开、正文顺序和最终状态。

本机对照结果与已知差异见[验收记录](../verification/README.md)。[核心循环对照](../verification/README.md#如何判断主循环是否对齐)单列模型输入、工具回传、续聊和结束条件。使用独立对照记录进行可选的在线建议测试时，需同时提供 `BLOODHAND_HANDOFF` 和 `BLOODHAND_LIVE_HINT=1`。

## 上游核对与重放

BloodHand 使用 [版本锁](../upstream.lock.json) 中 `reference.version` 的原值。核对并采用新的 FreeHand 版本时，同步更新锁文件顶层 `version`、`src/main.blood` 中的 `VERSION` 和工作区五份 `package.blood`。`blood test` 与 `bloodhand upstream check` 会检查这些值。Windows 核心与桌面宿主的文件版本来自各自的包清单。相同版本内的修复用 Git 提交和构建校验值区分。

在 `bench/` 运行 `blood run trials.main -- coverage <BloodHand 根目录> <输出 JSON 路径>` 可以重新生成[测试索引](../verification/coverage-022.json)。`FH_SOURCE` 指向已核对的 FreeHand 检出目录下的 `src`。工具读取[显式对应关系](../verification/test-links.json)，测试改名或删除会导致检查失败。先用 `bloodhand.cmd upstream check --source <FreeHand 检出目录>` 核对源码。索引里的关联仅说明各自测试涉及同一行为，不能换算为断言覆盖率。

本批最初未关联的 1,929 个定义保存在[审查清单](../verification/review-map.json)。在 `bench/` 用同一份 `FH_SOURCE` 运行 `blood run trials.main -- review <BloodHand 根目录> <输出 Markdown 路径>` 生成[逐项记录](../verification/review-3650ace.md)，核对上游定义、断言位置和本地文件。每次新增对应关系后都要重新运行两个检查。

两条命令会读取 `verification/*-514.json` 的六份复审记录。每个上游用例只能出现一次，只有带具名 Blood 测试的 `covered` 才计入新增关联。`partial`、`platform`、`gap` 和 `specific` 分别表示部分覆盖、待实机、明确差异和原版专属。详见[本轮验收记录](../verification/README.md)。

`bloodhand.cmd upstream check --remote` 核对上游 main、独立源码目录、文件清单、官方桥接和替换品牌名后的系统提示词。仅做源码检查时使用 `--source` 指定独立检出目录。移植和验证未完成前，`ported` 与 `verified` 保持为空。

对照程序运行在独立目录，使用上游原版解释器和依赖，双方独立保存配置、上下文和产物。任务取自 [Terminal-Bench legacy](https://github.com/harbor-framework/terminal-bench/tree/4e1e52fc6ce5f00ac0cfc5572e015a0d2c7aaf4e/legacy)，在 Windows 上将题目中的 `/app` 映射到任务目录。Blood 校验器检查初始文件、题面、规范化首请求和交付物。模型自行选择的命令、调用数和最终措辞可变。这是本机功能对照，不能直接当作官方排行榜成绩或性能结论。

## 前端逐像素对照

以 `upstream.lock.json` 锁定的 FreeHand 源码为参照。两端使用同一台机器、同一浏览器、相同的窗口尺寸、语言、主题、初始文件和输入。先核对页面上看见的文字、颜色、位置、尺寸，再核对鼠标按下、松开、悬停、焦点、键盘和异步刷新期间的行为。品牌名和标志保留 BloodHand 自身的资源。记录整页截图的差异，包括品牌区域。

在仓库根目录运行 `./bloodhand build-web`。将 `BH_CANDIDATE` 设为本次构建的核心程序，`BLOODHAND_ASSETS` 指向本仓库的 `assets`，`BLOODHAND_BASH` 指向 Bash，`BLOODHAND_BROWSER` 指向 Edge 或 Chromium。`BH_REFERENCE` 指向独立的 Python 解释器，`FH_SOURCE` 指向锁定源码的 `src`，`FH_LIB` 指向其依赖目录。使用绝对路径，给每次运行分配未使用的输出目录。以下命令在 `bench/` 下执行，`OUT` 为输出目录的绝对路径。

```bash
blood build trials.main --frozen -o "$OUT/trials"
"$OUT/trials" ui-pair "$OUT/sidebar" "$PWD/ui-sidebar-3650ace.tsv"
"$OUT/trials" ui-pair "$OUT/controls" "$PWD/ui-controls-3650ace.tsv"
"$OUT/trials" ui-pair "$OUT/layout" "$PWD/ui-layout-3650ace.tsv"
"$OUT/trials" ui-pair "$OUT/primary" "$PWD/ui-3650ace.tsv"
"$OUT/trials" browser "$OUT/browser"
```

Windows 下使用 `trials.exe`。测试程序在独立的项目和配置目录创建固定会话，页面对照无需调用模型。`exact` 从浏览器整帧裁剪控件，逐通道比较 RGBA，并核对四舍五入到 CSS 像素的左、上、宽、高。任意位置、尺寸或像素不同都会使该组失败。`hold` 会在按钮上半部按住 160 毫秒，松开前再次读取按钮位置。单端 `browser` 场景包含启用动效时的归档撤销回归。`snap` 和 `box` 在 `pixels.tsv` 和 `geometry.tsv` 中报告整页与布局差异。`different_pixels` 是有任一通道不同的像素数，`delta_above_24` 只用于与历史报告对照。整页快照和交互通过不能单独证明所有画面一致。
