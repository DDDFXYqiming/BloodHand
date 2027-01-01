# BloodHand 功能与性能验收

> **2026-12-31 · 本轮功能重构和性能优化已完成。** 参照 FreeHand 0.2.2 Preview，C1–C5、P1–P4 均已关闭。见 [功能验收](verification/closure-3650ace.md) 和 [性能结果](verification/performance-3650ace.md)。

## 从这里接续

| 项目 | 记录 |
| --- | --- |
| 对照基线 | [FreeHand 0.2.2 · 3650ace](https://github.com/microsoft/FreeHand/tree/3650ace04a9d71e786bea5e60e77171f7be65fb5)，Blood 与标准库 0.0.26。见 [版本锁](upstream.lock.json) 和 [开发约定](AGENTS.md) |
| 收尾结果 | F1–F12 和 E01–E20 均有结论。原 33 项待办均已完成或按约定验收范围结案。B1–B6 属历史基线，单独计算 |
| 消息和桌面维护 | [回复操作、消息时钟、中文输出和 Windows 通知](verification/replies-3650ace.md) |
| 界面维护 | [新建会话与工作台的实测记录](verification/workbench-3650ace.md) |
| 性能阶段检查 | `check`、`--version` 成功，[60 条 lint 已处理](verification/blood-optimization-3650ace.md#静态检查)，当前 0 条。首次 1501/1502，唯一失败的原始 Bash 超时测试独立复验 3/3。[构建摘要](verification/performance-3650ace/build.json) |
| 本机产物 | `dist/BloodHand-Windows-x64-3650ace-replies.zip`。解压后双击 `Start BloodHand.cmd`，本地开发构建，不含账号和会话 |
| 保留范围 | Linux、macOS 及无账号供应商按逻辑和离线证据处理，保留 ChatGPT 官方主机限制。未覆盖全部平台和签名发布，`ported`、`verified` 保留空值 |
| 维护边界 | 本轮没有未完成条目。新版本、具体故障与后续性能目标分别跟踪。版本查询和部分微基准仍有回退，见 [结果说明](verification/performance-3650ace.md#p4-收益回退与交付范围) |

## 固定收尾结果

| 阶段 | 2026-12-31 结论 |
| --- | --- |
| C1 已完成 | [371 项归组](verification/scope-3650ace.md)，保留原始分类与每个用例的回查链接 |
| C2 已完成 | [G1–G6](verification/closure-3650ace.md#c2-功能差异)，[静态检查处置](verification/lint-3650ace.md) |
| C3 已完成 | [20 条固定前端流程](verification/closure-3650ace.md#c3-前端-20-条流程)，区分新增操作、复用证据及离线分支 |
| C4 已完成 | [完整回归与复现方法](verification/closure-3650ace.md#c4-验证与复现)，首请求及结果一致 |
| C5 已完成 | [本地交付](verification/closure-3650ace.md#c5-本地交付)，校验、解压、窗口、脚本与退出复验完成 |

**维护规则**

- 每次恢复工作先读本页，核对代码、构建和证据。每完成一项就将 `[ ]` 改为 `[x]`，同行补日期及证据链接。多项共用一份报告时标明对应小节。
- 部分完成时保留空框，写明已经做了什么、下一步如何验证。交互项要在实际界面操作并核对结果。仅有代码、类型检查或单元测试时保持待验。
- 暂停、交接或长任务切换前更新顶部停点、最近检查、首个接续项和底部记录。发现回归就重新打开原条目，保留旧证据。
- 新问题归入对应条目。确有独立缺口再添加稳定编号。无法实测或决定保留的差异写明原因，单独记录，不勾成通过。

## 已有基线

以下勾选只代表对应版本已有证据。新工作区的最终回归单列在后面。

- [x] B1 已核对系统提示、交互提示及工具描述。常规任务中模型决定 Bash 调用、工具结果回传及无工具调用时结束。[行为验收](verification/archive/acceptance-fbdbc26.md)
- [x] B2 CLI、Web 交替续聊，消息排队、交互提问、中断后继续、文件差异与撤销已有实测。[历史验收](verification/README.md)
- [x] B3 Windows 默认桌面与浏览器共用 Blood WASM。上一版实测右上角两层菜单定位、文件编辑和另存为、HTML 与 PDF 预览、快捷键、窗口隐藏与恢复、设置中完全退出。[前端验收](verification/archive/frontend-fbdbc26.md)
- [x] B4 上一完整构建通过 1,447 项 Blood 测试。核心及基准工具 1,036 项、Web 与共享界面 342 项、桌面 69 项。[构建摘要与命令](verification/archive/frontend-fbdbc26.md#本机复测)
- [x] B5 原先未关联的 1,929 个上游测试定义已逐项分类，待核对 0 项。关联断言 1,466、部分覆盖 218、差异 1、实机待验 132、原版专属 112。[逐项索引](verification/archive/review-fbdbc26.md)
- [x] B6 真实模型公开题已做三轮，双方各 12/12 通过。该轮 BloodHand 平均慢 3.2%，当时有并行编译和测试，尚无稳定端到端加速结论。[历史对照](verification/archive/acceptance-fbdbc26.md)

## 本轮工作和核对结果

### 构建和回归

- [x] **R1** 2026-12-31 无缓存复测 356 项全部通过。[失败原因及命令](verification/archive/finish-fbdbc26.md#恢复复测)
- [x] **R2** 2026-12-31 核心、WASM、桌面宿主使用同一工作区。实测两个宿主服务返回的 WASM 都与磁盘产物相同。 [验收](verification/rebase-3650ace.md#最终构建)

### 右键和菜单

已改动 [事件注册](src/page_theme.blood)、[弹层定位](web/src/popup.blood)、[菜单导航](web/src/session_menu.blood)。本轮以 Chrome 和 WebView2 实际鼠标、键盘操作核对。

- [x] **M1** 2026-12-31 非当前会话的重命名、置顶、未读、归档、另一会话导出、回收站及撤销，检查当前草稿。 [验收](verification/rebase-3650ace.md#会话和项目)
- [x] **M2** 2026-12-31 项目右键新建、重命名、复制路径、归档入口、折叠、隐藏再添加。统一 Windows 正反斜杠，修复空项目重复行。 [验收](verification/rebase-3650ace.md#会话和项目)
- [x] **M3** 2026-12-31 目录、中文文件、非当前标签、面包屑、消息链接实测，文件失效和迟到回包有离线断言。 [验收](verification/rebase-3650ace.md#会话和项目)
- [x] **M4** 2026-12-31 消息图、缩略图和大图在桌面右键，窄窗定位、切换图片和拖动保护。 [验收](verification/rebase-3650ace.md#文件和下载)
- [x] **M5** 2026-12-31 宽窄窗、工作台、弹层靠边、两级菜单、Shift+F10、方向键、字母查找、Esc、Tab、点外部与普通输入框。 [验收](verification/rebase-3650ace.md#会话和项目)

### 导出、下载与图片

[前端下载请求](web/src/work_export.blood)已与工作台拆开。当前构建支持直接下载。

- [x] **D1** 2026-12-31 当前会话、另一会话、`/export` 下载网页和 Markdown，Chrome 下载记录、实际文件和内容回读。 [验收](verification/rebase-3650ace.md#文件和下载)
- [x] **D2** 2026-12-31 导出其他会话保持未保存文件与聊天草稿。重复下载、撤销与切换实测，过期链接、失败与重试有回环和页面测试。 [验收](verification/rebase-3650ace.md#文件和下载)
- [x] **D3** 2026-12-31 已接通图片保存，浏览器和 Windows 原生保存副本一致。[实测](verification/archive/finish-fbdbc26.md#文件和导出)
- [x] **D4** 2026-12-31 图片菜单、Ctrl+C、系统剪贴板和粘贴实测，跨会话、过期与无效来源回环测试。 [验收](verification/rebase-3650ace.md#文件和下载)
- [x] **D5** 2026-12-31 中文同名下载、会话 prompt.md、项目文件按原名落盘。源文件改变有回环断言。 [验收](verification/rebase-3650ace.md#文件和下载)

### 设置

[连接编辑](web/src/input_connections.blood)、[用量统计](web/src/settings_usage.blood)和[环形图](web/src/settings_ring.blood)已有修改。

- [x] **S1** 2026-12-31 连接卡片切换、手输、思考、添加第二条本机服务、取消编辑、默认连接、重开及既有会话配置。 [验收](verification/rebase-3650ace.md#设置与消息)
- [x] **S2** 2026-12-31 日期范围、悬停联动、无订阅费用实际操作。套餐位置和重置时间使用离线数据。 [验收](verification/rebase-3650ace.md#设置与消息)
- [x] **S3** 2026-12-31 设置二级页面、返回和关闭、中英文、无效 JSON 提示、修复保存、重载和压缩配置。 [验收](verification/rebase-3650ace.md#设置与消息)

### 工作台与会话连续操作

- [x] **W1** 2026-12-31 多标签切换、源码编辑、关闭保护、保存并重开。正文编辑内容经磁盘核对。 [验收](verification/rebase-3650ace.md#文件和下载)
- [x] **W2** 2026-12-31 图片、Markdown 相对资源、HTML、PDF 与网页预览重连，核对不同目录同名图片。 [验收](verification/rebase-3650ace.md#文件和下载)
- [x] **W3** 2026-12-31 侧栏、活动、快速切换、搜索、未读、分批加载 70 轮测试记录、时间线跳转与草稿归属。 [验收](verification/rebase-3650ace.md#会话和项目)
- [x] **W4** 2026-12-31 真实 Bash、图文流、手动上滚与回到底部、排队、停止、续聊、撤销和磁盘结果。 [验收](verification/rebase-3650ace.md#流式更新和交付)
- [x] **W5** 2026-12-31 文件选择、图像粘贴、普通拖放和 Shift 拖放、路径引用、预览、移除及真实发送。另见 [原生拖放](verification/rebase-3650ace.md#windows-桌面)。 [验收](verification/rebase-3650ace.md#设置与消息)

### Windows 桌面

- [x] **X1** 2026-12-31 从快捷方式冷启动、隐藏、最小化和同一窗口复用，图标沿用已核对资源。 [验收](verification/rebase-3650ace.md#windows-桌面)
- [x] **X2** 2026-12-31 原生托盘菜单和设置均完全退出。刷新后仍可退出，运行时阻止误退，空闲 Ctrl+Q 关闭服务。 [验收](verification/rebase-3650ace.md#windows-桌面)
- [x] **X3** 2026-12-31 WebView2 文件选择器、另存为、剪贴板、原生拖放、服务重启恢复会话和草稿。 [验收](verification/rebase-3650ace.md#windows-桌面)

## 测试与最终功能验收

- [x] **T1** 2026-12-31 以行为复审并更新 [映射](verification/test-links.json) 和 [索引](verification/coverage-022.json)，其中 13 项从部分覆盖转为有关联断言。其余仍按证据列为部分覆盖。 [验收](verification/rebase-3650ace.md#范围和余项)
- [x] **T2** 2026-12-31 按最新授权将 132 项环境组合归入固定操作和平台条件。Windows 可用流程以实际操作与回归收尾，缺设备和账号的部分保留离线判定。没有把其余平台算成实机通过。见 [固定范围](verification/scope-3650ace.md) 及 [20 条流程和环境边界](verification/closure-3650ace.md#c3-前端-20-条流程)。
- [x] **T3** 2026-12-31 保留官方主机限制，离线复测通过。[差异与断言](verification/rebase-3650ace.md#版本差异核对)
- [x] **T4** 2026-12-31 CLI、终端、MCP、ACP、真实续聊、压缩、检查点、更新及回滚回归。子进程及可选环境见 [最终构建](verification/rebase-3650ace.md#最终构建)。 [验收](verification/rebase-3650ace.md#流式更新和交付)
- [x] **T5** 2026-12-31 check、三组关闭结果缓存的原生测试、lint 和版本入口，记录次数、产物摘要和可选测试边界。 [验收](verification/rebase-3650ace.md#最终构建)
- [x] **T6** 2026-12-31 与上游 0.2.2 分别隔离，使用相同本机 Magpie 路由及 High 实测，比较首请求、工具结果、续聊、停止与 [交付文件](verification/handoff-3650ace.json)。 [验收](verification/rebase-3650ace.md#流式更新和交付)

## 性能工作的最终结果

- [x] **P1** 保留功能验收版的源码和运行包。已测启动、CPU、内存、长会话、流式输出、Bash、工作区、前端状态更新与视图生成。[本机样本与比较方法](verification/performance-3650ace.md#p1-固定输入与对照)
- [x] **P2** 核对 Blood 0.0.26 的借用、移动、缓冲区、映射、并发和编译选项，在两种运行顺序下核对 13 个基准。[代码与语言技巧](verification/blood-optimization-3650ace.md) · [反向复测](verification/performance-3650ace.md#p2-热点与分配)
- [x] **P3** 四道公开多步骤原题，每题三版轮换三轮，计时期间无并行编译。共 36 次交付，原题、输入和首请求已核对，全部通过。[分项与波动](verification/performance-3650ace/distribution.json) · [全部结果](verification/performance-3650ace/rotation.json)
- [x] **P4** 交付质量保持，记录可复现的提升、未改善项和重试。对 FreeHand 的公开任务均值下降 13.6%，对上版上升 6.6%。保留全部样本。[结论与例外](verification/performance-3650ace.md#p4-收益回退与交付范围)

## 范围与交接记录

第一方逻辑、工具、测试和基准使用 Blood，例外遵循 [AGENTS.md](AGENTS.md)。无本机设备或账号的路径做源码对照和可行的离线验证，单列未实测范围。新增上游版本另行跟踪，不在本清单中滚动扩大目标。不得记录密钥或可直接登录的链接。

| 日期 | 完成或变化 | 未完成与下一项 |
| --- | --- | --- |
| 2026-12-30 | 根据已有验收记录建立清单。上次修改涉及菜单、下载、图片和设置，本次仅整理文档 | 暂停。恢复后从 R1 开始，D3、D4 尚缺后端 |
| 2026-12-31 | 续接原清单并对照 v0.2.2，完成 Windows 前端、原生集成、核心差异及真实模型回归。33 项中 28 项有验收结论 | T2 保留逐项实机差距。按用户指示延后 P1 至 P4，未推进发布或移植标记 |
| 2026-12-31 | 按已确定的 C1–C5 交付本地 Windows 开发构建。冻结清单、差异修复、20 条流程、1496 项回归及真实对照均已记录 | 功能阶段关闭，P1–P4 保留待办。外部账号与平台实机证据仍未取得，未发布 |
| 2026-12-31 | 完成 P1–P4 及全部 lint 建议处理。Windows 快捷方式缓存与独立优化包均已验证 | 原 33 项全部结案，历史的基线、限制、时限波动和性能回退继续保留 |
| 2026-12-31 | 根据首屏截图修正右上角、工作台、文件预览、Git 操作和跨端口偏好恢复 | [界面维护复验](verification/workbench-3650ace.md)，1,514 项通过，0 条 lint 建议 |
| 2027-01-01 | 同一会话前台静默，后台卡片与任务栏联动，补齐回复操作及 Windows 中文输出 | [消息与提醒复验](verification/replies-3650ace.md) |
