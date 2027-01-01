# FreeHand 0.2.2 与 BloodHand 的界面对照

[查看双端原图](paired-3650ace/index.html) · [检查摘要和构建指纹](paired-3650ace/result.json) · [原有 14 组回归](paired-3650ace/original.json)

## 验收范围

UI-1 至 UI-5 固定在 [FreeHand 0.2.2 Preview](https://github.com/microsoft/FreeHand/tree/3650ace04a9d71e786bea5e60e77171f7be65fb5) 和 Blood 0.0.26。行为清单沿用原来的 [E01–E20](closure-3650ace.md)。平台为 Windows 11、Edge 和 WebView2。两个浏览器配置、程序数据目录、项目、端口分别隔离。复用相同的合成历史、文件、模型入口和操作。参考版本只在开发验收中运行，程序与分发包独立。

本轮清点了这二十条流程内的可见入口、关联菜单、快捷键、状态与落盘结果。下表标出主证据。已验证且本轮未改动的路径保留原记录，不把以往的验收算作本轮新执行的双端操作。

| 流程 | 参考行为和检查重点 | 验证依据 |
| --- | --- | --- |
| E01 首次启动、连接和信任 | 已指定本机 Magpie，打开初始项目，发送第一条消息。空配置向导、创建连接和重新信任复用原记录 | [主流程](../bench/ui-3650ace.tsv) · [实况](../bench/ui-live-3650ace.tsv) · [首次配置](closure-3650ace.md) |
| E02 新建会话、无项目与恢复 | 没有会话时三点禁用，工作台可打开。已有项目能恢复历史。无项目文件隔离复用原记录 | [布局矩阵](../bench/ui-layout-3650ace.tsv) · [导航](../web/src/navigation.blood) |
| E03 导航、刷新、多窗口 | 写入中文草稿，刷新后核对原值、标题和两组时间。前进后退和双窗口同步沿用专项记录 | [浏览器历史](../web/src/browser_history_tests.blood) · [跨窗口](closure-3650ace.md) |
| E04 侧栏与活动 | 从侧栏进入活动，查看全部后打开会话。未读、已读、撤销、角标消失另有重放。项目隐藏、恢复、置顶和归档沿用原实测 | [主流程](paired-3650ace/primary/passed.json) · [活动](../web/src/activity_tests.blood) |
| E05 查找与时间线 | 短历史 Ctrl+F 使用浏览器查找，桌面、查找栏已打开及未载完整历史使用应用查找。Ctrl+K、两轮消息导航、范围切换与命令命中 | [快捷键断言](../web/src/settings_keys_tests.blood) · [原回归](../bench/src/browser_scenarios.blood) |
| E06 菜单、焦点 | 点标题菜单核对项目数，Esc 后直接按 Ctrl+K，焦点返回后也能触发快捷键。嵌套菜单和右键另有原记录 | [菜单按键](../web/src/page_typing_tests.blood) · [工作台](workbench-3650ace.md) |
| E07 输入、草稿、快捷键 | 跨菜单、文件、设置、刷新和上传检查中文原文。输入法组合事件和换行沿用原专项 | [输入](../web/src/input_flow_tests.blood) · [快捷键](../web/src/settings_keys.blood) |
| E08 排队、撤回、停止、重试 | 真实发送，运行中 Ctrl+Enter 排队，撤回到输入框，Esc 停止，原文保留。失败重试和刷新沿用拒绝连接专项 | [真实操作](paired-3650ace/live/passed.json) · [重试](closure-3650ace.md) |
| E09 消息、工具、滚动 | 核对复制、分支、时间、代码换行、折叠过程和消息顺序。缩短视口时检查末条操作与输入框的位置，上翻后保持阅读位置 | [回复测试](../web/src/message_footer_tests.blood) · [滚动断言](../bench/src/browser_driver.blood) |
| E10 主动提问 | 真实二选一，未选时提交禁用，选中后提交。提问前出现说明也只能给最后回答加操作栏 | [真实脚本](../bench/ui-live-3650ace.tsv) · [已完成回复](../web/src/message_footer.blood) |
| E11 附件 | 两端导入临时 Markdown，检查附件和草稿，移除后草稿不变。BloodHand 在上传表单中确认，FreeHand 直接使用文件框。粘贴、资源管理器拖入、Shift 路径沿用原实测 | [驱动](../bench/src/browser_pair.blood) · [附件专项](workbench-3650ace.md) |
| E12 图片 | 两张大小不同的 PNG，分别检查原图、放大、切图尺寸、窄屏控件、键盘和下载结果。剪贴板与原生另存为复用桌面实测 | [图片脚本](../bench/ui-images-3650ace.tsv) · [下载像素断言](paired-3650ace/images/observed.tsv) |
| E13 文件工作台 | 切换到文件页，筛选、打开文件、进入文档标签。编辑内容的关闭和后退保护复用现有专项 | [文档](../web/src/document_tabs.blood) · [工作台](workbench-3650ace.md) |
| E14 预览 | Markdown 代码块和文件分别切换源码与预览，重复点击选中项保持原视图。HTML、PDF、相对图片使用已有证据 | [Markdown 测试](../web/src/work_markdown_tests.blood) · [预览](workbench-3650ace.md) |
| E15 Git | 在临时仓库填写提交说明，切换预览再回来逐字核对。提交、撤销和批量暂存复用专项，不操作用户仓库 | [Git](../web/src/git_panel.blood) · [操作记录](closure-3650ace.md) |
| E16 终端、脚本 | Ctrl+J 打开，鼠标上拖 70 像素，新增标签，关闭非当前标签，清屏、隐藏并核对聊天草稿。尺寸请求另有断言，项目脚本沿用原记录 | [几何实测](paired-3650ace/primary/geometry.tsv) · [终端测试](../web/src/panel_size_tests.blood) |
| E17 模型与思考 | 打开选择器、等待多条模型出现、搜索并取消。缓存复用与跨连接隔离有独立断言。真实路线为 DeepSeek V4.1 Flash，High | [模型测试](../web/src/workbench_tests.blood) · [主流程](../bench/ui-3650ace.tsv) |
| E18 设置 | 11 个页面、明暗主题、密度和 10 个可编辑快捷键。技能导入后确认、读取磁盘文本。MCP 写入回环地址与请求头，直接读取保存结果，未调用工具。各语言切换沿用原记录 | [设置脚本](../bench/ui-tools-3650ace.tsv) · [设置测试](../web/src/settings_tools_tests.blood) |
| E19 导出、下载、回收 | 通过关于页下载并解析当前草稿，检查正文、文件、图片。打开回收站。其他会话导出、撤销和恢复沿用专项 | [下载](../web/src/settings_about.blood) · [下载与恢复](closure-3650ace.md) |
| E20 Windows | 实际桌面快捷方式与 WebView2。原生系统通知、托盘、任务栏和升级复用同宿主实测，有桌面回归覆盖 | [实机摘录](paired-3650ace/desktop.json) · [通知与角标](replies-3650ace.md) · [桌面更新](closure-3650ace.md) |

## UI-1 控件索引和 UI-2 状态规则

清点入口以[官方固定控件](https://github.com/microsoft/FreeHand/blob/3650ace04a9d71e786bea5e60e77171f7be65fb5/src/freehand/web/index.html)为起点，动态控件追到 `app.js`、`md.js`、`panels.js` 和 `workbench.js`。下表按入口归并关联控件。每份操作清单的第三、四列分别定位参考端和候选端，定位相同时省略第四列。

| 入口和关联控件 | 状态与动作 | Blood 实现 |
| --- | --- | --- |
| 侧栏 `hide-side`、`new`、`quick`、`inbox`、`find` 和 `history-*` | 展开与收起、按项目新建、无项目新建、置顶、筛选、从历史返回、未读计数与活动抽屉。右键和菜单使用目标会话 | [侧栏](../web/src/landing_sidebar.blood) · [快速跳转](../web/src/quick_switch.blood) · [活动](../web/src/activity.blood) |
| `new-conversation`、`add-project`、`settings`、`service` | 项目选择、信任请求、连接状态、通用设置、用量页 | [入口](../web/src/ui.blood) · [项目](../web/src/project_picker.blood) · [用量](../web/src/settings_usage.blood) |
| 顶栏 `menu`、`crumb`、`title`、`more` 及工作台入口 | 空会话、仅项目、已有会话三种状态。F2、回车、失焦、取消及菜单弹层焦点处理 | [标题](../web/src/message_footer.blood) · [会话菜单](../web/src/session_menu.blood) · [焦点](../web/src/popup.blood) |
| `findtext`、`findcount`、`findprev`、`findnext`、`findscope`、`findclose`、`findwork` | 历史载入、范围切换、跨格式和执行过程命中、上一个、下一个、关闭 | [查找](../web/src/find_bar.blood) · [阅读状态](../web/src/reading.blood) |
| `log`、`announce`、`latest`、`outbox`、`notice`、`popup`、`questions` | 正文、工具记录、代码块、图片、分支、复制、回退、提问、排队、提示、时间线和跟随 | [消息流](../web/src/transcript.blood) · [问答](../web/src/input_question.blood) · [时间线](../web/src/timeline.blood) |
| `composer`、`input`、`next-question`、`thumbs`、`attach`、`file`、`model`、`send`、`hint` | 发送、停止、插入、快捷键、草稿、上传、图片展示、模型切换和选择器异步刷新 | [输入](../web/src/ui.blood) · [图片](../web/src/picture_view.blood) · [模型](../web/src/favorites.blood) |
| `drawer`、`drawer-tools`、`drawer-body`、`drawer-close`、终端、项目脚本 | 侧栏、任务列表、文件、预览、Git、分支、会话上下文及内置终端。未保存保护、调整尺寸、关闭后恢复焦点 | [工作台](../web/src/workbench.blood) · [面板](../web/src/panels.blood) · [终端](../web/src/terminal.blood) |
| `dialog`、`scrim`、`toasts`、弹窗和系统宿主 | 11 个设置页、输入校验、请求回执、撤销、桌面更新与完全退出 | [设置](../web/src/settings_layout.blood) · [技能与 MCP](../web/src/settings_tools.blood) · [关于](../web/src/settings_about.blood) · [桌面桥接](../web/src/window_bridge.blood) |

可配置按键为 Ctrl+N、Ctrl+K、Ctrl+逗号、Ctrl+B、Alt+1、Alt+2、Ctrl+J、Alt+4、Alt+5 和 Ctrl+Alt+B。浏览器的 Ctrl+Shift+O 也可新建。Ctrl+F、F2、Esc、Enter、Shift+Enter、Ctrl+Enter 等按当前输入、弹窗及任务状态处理。参见[键盘路由](../web/src/settings_keys.blood)。

## UI-3 双端验证与 UI-4 视觉对照

- [驱动](../bench/src/browser_driver.blood)用浏览器调试协议进行真实鼠标、键盘、文件选择、DOM 及辅助功能树检查。[双端执行器](../bench/src/browser_pair.blood)先运行独立参考服务再运行候选服务。每份 TSV 固定同一操作和预期，只有定位符不同。输出清单哈希、两端通过分组、辅助功能名称与角色、各关键元素的坐标和大小、同一视口的屏幕截图。
- 两端各 435 行操作，含输入、等待、截图、检查、分组结束等指令。五组脚本共 24 个通过分组，含主路径 11 组、真实模型 2 组、设置持久化 2 组、图片 1 组、尺寸主题 8 组。另跑原有 14 组 BloodHand 浏览器回归。两套分组有交集，不能相加为功能数。
- 桌面 1440 × 900，小桌面 1024 × 720，窄屏 390 × 720 与 320 × 720。八种组合专门检查新建会话与空工作台。其他流程在代表性窗口或有针对性的窄屏下执行。
- 每组对照逐像素比较，单通道差值大于 24 记为变化。位置和尺寸以 CSS 像素取整，表中差值为 BloodHand 减 FreeHand。文字、标识、系统时间、会话目录和模型自主生成的内容均未遮盖。差异值用于定位问题。行为断言、目标可操作、缩放尺寸和实际保存结果单独判定。

### 测量结果

共 49 对原图和 82 组控件边界，其中 52 组的横纵位置和宽高四个数值完全相同，56 组的四项偏差都不超过 2 个 CSS 像素。坐标不同的控件包括窄屏发送和模型选择、提问选项以及工作台中的空状态按钮。以下按“宽 × 高”列出代表性数据。

| 场景 | FreeHand | BloodHand |
| --- | --- | --- |
| 1440 宽新建页输入区 | 760 × 94 | 760 × 94 |
| 模型选择弹窗 | 412 × 510 | 412 × 510 |
| 活动卡片 | 568 × 90 | 568 × 90 |
| 设置窗口 | 1120 × 800 | 1120 × 800 |
| 终端拖动前后 | 199 → 269 高 | 197 → 267 高 |
| 390 宽图片工具栏 | 358 × 32 | 358 × 32 |

[主场景几何数据](paired-3650ace/primary/geometry.tsv) · [组合尺寸测量](paired-3650ace/layout/geometry.tsv) · [问答实测](paired-3650ace/live/geometry.tsv) · [技能和 MCP 回读](paired-3650ace/tools/observed.tsv)

## 本轮关键发现

| 现象 | 处理与依据 |
| --- | --- |
| 下载的 PNG 正确，画面显示 55 × 22 占位图 | 官方 BloodWeb 会拒绝普通 `src` 的数据网址。对上传图片使用仅允许指定光栅格式与 Base64 字符的单一候选地址，历史继续使用本机资源路径。测试明确要求 480 × 270、放大后 600 × 338、切图后 260 × 320，下载当前图逐像素相同。见[光栅来源](../web/src/raster_view.blood)和[尺寸记录](paired-3650ace/images/geometry.tsv)。 |
| 提问前的一句说明也出现分支、复制与时间 | 真实模型一次先说说明、再提问，触发了同一轮两个操作栏。根据[官方分组](https://github.com/microsoft/FreeHand/blob/3650ace04a9d71e786bea5e60e77171f7be65fb5/src/freehand/web/app.js#L1395)保留说明，仅给最终回答操作。加入不依赖模型措辞的[固定测试](../web/src/message_footer_tests.blood)。 |
| 首屏、模型弹层和终端布局错位 | 首次加载后获取模型，按连接和会话隔离。模型条目到达后重新定位。终端支持拖动调整高度、单标签关闭和清屏。主场景检查终端拖动和窗口边界。 |
| 浏览器快捷键与 Markdown 切换误判 | 短会话保留浏览器原生查找，F2、菜单 Esc 后的快捷键正确传递。对齐[官方快捷键](https://github.com/microsoft/FreeHand/blob/3650ace04a9d71e786bea5e60e77171f7be65fb5/src/freehand/web/workbench.js#L14)与[代码块按钮](https://github.com/microsoft/FreeHand/blob/3650ace04a9d71e786bea5e60e77171f7be65fb5/src/freehand/web/md.js#L326)。 |
| 设置页仅检查了能打开 | 补齐个人技能导入、替换确认、共享及项目技能只读区、AGENTS.md 路径、MCP 表单、目录空间、服务诊断与草稿导出。导入按官方上限 1 MB 检查，普通文本附件仍为 200 KB。技能只统一 CRLF 与 LF 后逐字核验。匿名诊断仅复制白名单状态字段。 |

## UI-5 成品回归

- 核心和验收工具 1,062 项，Web 和共享界面最终 413 项，桌面 73 项，共 1,548 个不同测试。运行时关闭结果缓存。两次并发切换测试选择时编译器中断了旧批次，未把中断部分当成通过。合并运行核心与 Web 1,474 项全部通过。随后针对主动提问前的中间说明增加一条固定断言，重跑全部 413 项界面测试，全部通过。另有桌面 73 项全部通过。
- 使用同一条真模型历史，桌面快捷方式分别打开修复前后版本。提问前的说明、用户所选的 east 和助手最后的 east 均保留。复制、分支和时间标记各从两处变为一处。实际打开技能、MCP 和关于，核实导入、AGENTS.md、添加服务器、导出草稿与完全退出入口。退出后宿主与服务进程均已结束。
- 一轮布局验收中 Edge 退出超时，该轮不计入通过。最终成品从独立解压目录重跑五组双端脚本和原有回归，最终结果见本页的[数据摘要](paired-3650ace/result.json)。静态检查零提示，编译、版本、参考源码清单和系统提示词核对通过。ZIP 内 40 项内容逐项校验。开发构建未签名、未发布。

## 边界与复现

320 像素的参考页在有项目及长模型名时，发送键右边缘约为 336 像素。只对参考页的这个测量允许越界并记录。BloodHand 要求按钮完整可见。保留独立品牌、原生标题栏、存储和凭据主机限制。轻微字号、颜色、局部留白、模型名显示宽度、上传表单和本机服务文案仍可能不同。未验证 macOS、Linux 原生客户端、缺少账号的供应商与签名发布。没有推进 `ported` 和 `verified`。不把本轮结论推及其他版本或所有可能操作序列。

在 Windows 的 Git Bash 中，先准备锁定的 Blood 工具链和单独检出的参考源码。参考需要装有对应依赖的 Python，`FH_LIB` 可指向独立依赖目录。以下命令使用本机已有的 Magpie 免密回环路线。真实问答清单会发起模型请求。其他清单用临时历史，模型选择器检查也需要该路由能列出模型。所有输出目录使用新的名称。

```bash
source .local/dev
export FH_SOURCE="$(cygpath -am .local/ref/FreeHand-365*/src)"
export BH_REFERENCE="$(cygpath -am "$(command -v python)")"
export BLOODHAND_BROWSER='C:/Program Files (x86)/Microsoft/Edge/Application/msedge.exe'
export BH_CANDIDATE="$(cygpath -am dist/BloodHand-Windows-x64-3650ace-paired/bloodhand.exe)"
export BLOODHAND_ASSETS="$(cygpath -am dist/BloodHand-Windows-x64-3650ace-paired/assets)"
export OUT="$(cygpath -am .local)/ui-$(date +%s)"
mkdir -p "$OUT/lib"
export FH_LIB="$OUT/lib"
(cd bench && blood build trials.main --dev -o "$OUT/trials.exe")
for plan in bench/ui-3650ace.tsv bench/ui-layout-3650ace.tsv bench/ui-tools-3650ace.tsv bench/ui-images-3650ace.tsv bench/ui-live-3650ace.tsv
do
  "$OUT/trials.exe" ui-pair "$OUT/$(basename "$plan" .tsv)" "$(cygpath -am "$plan")" || exit 1
done
"$OUT/trials.exe" browser "$OUT/original"
```
