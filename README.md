# BloodHand

独立的 Blood 智能体运行环境，当前为开发版。行为参照 [FreeHand 0.2.2 Preview](https://github.com/microsoft/FreeHand/tree/3650ace04a9d71e786bea5e60e77171f7be65fb5)。程序运行不需要 FreeHand。默认数据目录为 `~/.bloodhand`，可通过 `BLOODHAND_HOME` 指定独立目录。

## 本机使用

Windows 双击 BloodHand 快捷方式或执行 `bloodhand.cmd desktop`。关闭窗口会隐藏至托盘。使用 Ctrl+Q、托盘的“完全退出 BloodHand”或设置里的“关于”退出。任务运行时会提示等待。在桌面中拖入文件可添加附件，按住 Shift 拖入可插入可编辑路径。图片预览支持 Ctrl+C 和 Ctrl+S。

[0.2.2 功能验收](verification/closure-3650ace.md)记录本轮范围、20 条用户流程、可复现结果及例外。前一阶段的操作证据见 [版本对照](verification/rebase-3650ace.md)。

本机最新界面包位于 `dist/BloodHand-Windows-x64-3650ace-paired.zip`，解压后双击 `Start BloodHand.cmd`。该包只在本地生成。详见 [性能结果](verification/performance-3650ace.md)、[Blood 实践与 lint 处置](verification/blood-optimization-3650ace.md) 和 [复现方法](verification/performance-method-3650ace.md)。

[双端验收报告](verification/paired-3650ace.md)记录了 20 条用户流程的范围、复验方法和例外。[并排截图](verification/paired-3650ace/index.html)保留 FreeHand 和 BloodHand 的原始画面。

浏览器可用后退和前进切换会话。刷新时当前地址中的会话优先。任务运行时按 Esc 可停止，打开了搜索、菜单或工作台时先关闭上层界面。桌面遇到繁忙的旧服务会等任务结束再切换，请先保存文件编辑并结束内置终端。

[前端交互验收](verification/rebase-3650ace.md#真实操作范围)记录了真实浏览器和 Windows 桌面操作。新建会话时顶部三点暂不可用，打开已有会话后可在这里重命名、归档、查看上下文和导出。Ctrl+K 可以查找会话、项目与操作。

[活动与对话交互回归](verification/flows-3650ace.md)包含可直接运行的 Blood 浏览器验收程序。Alt+4 或侧栏“活动”打开右侧任务卡片，点击“全部标为已查看”后可撤销。桌面端 Ctrl+F 使用对话查找。浏览器中已完整加载的对话默认走原生查找，历史未加载完或应用内查找已打开时走对话查找。应用查找可扩展到执行过程，Ctrl+G 和 Ctrl+Shift+G 在匹配项间跳转。上翻历史时输入框上方显示“回到最新”。

[聊天消息和 Windows 提醒](verification/replies-3650ace.md)记录了消息操作和通知实测。每条已完成回复下方可复制或从该轮分叉，显示的是本地时间。点击标题或按 F2 编辑，Esc 取消，Enter 或失焦保存。会话菜单的“更多操作”显示上下文用量。任务栏提醒在回到窗口时清除，手动标记未读的会话仍需打开或标为已查看。

[新建会话和右侧工作台](verification/workbench-3650ace.md)记录了侧栏和工作台实测。无项目、无会话时右上角只有侧栏开关可用。选定项目后可用工作区总览，进入会话后可用会话菜单。Ctrl+Alt+B 切换工作台，拖动分隔线调宽，双击恢复自适应宽度。也可聚焦分隔线，用左右方向键微调，Home 和 End 调到当前窗口允许的最小和最大宽度。

Windows 已配置开发工具链时，可以打开桌面快捷方式，也可以从项目目录运行以下命令。

在“设置 → 技能”中可导入 Markdown 文件。保存前检查技能名称、正文和覆盖目标，共享和项目技能按来源只读展示。“设置 → MCP 服务”接受本地命令或 HTTP(S) 地址。终端可拖动上沿改变高度，按 Ctrl+J 收起或恢复。“设置 → 关于”可保存和导出当前草稿，下载文件中包含这条草稿的正文和附件。

默认桌面窗口调用本机核心的 `web --background`，启动或复用当前配置目录的服务，加载与浏览器相同的 HTML、CSS 和 Blood WASM。Windows 使用系统 WebView2 Runtime，窗口的浏览器数据保存在 `BLOODHAND_HOME/webview2`。Linux 和 macOS 使用 Chromium 系浏览器的独立应用窗口，临时浏览器资料在退出后清理。没有相应运行环境时，可用 `desktop --native` 显式启动备用原生界面。

```console
bloodhand.cmd doctor
bloodhand.cmd desktop
bloodhand.cmd web --no-open
bloodhand.cmd
bloodhand.cmd --help
```

使用 Git Bash 时，入口是 `./bloodhand`。启动器使用 Blood 0.0.26 和对应标准库，原生编译需要兼容的 C 工具链。Web 和默认桌面入口检查源文件时间并按需生成 `assets/app.wasm`。Windows 使用 Git Bash，可通过 `BLOODHAND_BASH` 指定路径。Web 仅监听回环地址，请保管好带访问令牌的本地链接。

Windows 源码入口默认编译 O3 和 ThinLTO 的优化程序。初次链接需要较长时间。快速调试可运行 `BLOODHAND_BUILD=dev ./bloodhand desktop`，恢复默认时移除这个环境变量。启动器按源码、依赖清单、编译模式和处理器目标分别缓存核心与桌面程序，目录为 `.local/bin/<摘要>/`。这样后台服务运行期间仍能打开 CLI。源码改变后，新版本写到另一目录，已有任务可以继续使用原来的程序。

空配置可执行 `bloodhand.cmd setup magpie`，连接本机 `127.0.0.1:3425/v1` 的 `group/deepseek-v4.1-flash`，推理等级为 High。该命令不会覆盖已有配置。模型调用和 Bash 命令都是真实操作。选择不信任项目可避免加载项目指令，不能隔离命令执行权限。

- 交互终端可用 `/login` 选择登录方式，用 `/logout` 选择要退出的账号或移除的密钥。提交时缺少凭据，消息会留在输入框。登录后再按 Enter 才会发送。已有消息的会话保留原连接。
- `bloodhand.cmd check --model group/deepseek-v4.1-flash --effort high` 会向当前配置的服务发送真实请求，检查流式响应、Bash 和工具结果回传。它会创建并移除独立的诊断目录。
- `bloodhand.cmd models --sync` 刷新模型目录。交互终端、Web 和桌面控制器可后台刷新，成功后一天、失败后一小时内不重复刷新。默认来源为 `https://models.dev/api.json`，配置 `"model_catalog_url": null` 可关闭。
- `bloodhand.cmd stats --by-model --days 7 --json` 按模型汇总用量，读取 BloodHand 会话和当前用户目录内 Codex、Claude Code 的本地记录。统计在本机完成。缺价格的项目单独标记。
- `bloodhand.cmd gc --dry-run` 可预览待清理项目。托管安装可用 `bloodhand.cmd update --check` 和 `bloodhand.cmd update --rollback`。
- 在备用原生界面“设置 → 更新与本地服务”中可检查更新和重启控制器。有运行中任务或终端时不能主动重启。异常断线后会尝试重新连接一次，未确认的发送操作请先核对历史。
- Windows 通知区域图标就绪后，关闭窗口会隐藏到托盘。可从托盘恢复或选择“完全退出 BloodHand”。同一配置目录重复启动会唤回原窗口。默认桌面端在有内置终端时会询问是否同时关闭这些终端，选择“否”会保留终端和窗口。有运行中的任务时会阻止退出。
- Windows 默认窗口支持系统文件选择、拖入文件和从剪贴板读取图片或文件。按住 Shift 拖入可把文件路径直接插入输入框。文档缩略图只从系统缓存读取，未命中时显示文件图标。
- 桌面设置中的本地服务重启需要确认。任务运行中会阻止重启，有待保存的草稿时先保存。网页独立打开时不提供系统窗口操作。
- `bloodhand.cmd web --json` 输出一行包含地址和版本的 JSON。`web --background` 启动或复用后台服务，默认空闲 600 秒自动退出。地址中的票据只可用一次，重开时重新运行该命令。换版时有任务的服务会返回 `stale`，保留原进程。

- 运行时发送补充消息会尽快交给模型，排队消息按顺序各自开始一轮，分别记录快照。停止后尚未交付的内容回到草稿。终端输入框为空时按 ↑ 可取回最后一条尚未送达的消息。F2 进入或离开答题区，Tab 和 Shift+Tab 切换题目，Esc 回到原草稿，F3 跳过该组问题。
- Web 输入框的“＋”可以上传文本或图片，也可以选“引用本机文件路径”，将原路径作为附件发送或插入可编辑文字。浏览器文件选择器隐藏真实路径，Office 文档请用路径引用或备用原生界面的系统选择器。该界面的“插入可编辑路径”会为含空格的路径加引号。
- 在 Web 模型选择器中，点击星标或按 Ctrl+D 收藏当前行。收藏按连接保存。回复中的图片可点开预览，按加减号缩放、方向键切图或平移，Esc 关闭预览。
- Web 使用浏览器原生 MathML 显示支持的公式，无法处理时显示原文。普通公网站点的图标会向 Google 图标服务请求域名，省略页面路径、查询参数和来源。数值地址、已识别的私有域名和内置代码托管站点使用本地图标。
- 成功完成交互后，未命名的会话默认会在后台请求标题。标题请求使用当前模型和上游指定的 Low，不会改动主对话的思考等级，也不计入主对话用量。可在全局配置中用 `"session_titles": "off"` 关闭。
- 在终端输入 `@` 查找文件，用 `/add-dir` 或 `/remove-dir` 修改当前项目的搜索范围。输入框中的 `/` 可补全技能。正文中按 Enter 接受技能后仍可继续编辑。代码块中不提示技能。
- 终端发送时会查找文字中提到的本机图片。带空格的路径可以加引号或用反斜杠转义。一次最多 8 张。单独粘贴图片路径会先保存图片内容，发送时再按模型预算处理。命令输出默认按操作汇总，Ctrl+O 可切换完整记录。
- 对已信任项目，首次打开时可预读私有 Git 索引，发送前会重新检查工作区。每轮开始和结束总共最多读取 100 MiB 的文件内容，单个文件上限为 10 MiB。磁盘余量不足 712 MiB、预算超限或首条命令等不到快照时，本轮可能无法撤销。执行前请留意提示。
- 每个会话最多保留最近 100 个文件检查点，最近一次记录距今超过 30 天时过期。下载临时文件和超限文件不在恢复范围内。内层 Git 仓库只有提交编号，不能用外层快照恢复其内容。批量回退被保护规则阻止时，可以单独恢复无关文件。
- `!命令` 在本地执行，输出作为用户上下文共享。`!!命令` 只在本地显示输出。集成终端独立于聊天草稿。
- `/context` 可检查会话记录和提示词。`/diff` 查看变更。终端空输入时连按两次 Esc 或输入 `/rewind`，选择要回到的消息。默认选中最近一条。可以只恢复对话、只恢复文件，或一起恢复。预览后若有新的修改，需重新选择。输入框有文字时连按两次 Esc 清空输入，↑ 可取回。
- 选择模型时优先使用当前连接保存的列表。设置里的连接检查和 `bloodhand.cmd models` 会查询服务本身，模型列表读超时为 5 秒。空列表不会用内置模型补齐。订阅令牌刷新单独保留 60 秒超时。
- 下一条消息建议默认关闭。启用后会单独发送最近的对话文本，可能增加费用。接受建议只会填入草稿。
- 侧栏的“活动”可筛选运行中、失败和待查看的会话。批量标为已查看后可以撤销。手动标为未读的会话在重新打开前会保留提醒。
- 备用原生界面用 Ctrl+F 查找当前对话，Ctrl+G 和 Ctrl+Shift+G 切换结果。Alt+1 到 Alt+5 依次打开文件、Git 状态、终端、活动、服务健康。Ctrl+B 折叠侧栏。打开“设置 → 快捷键”可改键或恢复默认，录入时按 Esc 取消。
- 备用原生界面直接阅读 HTML 静态正文，不运行脚本。PDF 可翻页、提取文字和复制正文。若系统能找到 `pdftoppm` 或设置了可信的 `BLOODHAND_PDFTOPPM` 绝对路径，可切换原页和文字、缩放原页。未安装时仍可使用文字模式，扫描件和特殊字体可能没有可提取的文字。
- 需要完整布局时可手动选择浏览器预览。预览链接仅限本机使用，5 分钟后或关闭桌面客户端后失效。HTML 可加载同目录下允许的静态资源，预览链接请勿外发。

## 开发与验证

`src/` 实现核心、CLI、TUI、本地服务和更新器。`client/` 共享界面逻辑，`desktop/` 负责系统窗口、托盘和备用原生界面，`web/` 编译为桌面和浏览器共用的 WASM，`bench/` 实现对照测试。官方平台桥接、声明式资源和必要启动脚本之外，第一方逻辑均使用 Blood。详见 [依赖锁定](upstream.lock.json) 和 [许可说明](THIRD_PARTY_NOTICES.md)。

```console
blood check --all-errors
blood lint
blood run bloodhand.main -- --version
blood test --engine native -k bloodhand. -k bloodhand_web. -k handui. -k trials. --timeout 120
blood test --engine native -k bloodhand_desktop. --timeout 120
```

设置 `BLOODHAND_TEST_ENGINE` 指向刚构建的核心程序，才能执行更新器回滚、控制进程、ACP 和 MCP 的子进程检查。原生客户端真实终端验收使用 `BH_DESK_TTY_ENGINE`，真实模型验收使用 `BH_DESK_TEST_CORE`。两种验收均需另设隔离的 `BLOODHAND_HOME` 和 `BH_DESK_TEST_CWD`，并为模型验收准备合计 75 的 `input.csv`。未指定时仅运行离线分支。

测试 MCP 标准输入输出及持久进程时，在 `bench/` 用 `blood build trials.main -o <测试程序路径>` 构建工具，设置 `BLOODHAND_TEST_MCP` 为该可执行文件的绝对路径。`serve-counter` 提供本机计数服务，`serve-redirects` 提供回环重定向检查。`serve-incomplete` 检查收到不完整响应时的等待和取消。服务均由测试启动。真实 TCP 连接、子进程、锁和磁盘读写均在本机完成。未设置程序路径时，这些检查可能提前返回，不能据此确认子进程行为。设置 `BLOOD_NO_VERDICT_CACHE=1` 可关闭测试结果复用。`BLOODHAND_SUMMARY_ROUNDS` 控制摘要回滚保留后续消息的重复轮数。

在独立工作目录运行 `bloodhand.cmd desktop --probe` 时，Windows 会检查 WebView2 宿主是否已解除 DWM 隐藏且位于显示器内。设 `BLOODHAND_TRAY_PROBE=1` 还会检查托盘是否加载了快捷方式同款图标、隐藏和最小化后能否恢复，以及菜单回调。该检查会短时创建原生窗口。

Blood UI 在 Windows 上等到首个非空绘制帧才显示窗口，原生绘制层位于 WebView2 子窗口上方。因此宿主只在角落绘制一个几乎透明的点。验收时还需从桌面快捷方式打开并确认能看到、操作聊天页，避免原生背景覆盖网页。

`blood run trials.main -- continuation` 在独立的测试配置里生成含 `ROSE-314` 的多轮记录。只把该次试验产生的 `sessions/<会话>/log/outputs/compaction-*.json` 设为 `BLOODHAND_OVERFLOW_ARCHIVE`，再用 `blood test --engine native -k "bloodhand.summary overflow" --timeout 200 --show-output` 验收。此选项会将该归档交给本机 Magpie 的 `group/deepseek-v4.1-flash` High，使用真实模型生成摘要并继续答题。不要指向私人会话。未设置时只检查是否应当压缩，不发请求。测试输入直接调用溢出恢复分支，不要求供应商真的拒绝超长请求。

在 `bench/` 分别运行 `blood run trials.main -- editor`、`editor-parallel`、`editor-interrupt` 和 `mcp`。前三项会请求真实模型。`BH_CANDIDATE` 指向核心，`TRIAL_HOME` 指向独立验收目录，`TB_ROOT` 指向题库，`BLOODHAND_ASSETS` 指向资源目录。前三项分别将运行目录打印到终端。将这三个目录依次设为 `BLOODHAND_EDITOR_SESSION`、`BLOODHAND_EDITOR_PAIR` 和 `BLOODHAND_EDITOR_CANCEL`，再跑第一组原生测试即可复核实际消息顺序和输出文件。原始记录可能包含命令、消息与私有路径，保存在本机。

在 `bench/` 运行 `blood run trials.main -- handoff <输出 JSON 路径>`，让两个框架各自用 Web 和命令行交替继续同一对话。设置 `BH_REFERENCE` 和 `BH_CANDIDATE` 等对照环境变量。将本轮 `handoff-…` 所在完整目录设为 `BLOODHAND_HANDOFF` 可在原生测试中复核两个会话。WSL 下可将 `BLOODHAND_WSL_FIXTURE` 设为测试专用的 Windows 挂载目录，覆盖盘符及 WSL 共享路径。

本机对照结果与已知差异见[验收记录](verification/README.md)。[核心循环对照](verification/README.md#如何判断主循环是否对齐)单列模型输入、工具回传、续聊和结束条件。使用独立对照记录进行可选的在线建议测试时，需同时提供 `BLOODHAND_HANDOFF` 和 `BLOODHAND_LIVE_HINT=1`。

在 `bench/` 运行 `blood run trials.main -- coverage <BloodHand 根目录> <输出 JSON 路径>` 可以重新生成[测试索引](verification/coverage-022.json)。`FH_SOURCE` 指向已核对的 FreeHand 检出目录下的 `src`。工具读取[显式对应关系](verification/test-links.json)，测试改名或删除会导致检查失败。先用 `bloodhand.cmd upstream check --source <FreeHand 检出目录>` 核对源码。索引里的关联仅说明各自测试涉及同一行为，不能换算为断言覆盖率。

本批最初未关联的 1,929 个定义保存在[审查清单](verification/review-map.json)。在 `bench/` 用同一份 `FH_SOURCE` 运行 `blood run trials.main -- review <BloodHand 根目录> <输出 Markdown 路径>` 生成[逐项记录](verification/review-3650ace.md)，核对上游定义、断言位置和本地文件。每次新增对应关系后都要重新运行两个检查。

两条命令会读取 `verification/*-514.json` 的六份复审记录。每个上游用例只能出现一次，只有带具名 Blood 测试的 `covered` 才计入新增关联。`partial`、`platform`、`gap` 和 `specific` 分别表示部分覆盖、待实机、明确差异和原版专属。详见[本轮验收记录](verification/README.md)。

`bloodhand.cmd upstream check --remote` 核对上游 main、独立源码目录、文件清单、官方桥接和替换品牌名后的系统提示词。仅做源码检查时使用 `--source` 指定独立检出目录。移植和验证未完成前，`ported` 与 `verified` 保持为空。

对照程序运行在独立目录，使用上游原版解释器和依赖，双方独立保存配置、上下文和产物。任务取自 [Terminal-Bench legacy](https://github.com/harbor-framework/terminal-bench/tree/4e1e52fc6ce5f00ac0cfc5572e015a0d2c7aaf4e/legacy)，在 Windows 上将题目中的 `/app` 映射到任务目录。Blood 校验器检查初始文件、题面、规范化首请求和交付物。模型自行选择的命令、调用数和最终措辞可变。这是本机功能对照，不能直接当作官方排行榜成绩或性能结论。
