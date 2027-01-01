# 0.2.2 固定验收范围

以 `3650ace` 的 [历史索引](coverage-022.json) 和 [原始逐项记录](review-3650ace.md) 为准。2026-12-31 取两表的交集并按原次序编号，205 条部分覆盖、132 条环境相关、34 条补充，共 371 个不同定义。112 项原版专属与 T3 单独处理。每一行可回查当时依据。这里的归组说明本轮如何处理该行为，不把每个原版断言声称为实测通过。

## 固定修复范围

- G1 会话地址、前进后退、刷新、多窗口同步及草稿归属。
- G2 编辑器的路径和参数、Bash 默认超时及静态建议的功能性审查。
- G3 繁忙旧服务通知、延后切换和恢复原会话。
- G4 Copilot 进程在工具执行和等待答复时的空闲回收。
- G5 手动重试、再次失败、刷新恢复和停止。
- G6 首次语言、动态控件、表格及预览交互。

其他情形按固定的 E01–E20 和已有证据复核。只追加可复现的验收失败和回归。M、W、S、D、T、X 的原始编号见 [清单](archive/checklist-3650ace.md)，本轮处置见 [交付报告](closure-3650ace.md)。

| 编号 | 原分类 | 上游用例 | 模块和流程 | 归组依据或例外 |
| ---: | --- | --- | --- | --- |
| 1 | 部分覆盖 | [copilot · adapter cancellation kills child](review-3650ace.md#L512) | F2 E17 | S1，供应商协议离线核对，登录、SDK 释放见 G4 |
| 2 | 部分覆盖 | [copilot · adapter protocol reuses process and scrubs byok environment](review-3650ace.md#L514) | F2 E17 | S1，供应商协议离线核对，登录、SDK 释放见 G4 |
| 3 | 部分覆盖 | [copilot · adapter timeout cancels child and does not log stderr](review-3650ace.md#L515) | F2 E17 | S1，供应商协议离线核对，登录、SDK 释放见 G4 |
| 4 | 部分覆盖 | [copilot · authentication change restarts existing sdk process](review-3650ace.md#L516) | F2 E17 | S1，供应商协议离线核对，登录、SDK 释放见 G4 |
| 5 | 部分覆盖 | [copilot · cancellation during abort cleanup still deletes session](review-3650ace.md#L517) | F2 E17 | S1，供应商协议离线核对，登录、SDK 释放见 G4 |
| 6 | 部分覆盖 | [copilot · idle adapter releases native runtime memory](review-3650ace.md#L520) | F2 E17 | S1，供应商协议离线核对，登录、SDK 释放见 G4 |
| 7 | 部分覆盖 | [copilot · missing sdk or auth has actionable error](review-3650ace.md#L523) | F2 E17 | S1，供应商协议离线核对，登录、SDK 释放见 G4 |
| 8 | 部分覆盖 | [copilot · connection and model discovery use copilot not http](review-3650ace.md#L527) | F2 E17 | S1，供应商协议离线核对，登录、SDK 释放见 G4 |
| 9 | 部分覆盖 | [copilot · provider real freehand loop executes bash and sees edited transcript](review-3650ace.md#L540) | F2 E17 | S1，供应商协议离线核对，登录、SDK 释放见 G4 |
| 10 | 实机待验 | [copilot · desktop ignores project path and relative interpreters](review-3650ace.md#L542) | F2 E17 | 独立 SDK 路径、环境及缺失错误，原版安装结构与实际账号排除 |
| 11 | 实机待验 | [copilot · packaged app does not pass its library path to the adapter](review-3650ace.md#L543) | F2 E17 | 独立 SDK 路径、环境及缺失错误，原版安装结构与实际账号排除 |
| 12 | 实机待验 | [copilot · packaged app looks past an installation of another version](review-3650ace.md#L544) | F2 E17 | 独立 SDK 路径、环境及缺失错误，原版安装结构与实际账号排除 |
| 13 | 实机待验 | [copilot · packaged app notices that the installation changed](review-3650ace.md#L545) | F2 E17 | 独立 SDK 路径、环境及缺失错误，原版安装结构与实际账号排除 |
| 14 | 实机待验 | [copilot · packaged app runs the adapter on the installed sdk](review-3650ace.md#L546) | F2 E17 | 独立 SDK 路径、环境及缺失错误，原版安装结构与实际账号排除 |
| 15 | 实机待验 | [copilot · packaged app without a matching sdk says what to do](review-3650ace.md#L547) | F2 E17 | 独立 SDK 路径、环境及缺失错误，原版安装结构与实际账号排除 |
| 16 | 实机待验 | [copilot_sdk_contract · native sdk preserves prompt tools history and one call per turn](review-3650ace.md#L552) | F2 E17 | S1，供应商协议离线核对，登录、SDK 释放见 G4 |
| 17 | 实机待验 | [copilot_sdk_contract · pinned sdk still has the device code api the adapter uses](review-3650ace.md#L553) | F2 E17 | S1，供应商协议离线核对，登录、SDK 释放见 G4 |
| 18 | 部分覆盖 | [desktop_attachments · desktop attachment thumbnails](review-3650ace.md#L570) | F10 E11 | W5，附件归属、异步返回和移除 |
| 19 | 部分覆盖 | [desktop_notice_page · the window hears whether cards are there and where the pointer is](review-3650ace.md#L580) | F11 E20 | 宿主通知和徽章，语言落点，其他设备的提示音及系统呈现排除 |
| 20 | 实机待验 | [desktop_notifications · desktop notification badge](review-3650ace.md#L585) | F11 E20 | 宿主通知和徽章，语言落点，其他设备的提示音及系统呈现排除 |
| 21 | 实机待验 | [desktop_notifications · notice chime is a short falling pair of struck notes](review-3650ace.md#L586) | F11 E20 | 宿主通知和徽章，语言落点，其他设备的提示音及系统呈现排除 |
| 22 | 部分覆盖 | [desktop_service_ui · desktop automatic update setting](review-3650ace.md#L590) | F12 E20 | G3，自动更新设置、忙碌服务切换与签名回滚 |
| 23 | 部分覆盖 | [desktop_service_ui · pending desktop update notice in the real page](review-3650ace.md#L591) | F12 E20 | G3，自动更新设置、忙碌服务切换与签名回滚 |
| 24 | 部分覆盖 | [desktop_updates · desktop update chain](review-3650ace.md#L595) | F12 E20 | G3，自动更新设置、忙碌服务切换与签名回滚 |
| 25 | 实机待验 | [desktop_window_chrome · other desktops keep their layout](review-3650ace.md#L599) | F11 E20 | X1、X2，窗口尺寸、焦点和主题，其他系统及各 DPI 组合排除 |
| 26 | 实机待验 | [desktop_window_chrome · window chrome and zoom shortcuts](review-3650ace.md#L600) | F11 E20 | X1、X2，窗口尺寸、焦点和主题，其他系统及各 DPI 组合排除 |
| 27 | 实机待验 | [desktop_window_chrome · windows page leaves a strip for the window buttons and dragging](review-3650ace.md#L601) | F11 E20 | X1、X2，窗口尺寸、焦点和主题，其他系统及各 DPI 组合排除 |
| 28 | 实机待验 | [desktop_window_chrome · windows window buttons follow the page theme](review-3650ace.md#L602) | F11 E20 | X1、X2，窗口尺寸、焦点和主题，其他系统及各 DPI 组合排除 |
| 29 | 部分覆盖 | [desktop_workbench · the window appears with its first frame not as an empty window before it](review-3650ace.md#L608) | F11 E20 | X1、X2，窗口尺寸、焦点和主题，其他系统及各 DPI 组合排除 |
| 30 | 实机待验 | [desktop_workbench · packaging includes cli and signed release configuration](review-3650ace.md#L609) | F12 | 本地安装及更新逻辑，原版发布流水线、签名发布和其他平台实机排除 |
| 31 | 实机待验 | [fullscreen · quitting gives the terminal back as it was](review-3650ace.md#L646) | F6 | T4，终端恢复、输入、问题卡片、链接和剪贴板，模拟器及 macOS 实机排除 |
| 32 | 部分覆盖 | [hardening · snapshots batch restore and md js nested links](review-3650ace.md#L699) | F4 E08 | W4，快照、文件回退、指定检查点和失败处理，旧版私有接口排除 |
| 33 | 部分覆盖 | [hardening · the pages markdown reads as the model writes it](review-3650ace.md#L700) | F10 E09 | W2、W4，流式排版、代码、数学及局部滚动 |
| 34 | 部分覆盖 | [hardening · wsclient connect proxy and responses fallback on network error](review-3650ace.md#L703) | F2 | 代理、网络失败回退和 TLS 库政策，按行为检查 |
| 35 | 部分覆盖 | [html_preview · html gets an isolated origin but source and download stay data](review-3650ace.md#L708) | F8 E14 | W2，文件预览、媒体类型和隔离来源 |
| 36 | 实机待验 | [image_snapshots · storage refuses directory reparse points and retries replace](review-3650ace.md#L729) | F8 E13 | M3、D2，受限路径与系统打开，Finder、Linux 启动器实机排除 |
| 37 | 部分覆盖 | [large_attachments · browser large image](review-3650ace.md#L826) | F10 E11 | W5，附件归属、异步返回和移除 |
| 38 | 部分覆盖 | [large_attachments · small attachment does not overtake large one](review-3650ace.md#L828) | F10 E11 | W5，附件归属、异步返回和移除 |
| 39 | 部分覆盖 | [model_metadata · bundle is shipped as package data and contains only valid metadata](review-3650ace.md#L989) | F2 E17 | 模型目录的本地载入、合并和失败保留，上游包格式排除 |
| 40 | 部分覆盖 | [model_metadata · generator is reproducible offline and does not replace snapshot with empty catalog](review-3650ace.md#L993) | F2 E17 | 模型目录的本地载入、合并和失败保留，上游包格式排除 |
| 41 | 部分覆盖 | [osutil · a background command outlives the command that started it](review-3650ace.md#L1046) | F4 E16 | Bash、脚本解析和运行时超时范围，见 G2 |
| 42 | 部分覆盖 | [osutil · a command line keeps the backslashes of a windows path](review-3650ace.md#L1047) | F6 | G2，外部编辑器参数和 Windows 引号 |
| 43 | 实机待验 | [osutil · a program in a pseudo console is read to its end](review-3650ace.md#L1067) | F8 E16 | T4，PTY 输入、窗口、终端关闭与会话隔离，宿主后端细节排除 |
| 44 | 实机待验 | [osutil · console backpressure does not spin or block close](review-3650ace.md#L1068) | F8 E16 | T4，PTY 输入、窗口、终端关闭与会话隔离，宿主后端细节排除 |
| 45 | 实机待验 | [osutil · default powershell starts in project without shell override](review-3650ace.md#L1069) | F8 E16 | T4，PTY 输入、窗口、终端关闭与会话隔离，宿主后端细节排除 |
| 46 | 实机待验 | [osutil · the integrated terminal runs what is typed and closes](review-3650ace.md#L1070) | F8 E16 | T4，PTY 输入、窗口、终端关闭与会话隔离，宿主后端细节排除 |
| 47 | 部分覆盖 | [osutil · programs installed as cmd files are found on windows](review-3650ace.md#L1072) | F4 E16 | Bash、脚本解析和运行时超时范围，见 G2 |
| 48 | 实机待验 | [packaging · desktop children use system libraries](review-3650ace.md#L1076) | F12 | 本地安装及更新逻辑，原版发布流水线、签名发布和其他平台实机排除 |
| 49 | 实机待验 | [packaging · desktop cli ca bundle](review-3650ace.md#L1077) | F12 | 本地安装及更新逻辑，原版发布流水线、签名发布和其他平台实机排除 |
| 50 | 实机待验 | [packaging · install sh builds from the github source unless told otherwise](review-3650ace.md#L1078) | F12 | 本地安装及更新逻辑，原版发布流水线、签名发布和其他平台实机排除 |
| 51 | 实机待验 | [packaging · install sh says how to reach freehand when its directory is not on path](review-3650ace.md#L1079) | F12 | 本地安装及更新逻辑，原版发布流水线、签名发布和其他平台实机排除 |
| 52 | 实机待验 | [packaging · powershell install adds tool bin to this session only](review-3650ace.md#L1080) | F12 | 本地安装及更新逻辑，原版发布流水线、签名发布和其他平台实机排除 |
| 53 | 实机待验 | [packaging · the bundled cli runs acp session mcp servers](review-3650ace.md#L1081) | F5 E18 | T4，MCP、ACP 和技能配置，安装版路径独立 |
| 54 | 实机待验 | [packaging · the bundled cli starts a persistent mcp server](review-3650ace.md#L1082) | F5 E18 | T4，MCP、ACP 和技能配置，安装版路径独立 |
| 55 | 实机待验 | [packaging · the bundled cli tells the model a command that reaches its mcp servers](review-3650ace.md#L1083) | F5 E18 | T4，MCP、ACP 和技能配置，安装版路径独立 |
| 56 | 实机待验 | [packaging · update uses the installer](review-3650ace.md#L1084) | F12 | 本地安装及更新逻辑，原版发布流水线、签名发布和其他平台实机排除 |
| 57 | 实机待验 | [packaging · windows update respects installer without replacing a running exe](review-3650ace.md#L1085) | F12 | 本地安装及更新逻辑，原版发布流水线、签名发布和其他平台实机排除 |
| 58 | 部分覆盖 | [packaging · runtime and desktop versions match the package](review-3650ace.md#L1086) | F12 | 本地安装及更新逻辑，原版发布流水线、签名发布和其他平台实机排除 |
| 59 | 实机待验 | [release_workflows · cross platform smoke uses an isolated home](review-3650ace.md#L1205) | F12 | 本地安装及更新逻辑，原版发布流水线、签名发布和其他平台实机排除 |
| 60 | 实机待验 | [release_workflows · desktop checks use persisted channel and rosetta architecture](review-3650ace.md#L1206) | F12 | 本地安装及更新逻辑，原版发布流水线、签名发布和其他平台实机排除 |
| 61 | 实机待验 | [release_workflows · linux bundle starts on debian 12 before packaging](review-3650ace.md#L1207) | F12 | 本地安装及更新逻辑，原版发布流水线、签名发布和其他平台实机排除 |
| 62 | 实机待验 | [release_workflows · linux desktop release builds and collects rpm alongside existing formats](review-3650ace.md#L1208) | F12 | 本地安装及更新逻辑，原版发布流水线、签名发布和其他平台实机排除 |
| 63 | 实机待验 | [release_workflows · packaging uses validated sources and smoke tests the native bundle instead of repeating pytest](review-3650ace.md#L1209) | F12 | 本地安装及更新逻辑，原版发布流水线、签名发布和其他平台实机排除 |
| 64 | 实机待验 | [release_workflows · the windows installer is published only after it was installed and started](review-3650ace.md#L1210) | F12 | 本地安装及更新逻辑，原版发布流水线、签名发布和其他平台实机排除 |
| 65 | 部分覆盖 | [server · a message carries images and thinking comes back with the history](review-3650ace.md#L1323) | F10 E09 | W4，流式事件、阅读位置、工作折叠和回到底部 |
| 66 | 部分覆盖 | [server · a session is listed under its first line while its first turn runs](review-3650ace.md#L1327) | F7 E03 | G1，首屏、外部更新、历史、重开和草稿隔离 |
| 67 | 部分覆盖 | [server · a new session is listed at once even while its first snapshot is slow](review-3650ace.md#L1336) | F7 E03 | G1，首屏、外部更新、历史、重开和草稿隔离 |
| 68 | 部分覆盖 | [server · the web command prints its address as json and stops on an interrupt](review-3650ace.md#L1371) | F7 E03 | G1，首屏、外部更新、历史、重开和草稿隔离 |
| 69 | 部分覆盖 | [server · mcp servers are added asked and removed from the page](review-3650ace.md#L1391) | F5 E18 | T4，MCP、ACP 和技能配置，安装版路径独立 |
| 70 | 部分覆盖 | [snapshot_repositories · an unreadable directory aborts the plan before any changes](review-3650ace.md#L1489) | F4 E08 | W4，快照、文件回退、指定检查点和失败处理，旧版私有接口排除 |
| 71 | 部分覆盖 | [snapshots · checkout batches are planned before removing files](review-3650ace.md#L1536) | F4 E08 | W4，快照、文件回退、指定检查点和失败处理，旧版私有接口排除 |
| 72 | 部分覆盖 | [terminal · a first start without credentials offers the ways to sign in and takes a key unseen](review-3650ace.md#L1629) | F6 | T4，终端恢复、输入、问题卡片、链接和剪贴板，模拟器及 macOS 实机排除 |
| 73 | 部分覆盖 | [terminal · a secret is typed unseen and a wait can be given up](review-3650ace.md#L1631) | F6 | T4，终端恢复、输入、问题卡片、链接和剪贴板，模拟器及 macOS 实机排除 |
| 74 | 部分覆盖 | [terminal · copy puts the models last reply on the clipboard](review-3650ace.md#L1638) | F6 | T4，终端恢复、输入、问题卡片、链接和剪贴板，模拟器及 macOS 实机排除 |
| 75 | 部分覆盖 | [terminal · every command is in a help group and in the usage document](review-3650ace.md#L1640) | F6 | T4，终端恢复、输入、问题卡片、链接和剪贴板，模拟器及 macOS 实机排除 |
| 76 | 实机待验 | [terminal_startup_cleanup · failed terminal setup closes both pty descriptors](review-3650ace.md#L1667) | F8 E16 | T4，PTY 输入、窗口、终端关闭与会话隔离，宿主后端细节排除 |
| 77 | 实机待验 | [terminal_theme · exit on exception disables notifications and restores parser](review-3650ace.md#L1675) | F6 | T4，终端恢复、输入、问题卡片、链接和剪贴板，模拟器及 macOS 实机排除 |
| 78 | 实机待验 | [terminal_theme · fullscreen cli follows or rechecks background and restores terminal](review-3650ace.md#L1677) | F6 | T4，终端恢复、输入、问题卡片、链接和剪贴板，模拟器及 macOS 实机排除 |
| 79 | 实机待验 | [terminal_theme · negotiation and cleanup restore the original mode](review-3650ace.md#L1679) | F6 | T4，终端恢复、输入、问题卡片、链接和剪贴板，模拟器及 macOS 实机排除 |
| 80 | 实机待验 | [tui · clipboard image on macos](review-3650ace.md#L1738) | F6 | T4，终端恢复、输入、问题卡片、链接和剪贴板，模拟器及 macOS 实机排除 |
| 81 | 实机待验 | [tui_fixes · esc leaves the key question at once](review-3650ace.md#L1781) | F6 | T4，终端恢复、输入、问题卡片、链接和剪贴板，模拟器及 macOS 实机排除 |
| 82 | 部分覆盖 | [updates · a headless run does not check](review-3650ace.md#L1837) | F12 | 更新提示、启动和后台任务一次性检查 |
| 83 | 部分覆盖 | [updates · a slow index does not delay the start](review-3650ace.md#L1840) | F12 | 更新提示、启动和后台任务一次性检查 |
| 84 | 部分覆盖 | [updates · sessions that start together check once](review-3650ace.md#L1842) | F12 | 更新提示、启动和后台任务一次性检查 |
| 85 | 部分覆盖 | [updates · the terminal shows the line and checks at start](review-3650ace.md#L1844) | F12 | 更新提示、启动和后台任务一次性检查 |
| 86 | 实机待验 | [ux_matrix · cli rapid interrupt during running command stays clean](review-3650ace.md#L1879) | F6 | T4，终端恢复、输入、问题卡片、链接和剪贴板，模拟器及 macOS 实机排除 |
| 87 | 实机待验 | [ux_matrix · cli renders cjk markdown and survives resize across terminal widths](review-3650ace.md#L1880) | F6 | T4，终端恢复、输入、问题卡片、链接和剪贴板，模拟器及 macOS 实机排除 |
| 88 | 部分覆盖 | [ux_matrix · trace finds headless session in cwd and check keeps toplevel flags](review-3650ace.md#L1881) | F6 | T4，终端恢复、输入、问题卡片、链接和剪贴板，模拟器及 macOS 实机排除 |
| 89 | 部分覆盖 | [web_attachments · cards and brand copy survive reload and fit small windows](review-3650ace.md#L1901) | F10 E11 | W5，附件归属、异步返回和移除 |
| 90 | 部分覆盖 | [web_attachments · file chips stay on one line in a small window and every attachment is removed the same way](review-3650ace.md#L1904) | F10 E11 | W5，附件归属、异步返回和移除 |
| 91 | 部分覆盖 | [web_attachments · previews do not block send or cross drafts and removal wins](review-3650ace.md#L1905) | F10 E11 | W5，附件归属、异步返回和移除 |
| 92 | 实机待验 | [web_attachments · office documents send local references not text](review-3650ace.md#L1909) | F10 E11 | W5，附件归属、异步返回和移除 |
| 93 | 实机待验 | [web_attachments · shift drop remains an explicit editable path](review-3650ace.md#L1910) | F10 E11 | W5，附件归属、异步返回和移除 |
| 94 | 实机待验 | [web_attachments · wechat drop is a removable card and sends the original reference](review-3650ace.md#L1911) | F10 E11 | W5，附件归属、异步返回和移除 |
| 95 | 部分覆盖 | [web_branch_picker · all branches can be searched and main selected](review-3650ace.md#L1915) | F8 E15 | 分支、暂存和本地提交，文件与分支名保持原样 |
| 96 | 部分覆盖 | [web_branch_picker · branch picker dismissal search reset and small viewports](review-3650ace.md#L1916) | F8 E15 | 分支、暂存和本地提交，文件与分支名保持原样 |
| 97 | 部分覆盖 | [web_branch_picker · only current branch still offers actions and localized search](review-3650ace.md#L1917) | F8 E15 | 分支、暂存和本地提交，文件与分支名保持原样 |
| 98 | 部分覆盖 | [web_composer · shift enter in the middle of a long list keeps the edit in view](review-3650ace.md#L1946) | F10 E07 | 消息输入、草稿、列表续行、组合输入与历史 |
| 99 | 部分覆盖 | [web_composer · shift enter keeps the last line of a wrapped draft in view](review-3650ace.md#L1947) | F10 E07 | 消息输入、草稿、列表续行、组合输入与历史 |
| 100 | 实机待验 | [web_copilot · copilot device login adds connection in browser](review-3650ace.md#L1961) | F2 E17 | S1，供应商协议离线核对，登录、SDK 释放见 G4 |
| 101 | 实机待验 | [web_copilot · copilot signin missing sdk is visible](review-3650ace.md#L1962) | F2 E17 | S1，供应商协议离线核对，登录、SDK 释放见 G4 |
| 102 | 部分覆盖 | [web_daily · additional folders in the project picker before the first message](review-3650ace.md#L1967) | F7 E01 | 首次连接、工作区和新会话引导 |
| 103 | 部分覆盖 | [web_daily · hidden sidebar is not keyboard reachable and escape closes the top layer](review-3650ace.md#L1970) | F7 E06 | M5，焦点、菜单、快捷键及弹窗，固定操作代替随机穷举 |
| 104 | 部分覆盖 | [web_daily · native shortcuts respect the same modal boundary as page keys](review-3650ace.md#L1973) | F7 E06 | M5，焦点、菜单、快捷键及弹窗，固定操作代替随机穷举 |
| 105 | 部分覆盖 | [web_dialogs · rewind rows keep the file name and line up what happens to each](review-3650ace.md#L1997) | F4 E08 | W4，快照、文件回退、指定检查点和失败处理，旧版私有接口排除 |
| 106 | 部分覆盖 | [web_e2e · web e2e a command stopped by the person reads stopped not failed](review-3650ace.md#L2004) | F10 E08 | G5，重试、停止、刷新与失败反馈 |
| 107 | 部分覆盖 | [web_e2e · web e2e state machine fuzz invariants](review-3650ace.md#L2007) | F7 E06 | M5，焦点、菜单、快捷键及弹窗，固定操作代替随机穷举 |
| 108 | 部分覆盖 | [web_e2e · web e2e the composer does not lose or misread what the person does](review-3650ace.md#L2008) | F10 E07 | 消息输入、草稿、列表续行、组合输入与历史 |
| 109 | 部分覆盖 | [web_e2e · web e2e two tabs on one session stay in step](review-3650ace.md#L2011) | F7 E03 | G1，首屏、外部更新、历史、重开和草稿隔离 |
| 110 | 部分覆盖 | [web_e2e · web e2e typing with nothing focused writes in the input](review-3650ace.md#L2012) | F10 E07 | 消息输入、草稿、列表续行、组合输入与历史 |
| 111 | 部分覆盖 | [web_e2e · web e2e up and down go through sent messages and back to the draft](review-3650ace.md#L2014) | F10 E07 | 消息输入、草稿、列表续行、组合输入与历史 |
| 112 | 部分覆盖 | [web_e2e · web e2e settings inline key and a command that runs without a question](review-3650ace.md#L2017) | F7 E01 | 首次连接、工作区和新会话引导 |
| 113 | 实机待验 | [web_e2e · web e2e find in the conversation opens folded work and the sidebar searches conversations](review-3650ace.md#L2019) | F7 E05 | W3，查找、切换、历史、命令和时间线 |
| 114 | 实机待验 | [web_e2e · web e2e stress session scroll ime and responsive layout](review-3650ace.md#L2020) | F7 E05 | W3，查找、切换、历史、命令和时间线 |
| 115 | 部分覆盖 | [web_e2e_more · a turn run by another process is followed and what is sent meanwhile stays](review-3650ace.md#L2030) | F7 E03 | G1，首屏、外部更新、历史、重开和草稿隔离 |
| 116 | 部分覆盖 | [web_e2e_more · before the list comes the panel says so and fills in](review-3650ace.md#L2032) | F8 E13 | W1，工作台焦点、侧栏和文件导航 |
| 117 | 部分覆盖 | [web_e2e_more · overview changes follow a running turn and an undo](review-3650ace.md#L2033) | F7 E03 | G1，首屏、外部更新、历史、重开和草稿隔离 |
| 118 | 部分覆盖 | [web_e2e_more · sidebar limits apply independently without limiting history](review-3650ace.md#L2036) | F7 E04 | M1、M2，项目和会话操作，内部摘要缓存和性能排除 |
| 119 | 部分覆盖 | [web_e2e_more · the effort buttons are those the picked model takes](review-3650ace.md#L2040) | F9 E17 | S1，模型、连接、手输、选择与登录通知，套餐实机排除 |
| 120 | 部分覆盖 | [web_e2e_more · the model chip opens one panel at once with the models and the effort](review-3650ace.md#L2041) | F9 E17 | S1，模型、连接、手输、选择与登录通知，套餐实机排除 |
| 121 | 部分覆盖 | [web_e2e_more · the sidebar lists every project and session and search finds projects](review-3650ace.md#L2042) | F7 E05 | W3，查找、切换、历史、命令和时间线 |
| 122 | 部分覆盖 | [web_e2e_more · try again keeps images and completed steps](review-3650ace.md#L2043) | F10 E08 | G5，重试、停止、刷新与失败反馈 |
| 123 | 实机待验 | [web_e2e_more · in the desktop app a finished session notifies through the app](review-3650ace.md#L2044) | F11 E20 | 宿主通知和徽章，语言落点，其他设备的提示音及系统呈现排除 |
| 124 | 部分覆盖 | [web_e2e_more · settings ask before removing or replacing and say what they did](review-3650ace.md#L2046) | F9 E18 | S2、S3，设置保存、提问、自动建议与用量 |
| 125 | 部分覆盖 | [web_e2e_more · the conversation is not read out word by word and every button has a name](review-3650ace.md#L2047) | F9 E18 | S2、S3，设置保存、提问、自动建议与用量 |
| 126 | 部分覆盖 | [web_e2e_more · the drawer leaves the input in sight and closes from beside it](review-3650ace.md#L2048) | F8 E13 | W1，工作台焦点、侧栏和文件导航 |
| 127 | 部分覆盖 | [web_feel · external progress keeps the open work and reading position](review-3650ace.md#L2055) | F10 E09 | W4，流式事件、阅读位置、工作折叠和回到底部 |
| 128 | 部分覆盖 | [web_feel · archiving and deleting can be undone from the toast](review-3650ace.md#L2058) | F7 E04 | M1、M2，项目和会话操作，内部摘要缓存和性能排除 |
| 129 | 部分覆盖 | [web_feel · back to latest travels and keeps following](review-3650ace.md#L2059) | F10 E09 | W4，流式事件、阅读位置、工作折叠和回到底部 |
| 130 | 部分覆盖 | [web_feel · before a model is connected the cursor is not in the message box but typing goes there](review-3650ace.md#L2060) | F7 E01 | 首次连接、工作区和新会话引导 |
| 131 | 部分覆盖 | [web_feel · buttons give under the pointer](review-3650ace.md#L2061) | F7 E06 | 三档尺寸与菜单、主题、控件可达性，不做逐像素或动画帧对比 |
| 132 | 部分覆盖 | [web_feel · chinese covers the settings pages and the pickers](review-3650ace.md#L2062) | F9 E18 | S2、S3，设置保存、提问、自动建议与用量 |
| 133 | 部分覆盖 | [web_feel · files held over the window ring the input in the logos colours](review-3650ace.md#L2063) | F7 E06 | 三档尺寸与菜单、主题、控件可达性，不做逐像素或动画帧对比 |
| 134 | 部分覆盖 | [web_feel · new session is marked only while no session is open](review-3650ace.md#L2065) | F7 E04 | M1、M2，项目和会话操作，内部摘要缓存和性能排除 |
| 135 | 部分覆盖 | [web_feel · one turn has no rail of marks beside it](review-3650ace.md#L2066) | F7 E05 | W3，查找、切换、历史、命令和时间线 |
| 136 | 部分覆盖 | [web_feel · reduced motion leaves everything still](review-3650ace.md#L2067) | F7 E06 | 三档尺寸与菜单、主题、控件可达性，不做逐像素或动画帧对比 |
| 137 | 部分覆盖 | [web_feel · the model in use is listed where the service lists none](review-3650ace.md#L2068) | F9 E17 | S1，模型、连接、手输、选择与登录通知，套餐实机排除 |
| 138 | 部分覆盖 | [web_feel · watched journal append does not jump back to the first search match](review-3650ace.md#L2069) | F7 E05 | W3，查找、切换、历史、命令和时间线 |
| 139 | 部分覆盖 | [web_file_revert · confirm whole file and put it back](review-3650ace.md#L2073) | F4 E08 | W4，快照、文件回退、指定检查点和失败处理，旧版私有接口排除 |
| 140 | 部分覆盖 | [web_file_review · file matrix previews menus downloads copy and finder](review-3650ace.md#L2077) | F8 E14 | W2，文件预览、媒体类型和隔离来源 |
| 141 | 部分覆盖 | [web_file_review · html source refresh tabs browser actions and mobile](review-3650ace.md#L2078) | F8 E14 | W2，文件预览、媒体类型和隔离来源 |
| 142 | 实机待验 | [web_files · a site icon that fails becomes the globe and stays one](review-3650ace.md#L2082) | F10 E12 | M4、D3、D4，图片展示、保存、流式加载与切图 |
| 143 | 部分覆盖 | [web_files · about opens the user config without an active session](review-3650ace.md#L2088) | F8 E13 | M3、D2，受限路径与系统打开，Finder、Linux 启动器实机排除 |
| 144 | 部分覆盖 | [web_files · files resolve against current workdir and survive reload](review-3650ace.md#L2089) | F8 E14 | W2，文件预览、媒体类型和隔离来源 |
| 145 | 部分覆盖 | [web_files · invalid missing outside and symlink paths are refused](review-3650ace.md#L2090) | F8 E13 | M3、D2，受限路径与系统打开，Finder、Linux 启动器实机排除 |
| 146 | 部分覆盖 | [web_files · native actions are authenticated post only and use argv](review-3650ace.md#L2091) | F8 E13 | M3、D2，受限路径与系统打开，Finder、Linux 启动器实机排除 |
| 147 | 实机待验 | [web_files · native failures and linux fallback](review-3650ace.md#L2092) | F8 E13 | M3、D2，受限路径与系统打开，Finder、Linux 启动器实机排除 |
| 148 | 部分覆盖 | [web_files · open settings only launches the user config on request](review-3650ace.md#L2093) | F8 E13 | M3、D2，受限路径与系统打开，Finder、Linux 启动器实机排除 |
| 149 | 部分覆盖 | [web_files · programs cannot be opened and html downloads cannot execute](review-3650ace.md#L2094) | F8 E14 | W2，文件预览、媒体类型和隔离来源 |
| 150 | 部分覆盖 | [web_files · file links in saved and streaming replies](review-3650ace.md#L2099) | F8 E14 | W2，文件预览、媒体类型和隔离来源 |
| 151 | 部分覆盖 | [web_images · image preview fits both axes and resizes without scrolling](review-3650ace.md#L2110) | F10 E12 | M4、D3、D4，图片展示、保存、流式加载与切图 |
| 152 | 实机待验 | [web_interactions · a choice in a menu is ticked at its end and a long heading does not stretch the menu](review-3650ace.md#L2124) | F7 E06 | M5，焦点、菜单、快捷键及弹窗，固定操作代替随机穷举 |
| 153 | 实机待验 | [web_interactions · escape in search only closes search and never interrupts the turn](review-3650ace.md#L2125) | F7 E06 | M5，焦点、菜单、快捷键及弹窗，固定操作代替随机穷举 |
| 154 | 实机待验 | [web_interactions · menu keyboard navigation does not type into the draft](review-3650ace.md#L2126) | F7 E06 | M5，焦点、菜单、快捷键及弹窗，固定操作代替随机穷举 |
| 155 | 实机待验 | [web_interactions · menu pointer and escape contract](review-3650ace.md#L2127) | F7 E06 | M5，焦点、菜单、快捷键及弹窗，固定操作代替随机穷举 |
| 156 | 实机待验 | [web_interactions · model picker closes when keyboard focus moves outside](review-3650ace.md#L2128) | F7 E06 | M5，焦点、菜单、快捷键及弹窗，固定操作代替随机穷举 |
| 157 | 实机待验 | [web_interactions · opening a dialog with a shortcut dismisses the previous menu](review-3650ace.md#L2129) | F7 E06 | M5，焦点、菜单、快捷键及弹窗，固定操作代替随机穷举 |
| 158 | 实机待验 | [web_interactions · resize dismisses popups anchored to the old layout](review-3650ace.md#L2130) | F7 E06 | M5，焦点、菜单、快捷键及弹窗，固定操作代替随机穷举 |
| 159 | 实机待验 | [web_interactions · seeded pointer sequences keep one popup and preserve the draft](review-3650ace.md#L2131) | F7 E06 | M5，焦点、菜单、快捷键及弹窗，固定操作代替随机穷举 |
| 160 | 实机待验 | [web_interactions · side panel keeps keyboard focus after switching and closing](review-3650ace.md#L2132) | F7 E06 | M5，焦点、菜单、快捷键及弹窗，固定操作代替随机穷举 |
| 161 | 实机待验 | [web_interactions · tab leaves menu instead of leaving a stale popup](review-3650ace.md#L2133) | F7 E06 | M5，焦点、菜单、快捷键及弹窗，固定操作代替随机穷举 |
| 162 | 实机待验 | [web_layout · grey words can be read on every surface of both themes](review-3650ace.md#L2137) | F7 E06 | 三档尺寸与菜单、主题、控件可达性，不做逐像素或动画帧对比 |
| 163 | 实机待验 | [web_layout · grouped settings mobile picker shortcuts and chinese labels](review-3650ace.md#L2138) | F9 E18 | S2、S3，设置保存、提问、自动建议与用量 |
| 164 | 实机待验 | [web_layout · header has three aligned icons with and without a project](review-3650ace.md#L2139) | F7 E06 | 三档尺寸与菜单、主题、控件可达性，不做逐像素或动画帧对比 |
| 165 | 实机待验 | [web_layout · long names give way and leave what is beside them whole](review-3650ace.md#L2140) | F7 E06 | 三档尺寸与菜单、主题、控件可达性，不做逐像素或动画帧对比 |
| 166 | 实机待验 | [web_layout · long workspace menu and script editor fit small windows](review-3650ace.md#L2141) | F7 E06 | 三档尺寸与菜单、主题、控件可达性，不做逐像素或动画帧对比 |
| 167 | 实机待验 | [web_layout · menu focus is quiet for pointer and visible for keyboard](review-3650ace.md#L2142) | F7 E06 | M5，焦点、菜单、快捷键及弹窗，固定操作代替随机穷举 |
| 168 | 实机待验 | [web_layout · menu triggers toggle with real pointer and keyboard events](review-3650ace.md#L2143) | F7 E06 | M5，焦点、菜单、快捷键及弹窗，固定操作代替随机穷举 |
| 169 | 实机待验 | [web_layout · settings dismisses only a complete backdrop click](review-3650ace.md#L2144) | F7 E06 | M5，焦点、菜单、快捷键及弹窗，固定操作代替随机穷举 |
| 170 | 实机待验 | [web_layout · sidebar resize handle hover shows only a thin line](review-3650ace.md#L2145) | F7 E06 | 三档尺寸与菜单、主题、控件可达性，不做逐像素或动画帧对比 |
| 171 | 实机待验 | [web_layout · sidebar section titles and add buttons share alignment](review-3650ace.md#L2146) | F7 E06 | 三档尺寸与菜单、主题、控件可达性，不做逐像素或动画帧对比 |
| 172 | 实机待验 | [web_layout · start page keeps project and composer together without suggestions](review-3650ace.md#L2147) | F7 E06 | 三档尺寸与菜单、主题、控件可达性，不做逐像素或动画帧对比 |
| 173 | 实机待验 | [web_layout · the composer keeps to the column of the text at every width](review-3650ace.md#L2148) | F7 E06 | 三档尺寸与菜单、主题、控件可达性，不做逐像素或动画帧对比 |
| 174 | 实机待验 | [web_layout · type and corners come from one scale](review-3650ace.md#L2149) | F7 E06 | 三档尺寸与菜单、主题、控件可达性，不做逐像素或动画帧对比 |
| 175 | 实机待验 | [web_layout · workspace menu retains git editor scripts and panels](review-3650ace.md#L2150) | F8 E13 | W1，工作台焦点、侧栏和文件导航 |
| 176 | 部分覆盖 | [web_layout · panel opens immediately and ignores closed or outdated requests](review-3650ace.md#L2152) | F8 E13 | W1，工作台焦点、侧栏和文件导航 |
| 177 | 部分覆盖 | [web_layout · sidebar search and inbox are reachable without project tabs](review-3650ace.md#L2153) | F7 E05 | W3，查找、切换、历史、命令和时间线 |
| 178 | 实机待验 | [web_math_ui · math and code themes and horizontal overflow stay local](review-3650ace.md#L2174) | F10 E09 | W2、W4，流式排版、代码、数学及局部滚动 |
| 179 | 实机待验 | [web_math_ui · streamed code recolours without losing wrap focus or copy](review-3650ace.md#L2176) | F10 E09 | W2、W4，流式排版、代码、数学及局部滚动 |
| 180 | 部分覆盖 | [web_model_metadata · real bundled metadata in chinese desktop and mobile](review-3650ace.md#L2185) | F2 E17 | 模型目录的本地载入、合并和失败保留，上游包格式排除 |
| 181 | 实机待验 | [web_model_picker_groups · a late group answer does not move rows under the pointer](review-3650ace.md#L2233) | F9 E17 | S1，模型、连接、手输、选择与登录通知，套餐实机排除 |
| 182 | 实机待验 | [web_model_picker_groups · a late group answer keeps the keyboard highlight](review-3650ace.md#L2234) | F9 E17 | S1，模型、连接、手输、选择与登录通知，套餐实机排除 |
| 183 | 实机待验 | [web_model_picker_groups · group rows are styled like default rows](review-3650ace.md#L2235) | F9 E17 | S1，模型、连接、手输、选择与登录通知，套餐实机排除 |
| 184 | 实机待验 | [web_model_picker_groups · short windows keep the panel off the chip](review-3650ace.md#L2236) | F9 E17 | S1，模型、连接、手输、选择与登录通知，套餐实机排除 |
| 185 | 实机待验 | [web_model_picker_groups · the grouped panel in chinese shows no untranslated chrome](review-3650ace.md#L2237) | F9 E17 | S1，模型、连接、手输、选择与登录通知，套餐实机排除 |
| 186 | 部分覆盖 | [web_model_settings · custom connection key gateway and extra parameters round trip](review-3650ace.md#L2246) | F9 E17 | S1，模型、连接、手输、选择与登录通知，套餐实机排除 |
| 187 | 部分覆盖 | [web_model_settings · empty model and effort restore defaults and custom chatgpt auth is rejected](review-3650ace.md#L2248) | F9 E17 | S1，模型、连接、手输、选择与登录通知，套餐实机排除 |
| 188 | 部分覆盖 | [web_model_settings · model discovery failure keeps custom input and mobile layout fits](review-3650ace.md#L2256) | F9 E17 | S1，模型、连接、手输、选择与登录通知，套餐实机排除 |
| 189 | 部分覆盖 | [web_no_project · conversations pagination pins archives search and keyboard](review-3650ace.md#L2266) | F7 E04 | M1、M2，项目和会话操作，内部摘要缓存和性能排除 |
| 190 | 部分覆盖 | [web_no_project · no project browser turn navigation and restore](review-3650ace.md#L2267) | F7 E03 | G1，首屏、外部更新、历史、重开和草稿隔离 |
| 191 | 部分覆盖 | [web_no_project · pinned conversations activity and sticky section headings](review-3650ace.md#L2268) | F7 E04 | M1、M2，项目和会话操作，内部摘要缓存和性能排除 |
| 192 | 部分覆盖 | [web_no_project · desktop restores selection or starts with no project](review-3650ace.md#L2269) | F7 E03 | G1，首屏、外部更新、历史、重开和草稿隔离 |
| 193 | 部分覆盖 | [web_panels · a mark without a base does not consume a column or replace existing text](review-3650ace.md#L2295) | F8 E16 | T4，PTY 输入、窗口、终端关闭与会话隔离，宿主后端细节排除 |
| 194 | 部分覆盖 | [web_panels · combining marks stay with their base across writes and at the margin](review-3650ace.md#L2297) | F8 E16 | T4，PTY 输入、窗口、终端关闭与会话隔离，宿主后端细节排除 |
| 195 | 部分覆盖 | [web_panels · combining runs stay bounded without advancing or forcing an early wrap](review-3650ace.md#L2298) | F8 E16 | T4，PTY 输入、窗口、终端关闭与会话隔离，宿主后端细节排除 |
| 196 | 部分覆盖 | [web_panels · marks keep the base style and do not displace the next character](review-3650ace.md#L2301) | F8 E16 | T4，PTY 输入、窗口、终端关闭与会话隔离，宿主后端细节排除 |
| 197 | 部分覆盖 | [web_panels · the shell s questions are answered and keys follow its cursor mode](review-3650ace.md#L2302) | F8 E16 | T4，PTY 输入、窗口、终端关闭与会话隔离，宿主后端细节排除 |
| 198 | 实机待验 | [web_polish · a failed turn is read in plain text beside a red mark and retried with a button](review-3650ace.md#L2310) | F10 E08 | G5，重试、停止、刷新与失败反馈 |
| 199 | 实机待验 | [web_polish · a failed turn is tinted as the retry before it was and offers to try again in chinese](review-3650ace.md#L2311) | F10 E08 | G5，重试、停止、刷新与失败反馈 |
| 200 | 实机待验 | [web_polish · a list that goes on past its edge fades there instead of ending on half a row](review-3650ace.md#L2312) | F7 E06 | 三档尺寸与菜单、主题、控件可达性，不做逐像素或动画帧对比 |
| 201 | 实机待验 | [web_polish · a menu opened while the new session page is drawn again stays open](review-3650ace.md#L2313) | F7 E06 | M5，焦点、菜单、快捷键及弹窗，固定操作代替随机穷举 |
| 202 | 实机待验 | [web_polish · a narrow settings window stacks what does not fit side by side](review-3650ace.md#L2314) | F9 E18 | S2、S3，设置保存、提问、自动建议与用量 |
| 203 | 实机待验 | [web_polish · a notice is as wide as its words and not one more outlined box over the input](review-3650ace.md#L2315) | F7 E06 | 三档尺寸与菜单、主题、控件可达性，不做逐像素或动画帧对比 |
| 204 | 实机待验 | [web_polish · a passing notice stands clear of the composer and over the conversation](review-3650ace.md#L2316) | F7 E06 | 三档尺寸与菜单、主题、控件可达性，不做逐像素或动画帧对比 |
| 205 | 实机待验 | [web_polish · a project shows a closed folder when folded and an open one when open](review-3650ace.md#L2317) | F7 E04 | M1、M2，项目和会话操作，内部摘要缓存和性能排除 |
| 206 | 实机待验 | [web_polish · a projects buttons sit at the right of its line not beside its name](review-3650ace.md#L2318) | F7 E04 | M1、M2，项目和会话操作，内部摘要缓存和性能排除 |
| 207 | 实机待验 | [web_polish · a right click on a session or a project opens its menu](review-3650ace.md#L2319) | F7 E06 | M5，焦点、菜单、快捷键及弹窗，固定操作代替随机穷举 |
| 208 | 实机待验 | [web_polish · a runs dots line up with the text and its thread runs through their centres between them](review-3650ace.md#L2320) | F10 E10 | 提问、选择和提交、活动与工具标题 |
| 209 | 实机待验 | [web_polish · enter activates a project row in the sidebar and all projects](review-3650ace.md#L2321) | F7 E04 | M1、M2，项目和会话操作，内部摘要缓存和性能排除 |
| 210 | 实机待验 | [web_polish · models rows wear brand marks and keep lesser actions out of sight](review-3650ace.md#L2322) | F9 E17 | S1，模型、连接、手输、选择与登录通知，套餐实机排除 |
| 211 | 实机待验 | [web_polish · one click on a turns line shows its commands](review-3650ace.md#L2323) | F10 E10 | 提问、选择和提交、活动与工具标题 |
| 212 | 实机待验 | [web_polish · rename project from menu and keyboard keeps the open conversation](review-3650ace.md#L2324) | F7 E04 | M1、M2，项目和会话操作，内部摘要缓存和性能排除 |
| 213 | 实机待验 | [web_polish · settings reads as a preferences window of grouped rows](review-3650ace.md#L2325) | F9 E18 | S2、S3，设置保存、提问、自动建议与用量 |
| 214 | 实机待验 | [web_polish · small things of dialogs and settings read as the rest does](review-3650ace.md#L2326) | F9 E18 | S2、S3，设置保存、提问、自动建议与用量 |
| 215 | 实机待验 | [web_polish · the button that deletes can be read on either theme](review-3650ace.md#L2327) | F9 E18 | S2、S3，设置保存、提问、自动建议与用量 |
| 216 | 实机待验 | [web_polish · the find bar has one close and its buttons are drawn like the rest](review-3650ace.md#L2328) | F7 E05 | W3，查找、切换、历史、命令和时间线 |
| 217 | 实机待验 | [web_polish · the project menu offers every project and ticks the one in use](review-3650ace.md#L2329) | F7 E04 | M1、M2，项目和会话操作，内部摘要缓存和性能排除 |
| 218 | 实机待验 | [web_polish · the send button steps back while there is nothing to send](review-3650ace.md#L2330) | F10 E07 | 消息输入、草稿、列表续行、组合输入与历史 |
| 219 | 实机待验 | [web_polish · the side panel has its tabs in its header and never opens on an empty preview](review-3650ace.md#L2331) | F8 E13 | W1，工作台焦点、侧栏和文件导航 |
| 220 | 实机待验 | [web_polish · the switchers enter mark is on the row enter would open](review-3650ace.md#L2332) | F7 E05 | W3，查找、切换、历史、命令和时间线 |
| 221 | 实机待验 | [web_polish · the theme is chosen with the rest of the appearance](review-3650ace.md#L2333) | F9 E18 | S2、S3，设置保存、提问、自动建议与用量 |
| 222 | 实机待验 | [web_polish · the window edges are not drag regions under an open dialog or menu](review-3650ace.md#L2334) | F11 E20 | X1、X2，窗口尺寸、焦点和主题，其他系统及各 DPI 组合排除 |
| 223 | 实机待验 | [web_polish · what a turn changed sits with its answer above its copy and time](review-3650ace.md#L2335) | F10 E09 | W4，流式事件、阅读位置、工作折叠和回到底部 |
| 224 | 实机待验 | [web_polish · what the person sent is a bubble on the right as wide as its words](review-3650ace.md#L2336) | F10 E09 | W4，流式事件、阅读位置、工作折叠和回到底部 |
| 225 | 实机待验 | [web_polish · while the model works its line stays at the foot and what it says comes in above it](review-3650ace.md#L2337) | F10 E09 | W4，流式事件、阅读位置、工作折叠和回到底部 |
| 226 | 部分覆盖 | [web_polish · a gateway is not taken for the service its endpoint once named](review-3650ace.md#L2338) | F9 E17 | S1，模型、连接、手输、选择与登录通知，套餐实机排除 |
| 227 | 部分覆盖 | [web_polish · a message without a model opens the way to connect one and stays](review-3650ace.md#L2340) | F7 E01 | 首次连接、工作区和新会话引导 |
| 228 | 部分覆盖 | [web_polish · a working conversation is seen in a folded project and its dot never covers a title](review-3650ace.md#L2343) | F7 E04 | M1、M2，项目和会话操作，内部摘要缓存和性能排除 |
| 229 | 部分覆盖 | [web_polish · folded conversations show working then unread until reviewed](review-3650ace.md#L2344) | F7 E04 | M1、M2，项目和会话操作，内部摘要缓存和性能排除 |
| 230 | 部分覆盖 | [web_polish · the model picker says names as people do and which service offers each](review-3650ace.md#L2345) | F9 E17 | S1，模型、连接、手输、选择与登录通知，套餐实机排除 |
| 231 | 部分覆盖 | [web_polish · work folds on its own side of a message sent meanwhile however the session is opened](review-3650ace.md#L2346) | F10 E09 | W4，流式事件、阅读位置、工作折叠和回到底部 |
| 232 | 部分覆盖 | [web_preview · document layout and responsive chrome](review-3650ace.md#L2352) | F8 E14 | W2，文件预览、媒体类型和隔离来源 |
| 233 | 部分覆盖 | [web_preview · image symlink with document name uses server type](review-3650ace.md#L2354) | F8 E14 | W2，文件预览、媒体类型和隔离来源 |
| 234 | 部分覆盖 | [web_preview · reply image opens popup with keyboard without changing sidebar](review-3650ace.md#L2356) | F10 E12 | M4、D3、D4，图片展示、保存、流式加载与切图 |
| 235 | 部分覆盖 | [web_progress · chinese label and mobile layout](review-3650ace.md#L2362) | F9 E18 | S2、S3，设置保存、提问、自动建议与用量 |
| 236 | 部分覆盖 | [web_progress · failed save leaves the switch as it was](review-3650ace.md#L2364) | F9 E18 | S2、S3，设置保存、提问、自动建议与用量 |
| 237 | 部分覆盖 | [web_progress · on by default and switches without a cost question](review-3650ace.md#L2366) | F9 E18 | S2、S3，设置保存、提问、自动建议与用量 |
| 238 | 部分覆盖 | [web_rewind_compatibility · old service does not substitute the latest checkpoint for an unrecorded earlier one](review-3650ace.md#L2380) | F4 E08 | W4，快照、文件回退、指定检查点和失败处理，旧版私有接口排除 |
| 239 | 部分覆盖 | [web_rewind_compatibility · old service no changes is not reported as a preview failure](review-3650ace.md#L2381) | F4 E08 | W4，快照、文件回退、指定检查点和失败处理，旧版私有接口排除 |
| 240 | 部分覆盖 | [web_rewind_compatibility · old service previews the selected checkpoint and rewinds real files](review-3650ace.md#L2382) | F4 E08 | W4，快照、文件回退、指定检查点和失败处理，旧版私有接口排除 |
| 241 | 部分覆盖 | [web_saved_model_lists · the card names its two states and uses the apps own switches](review-3650ace.md#L2393) | F9 E17 | S1，模型、连接、手输、选择与登录通知，套餐实机排除 |
| 242 | 部分覆盖 | [web_saved_model_lists · turning a model on keeps focus and scroll](review-3650ace.md#L2398) | F9 E17 | S1，模型、连接、手输、选择与登录通知，套餐实机排除 |
| 243 | 部分覆盖 | [web_sent_files · a message offers copy and undo but no edit](review-3650ace.md#L2402) | F10 E11 | W5，附件归属、异步返回和移除 |
| 244 | 部分覆盖 | [web_sent_files · image only message has no placeholder bubble](review-3650ace.md#L2404) | F10 E11 | W5，附件归属、异步返回和移除 |
| 245 | 部分覆盖 | [web_sent_files · images wrap above files and text live and after reload](review-3650ace.md#L2405) | F10 E11 | W5，附件归属、异步返回和移除 |
| 246 | 部分覆盖 | [web_sent_files · old messages multiple references and images render without metadata](review-3650ace.md#L2406) | F10 E11 | W5，附件归属、异步返回和移除 |
| 247 | 部分覆盖 | [web_sent_files · sent file and text are separate live after reload and reopening](review-3650ace.md#L2409) | F10 E11 | W5，附件归属、异步返回和移除 |
| 248 | 部分覆盖 | [web_server_extras · sessions are pinned and archived and the sidebar lists every project](review-3650ace.md#L2417) | F7 E04 | M1、M2，项目和会话操作，内部摘要缓存和性能排除 |
| 249 | 部分覆盖 | [web_server_extras · sidebar assembles only visible rows](review-3650ace.md#L2419) | F7 E04 | M1、M2，项目和会话操作，内部摘要缓存和性能排除 |
| 250 | 部分覆盖 | [web_server_extras · sidebar skips unrelated histories and reuses unchanged summaries](review-3650ace.md#L2420) | F7 E04 | M1、M2，项目和会话操作，内部摘要缓存和性能排除 |
| 251 | 部分覆盖 | [web_service_tier · chatgpt hint and mobile layout](review-3650ace.md#L2424) | F9 E17 | S1，模型、连接、手输、选择与登录通知，套餐实机排除 |
| 252 | 部分覆盖 | [web_sessions · browser session switching](review-3650ace.md#L2431) | F7 E03 | G1，首屏、外部更新、历史、重开和草稿隔离 |
| 253 | 部分覆盖 | [web_slow_service · current conversation tracks the stream even when the overview is stale](review-3650ace.md#L2444) | F7 E03 | G1，首屏、外部更新、历史、重开和草稿隔离 |
| 254 | 部分覆盖 | [web_slow_service · new conversation uses the open session project while the sidebar loads](review-3650ace.md#L2452) | F7 E03 | G1，首屏、外部更新、历史、重开和草稿隔离 |
| 255 | 部分覆盖 | [web_snapshot_wait · show skipped snapshot for a completed command](review-3650ace.md#L2465) | F4 E08 | W4，快照、文件回退、指定检查点和失败处理，旧版私有接口排除 |
| 256 | 部分覆盖 | [web_streamed_images · failed image fallback stays stable during streaming](review-3650ace.md#L2473) | F10 E12 | M4、D3、D4，图片展示、保存、流式加载与切图 |
| 257 | 部分覆盖 | [web_streamed_images · image already shown at block end does not revert when text resumes](review-3650ace.md#L2474) | F10 E12 | M4、D3、D4，图片展示、保存、流式加载与切图 |
| 258 | 部分覆盖 | [web_streamed_images · multiple and repeated images keep their own nodes](review-3650ace.md#L2475) | F10 E12 | M4、D3、D4，图片展示、保存、流式加载与切图 |
| 259 | 部分覆盖 | [web_streamed_images · reply image loads before stream ends and keeps its node](review-3650ace.md#L2477) | F10 E12 | M4、D3、D4，图片展示、保存、流式加载与切图 |
| 260 | 部分覆盖 | [web_streamed_images · streamed image survives source deletion and path reuse](review-3650ace.md#L2478) | F10 E12 | M4、D3、D4，图片展示、保存、流式加载与切图 |
| 261 | 部分覆盖 | [web_suggestions · global consent and mobile layout for next question](review-3650ace.md#L2488) | F9 E18 | S2、S3，设置保存、提问、自动建议与用量 |
| 262 | 部分覆盖 | [web_suggestions · ime temporarily hides suggestions and escape dismisses them](review-3650ace.md#L2491) | F10 E07 | 消息输入、草稿、列表续行、组合输入与历史 |
| 263 | 部分覆盖 | [web_suggestions · real session navigation and reload reuse the same model result](review-3650ace.md#L2495) | F9 E18 | S2、S3，设置保存、提问、自动建议与用量 |
| 264 | 部分覆盖 | [web_timeline · find fetches old work and stale pages cannot overwrite a session](review-3650ace.md#L2511) | F7 E05 | W3，查找、切换、历史、命令和时间线 |
| 265 | 部分覆盖 | [web_timeline · find reveals matches inside both scroll areas](review-3650ace.md#L2512) | F7 E05 | W3，查找、切换、历史、命令和时间线 |
| 266 | 部分覆盖 | [web_timeline · find searches the conversation that replaced the one on screen](review-3650ace.md#L2513) | F7 E05 | W3，查找、切换、历史、命令和时间线 |
| 267 | 部分覆盖 | [web_timeline · long chat groups preview list keyboard and mobile](review-3650ace.md#L2516) | F7 E05 | W3，查找、切换、历史、命令和时间线 |
| 268 | 部分覆盖 | [web_timeline · turn previews jump follow scroll and clear](review-3650ace.md#L2518) | F7 E05 | W3，查找、切换、历史、命令和时间线 |
| 269 | 部分覆盖 | [web_timeline · finishing a reply keeps the reading position or follows the bottom](review-3650ace.md#L2519) | F10 E09 | W4，流式事件、阅读位置、工作折叠和回到底部 |
| 270 | 部分覆盖 | [web_timeline · history replay scrolls only once](review-3650ace.md#L2520) | F10 E09 | W4，流式事件、阅读位置、工作折叠和回到底部 |
| 271 | 部分覆盖 | [web_timeline · last turn jump finishes when an image loads mid scroll](review-3650ace.md#L2521) | F10 E09 | W4，流式事件、阅读位置、工作折叠和回到底部 |
| 272 | 部分覆盖 | [web_timeline · live output does not drag reader back to bottom](review-3650ace.md#L2522) | F10 E09 | W4，流式事件、阅读位置、工作折叠和回到底部 |
| 273 | 部分覆盖 | [web_timeline · rapid recall shares a page request and never replaces new typing](review-3650ace.md#L2524) | F10 E07 | 消息输入、草稿、列表续行、组合输入与历史 |
| 274 | 部分覆盖 | [web_timeline · up recalls unloaded session inputs before other sessions without rendering work](review-3650ace.md#L2525) | F10 E07 | 消息输入、草稿、列表续行、组合输入与历史 |
| 275 | 部分覆盖 | [web_timeline · wheel interrupts a timeline jump](review-3650ace.md#L2526) | F7 E05 | W3，查找、切换、历史、命令和时间线 |
| 276 | 部分覆盖 | [web_timeline · work and output have independent bounded scroll areas](review-3650ace.md#L2527) | F10 E09 | W4，流式事件、阅读位置、工作折叠和回到底部 |
| 277 | 实机待验 | [web_toasts · a finished session notice leads with a check and offers to open it](review-3650ace.md#L2531) | F7 E04 | 消息提示、撤销与遮挡，逐帧动效排除 |
| 278 | 实机待验 | [web_toasts · default notice has three seconds to read and follows theme](review-3650ace.md#L2532) | F7 E04 | 消息提示、撤销与遮挡，逐帧动效排除 |
| 279 | 实机待验 | [web_toasts · existing toast is raised when a modal opens and does not take focus](review-3650ace.md#L2533) | F7 E04 | 消息提示、撤销与遮挡，逐帧动效排除 |
| 280 | 实机待验 | [web_toasts · hover and keyboard focus pause notifications](review-3650ace.md#L2534) | F7 E04 | 消息提示、撤销与遮挡，逐帧动效排除 |
| 281 | 实机待验 | [web_toasts · long notification fits mobile and is visible above settings](review-3650ace.md#L2535) | F7 E04 | 消息提示、撤销与遮挡，逐帧动效排除 |
| 282 | 实机待验 | [web_toasts · notification stays above settings and nested questions and survives removal](review-3650ace.md#L2536) | F7 E04 | 消息提示、撤销与遮挡，逐帧动效排除 |
| 283 | 部分覆盖 | [web_tool_titles · a long sentence from the model gives way to the clock beside it](review-3650ace.md#L2540) | F10 E10 | 提问、选择和提交、活动与工具标题 |
| 284 | 部分覆盖 | [web_tool_titles · a question left for later skipped or from an older service reads plainly](review-3650ace.md#L2541) | F10 E10 | 提问、选择和提交、活动与工具标题 |
| 285 | 部分覆盖 | [web_tool_titles · a question waits as a sentence and its answer is the persons reply](review-3650ace.md#L2542) | F10 E10 | 提问、选择和提交、活动与工具标题 |
| 286 | 部分覆盖 | [web_tool_titles · description is the step title and click or keyboard reveals exact source and output](review-3650ace.md#L2545) | F10 E10 | 提问、选择和提交、活动与工具标题 |
| 287 | 部分覆盖 | [web_tool_titles · the answers are one bubble that shows two lines of a long question](review-3650ace.md#L2548) | F10 E10 | 提问、选择和提交、活动与工具标题 |
| 288 | 部分覆盖 | [web_tool_titles · the work folds on each side of an answer and waiting for it is not work](review-3650ace.md#L2549) | F10 E10 | 提问、选择和提交、活动与工具标题 |
| 289 | 部分覆盖 | [web_tool_titles · wait by id and its skip list the original questions](review-3650ace.md#L2550) | F10 E10 | 提问、选择和提交、活动与工具标题 |
| 290 | 部分覆盖 | [web_tool_titles · waiting for an answer is said in the language of the interface](review-3650ace.md#L2551) | F10 E10 | 提问、选择和提交、活动与工具标题 |
| 291 | 部分覆盖 | [web_ui · closing either search aborts the pending fetch](review-3650ace.md#L2556) | F7 E05 | W3，查找、切换、历史、命令和时间线 |
| 292 | 部分覆盖 | [web_ui · late overview refresh does not replace a turn diff](review-3650ace.md#L2557) | F8 E15 | 差异视图、刷新与选择 |
| 293 | 部分覆盖 | [web_ui · palette keyboard groups search race and no model command](review-3650ace.md#L2559) | F7 E05 | W3，查找、切换、历史、命令和时间线 |
| 294 | 部分覆盖 | [web_ui · quick command refreshes changes once](review-3650ace.md#L2560) | F8 E15 | 差异视图、刷新与选择 |
| 295 | 部分覆盖 | [web_ui · slow attachment survives switch away and back before completion](review-3650ace.md#L2562) | F10 E11 | W5，附件归属、异步返回和移除 |
| 296 | 部分覆盖 | [web_ui · switcher does not offer no project as a project](review-3650ace.md#L2563) | F7 E05 | W3，查找、切换、历史、命令和时间线 |
| 297 | 部分覆盖 | [web_ui · code toolbar preserves wrap focus scroll selection and original copy](review-3650ace.md#L2564) | F10 E09 | W2、W4，流式排版、代码、数学及局部滚动 |
| 298 | 部分覆盖 | [web_ui · diff split wrap folds current file and live refresh position](review-3650ace.md#L2565) | F8 E15 | 差异视图、刷新与选择 |
| 299 | 部分覆盖 | [web_ui · file link style does not style type icons as code or reserve menu space](review-3650ace.md#L2566) | F8 E14 | G6，表格选区和链接操作 |
| 300 | 部分覆盖 | [web_ui · local link type icons are escaped local svg](review-3650ace.md#L2567) | F8 E14 | G6，表格选区和链接操作 |
| 301 | 部分覆盖 | [web_ui · markdown fence preview source and copy while streaming](review-3650ace.md#L2568) | F10 E09 | W2、W4，流式排版、代码、数学及局部滚动 |
| 302 | 部分覆盖 | [web_ui · preview is readonly capped authenticated and root restricted](review-3650ace.md#L2570) | F8 E14 | W2，文件预览、媒体类型和隔离来源 |
| 303 | 部分覆盖 | [web_ui · streamed text blocks share markdown fences](review-3650ace.md#L2572) | F10 E09 | W2、W4，流式排版、代码、数学及局部滚动 |
| 304 | 实机待验 | [web_ui · interface visual fixtures](review-3650ace.md#L2574) | F7 E06 | 三档尺寸与菜单、主题、控件可达性，不做逐像素或动画帧对比 |
| 305 | 实机待验 | [web_ui · pointer panel resize persists and keyboard reset](review-3650ace.md#L2575) | F7 E06 | 三档尺寸与菜单、主题、控件可达性，不做逐像素或动画帧对比 |
| 306 | 实机待验 | [web_ui · reading position resize latest and mobile layout](review-3650ace.md#L2576) | F7 E06 | 三档尺寸与菜单、主题、控件可达性，不做逐像素或动画帧对比 |
| 307 | 实机待验 | [web_ui · table selection tolerates drag past first letter but allows crossing columns](review-3650ace.md#L2577) | F8 E14 | G6，表格选区和链接操作 |
| 308 | 部分覆盖 | [web_usage · usage page opens on the service in use and keeps a plan apart from money spent](review-3650ace.md#L2584) | F9 E18 | S2、S3，设置保存、提问、自动建议与用量 |
| 309 | 部分覆盖 | [web_user_input · phone starts with one line and keeps long options readable](review-3650ace.md#L2592) | F10 E10 | 提问、选择和提交、活动与工具标题 |
| 310 | 部分覆盖 | [web_workbench · a commit message being written survives staging and goes once committed](review-3650ace.md#L2599) | F8 E15 | 分支、暂存和本地提交，文件与分支名保持原样 |
| 311 | 部分覆盖 | [web_workbench · a turn says what it is doing](review-3650ace.md#L2600) | F10 E10 | 提问、选择和提交、活动与工具标题 |
| 312 | 部分覆盖 | [web_workbench · activity shows what runs and reviewing folds cards away with undo](review-3650ace.md#L2601) | F7 E04 | M1、M2，项目和会话操作，内部摘要缓存和性能排除 |
| 313 | 部分覆盖 | [web_workbench · closed csv preview skips localization until reopened](review-3650ace.md#L2602) | F8 E14 | W2，文件预览、媒体类型和隔离来源 |
| 314 | 部分覆盖 | [web_workbench · context settings are opt in and save current or new defaults](review-3650ace.md#L2603) | F9 E18 | S2、S3，设置保存、提问、自动建议与用量 |
| 315 | 部分覆盖 | [web_workbench · drive paths are navigable and match git in changed files](review-3650ace.md#L2604) | F8 E15 | 分支、暂存和本地提交，文件与分支名保持原样 |
| 316 | 部分覆盖 | [web_workbench · files shows its folder as steps and keeps it when a file is opened and closed](review-3650ace.md#L2605) | F8 E13 | W1，工作台焦点、侧栏和文件导航 |
| 317 | 部分覆盖 | [web_workbench · git names an untracked file as a person would and offers the commit once something is staged](review-3650ace.md#L2606) | F8 E15 | 分支、暂存和本地提交，文件与分支名保持原样 |
| 318 | 部分覆盖 | [web_workbench · native and page search use the same switcher](review-3650ace.md#L2607) | F7 E05 | W3，查找、切换、历史、命令和时间线 |
| 319 | 部分覆盖 | [web_workbench · overview commits shows the branch and settings is one window](review-3650ace.md#L2608) | F8 E15 | 分支、暂存和本地提交，文件与分支名保持原样 |
| 320 | 部分覆盖 | [web_workbench · port change restores text attachments preferences and session](review-3650ace.md#L2609) | F7 E03 | G1，首屏、外部更新、历史、重开和草稿隔离 |
| 321 | 部分覆盖 | [web_workbench · preview uses different cookie host and blocks service origin](review-3650ace.md#L2610) | F8 E14 | W2，文件预览、媒体类型和隔离来源 |
| 322 | 部分覆盖 | [web_workbench · skill settings keep shared skills read only and separate from project](review-3650ace.md#L2611) | F5 E18 | T4，MCP、ACP 和技能配置，安装版路径独立 |
| 323 | 部分覆盖 | [web_workbench · the git panel of a folder outside a repository explains and offers nothing to retry](review-3650ace.md#L2612) | F8 E15 | 分支、暂存和本地提交，文件与分支名保持原样 |
| 324 | 部分覆盖 | [web_workbench · workbench panels file csv git and safe review](review-3650ace.md#L2613) | F8 E14 | W2，文件预览、媒体类型和隔离来源 |
| 325 | 实机待验 | [web_workbench · delayed stream greeting does not steal workbench focus](review-3650ace.md#L2614) | F7 E06 | M5，焦点、菜单、快捷键及弹窗，固定操作代替随机穷举 |
| 326 | 实机待验 | [web_workbench · remapped shortcut replaces default and handles document events](review-3650ace.md#L2615) | F7 E06 | M5，焦点、菜单、快捷键及弹窗，固定操作代替随机穷举 |
| 327 | 实机待验 | [web_workbench · sidebar refresh keeps keyboard focus](review-3650ace.md#L2616) | F7 E06 | M5，焦点、菜单、快捷键及弹窗，固定操作代替随机穷举 |
| 328 | 实机待验 | [web_workbench · sidebar updates skip translated history](review-3650ace.md#L2617) | F7 E06 | M5，焦点、菜单、快捷键及弹窗，固定操作代替随机穷举 |
| 329 | 部分覆盖 | [web_workbench · more terminals than fit keep the one in use in sight and show no scrollbar](review-3650ace.md#L2618) | F8 E16 | T4，PTY 输入、窗口、终端关闭与会话隔离，宿主后端细节排除 |
| 330 | 实机待验 | [winpty · dispose waits for a late watcher before releasing the process](review-3650ace.md#L2623) | F8 E16 | T4，PTY 输入、窗口、终端关闭与会话隔离，宿主后端细节排除 |
| 331 | 实机待验 | [winpty · paste handles backpressure and times out only when full](review-3650ace.md#L2624) | F8 E16 | T4，PTY 输入、窗口、终端关闭与会话隔离，宿主后端细节排除 |
| 332 | 实机待验 | [winpty · windows nonempty input pipe accepts part of a full size paste](review-3650ace.md#L2625) | F8 E16 | T4，PTY 输入、窗口、终端关闭与会话隔离，宿主后端细节排除 |
| 333 | 部分覆盖 | [workbench · app inbox keeps outcomes and usage is local](review-3650ace.md#L2631) | F7 E04 | M1、M2，项目和会话操作，内部摘要缓存和性能排除 |
| 334 | 部分覆盖 | [workbench · mcp quotes advanced settings and skill management](review-3650ace.md#L2638) | F5 E18 | T4，MCP、ACP 和技能配置，安装版路径独立 |
| 335 | 实机待验 | [workbench · windows folder and editor share the system launcher](review-3650ace.md#L2640) | F8 E13 | M3、D2，受限路径与系统打开，Finder、Linux 启动器实机排除 |
| 336 | 部分覆盖 | [workbench · terminal interaction interrupt and owner isolation](review-3650ace.md#L2655) | F8 E16 | T4，PTY 输入、窗口、终端关闭与会话隔离，宿主后端细节排除 |
| 337 | 部分覆盖 | [worktree_files · external zip menu offers only reveal and copy](review-3650ace.md#L2674) | F8 E13 | M3、D2，受限路径与系统打开，Finder、Linux 启动器实机排除 |
| 338 | 待核对 | [runtime · opening a session running elsewhere leaves its transcript alone](review-3650ace.md#L2705) | F7 E03 | G1，首屏、外部更新、历史、重开和草稿隔离 |
| 339 | 待核对 | [desktop_notice_page · notice distinguishes chinese variants and localizes controls](review-3650ace.md#L2715) | F11 E20 | 宿主通知和徽章，语言落点，其他设备的提示音及系统呈现排除 |
| 340 | 待核对 | [server · language packs are served from compressed startup snapshots](review-3650ace.md#L2718) | F9 E18 | G6，首选语言、本地词表与内容保护，原版翻译工具实现排除 |
| 341 | 待核对 | [question_settings · proactive questions and mobile layout](review-3650ace.md#L2724) | F9 E18 | S2、S3，设置保存、提问、自动建议与用量 |
| 342 | 待核对 | [question_settings · proactive questions without an open conversation](review-3650ace.md#L2725) | F9 E18 | S2、S3，设置保存、提问、自动建议与用量 |
| 343 | 待核对 | [web_branch_picker · branch names are not translated as controls](review-3650ace.md#L2727) | F8 E15 | 分支、暂存和本地提交，文件与分支名保持原样 |
| 344 | 待核对 | [web_model_picker · existing chatgpt signin refreshes composer before showing ready](review-3650ace.md#L2729) | F2 E17 | S1，供应商协议离线核对，登录、SDK 释放见 G4 |
| 345 | 待核对 | [web_timeline · language change updates open timeline and keeps the original excerpt](review-3650ace.md#L2736) | F9 E18 | G6，首选语言、本地词表与内容保护，原版翻译工具实现排除 |
| 346 | 待核对 | [web_ui · table selection from either margin tracks the row](review-3650ace.md#L2737) | F8 E14 | G6，表格选区和链接操作 |
| 347 | 待核对 | [web_ui · table selection in file preview](review-3650ace.md#L2738) | F8 E14 | G6，表格选区和链接操作 |
| 348 | 待核对 | [web_ui · table selection in context drawer](review-3650ace.md#L2739) | F8 E14 | G6，表格选区和链接操作 |
| 349 | 待核对 | [web_languages · switch languages without reloading or translating content](review-3650ace.md#L2740) | F9 E18 | G6，首选语言、本地词表与内容保护，原版翻译工具实现排除 |
| 350 | 待核对 | [web_languages · packs load locally and keep placeholders](review-3650ace.md#L2741) | F9 E18 | G6，首选语言、本地词表与内容保护，原版翻译工具实现排除 |
| 351 | 待核对 | [web_languages · runtime language change keeps state and refreshes dynamic labels](review-3650ace.md#L2742) | F9 E18 | G6，首选语言、本地词表与内容保护，原版翻译工具实现排除 |
| 352 | 待核对 | [web_languages · first visit uses browser preference but saved choice wins](review-3650ace.md#L2743) | F9 E18 | G6，首选语言、本地词表与内容保护，原版翻译工具实现排除 |
| 353 | 待核对 | [web_languages · delayed startup pack updates existing controls and first settings render](review-3650ace.md#L2744) | F9 E18 | G6，首选语言、本地词表与内容保护，原版翻译工具实现排除 |
| 354 | 待核对 | [web_languages · german controls do not translate code or filenames](review-3650ace.md#L2745) | F9 E18 | G6，首选语言、本地词表与内容保护，原版翻译工具实现排除 |
| 355 | 待核对 | [web_languages · english keeps browser region](review-3650ace.md#L2746) | F9 E18 | G6，首选语言、本地词表与内容保护，原版翻译工具实现排除 |
| 356 | 待核对 | [web_languages · invalid connection region shows localized example](review-3650ace.md#L2747) | F9 E17 | S1，模型、连接、手输、选择与登录通知，套餐实机排除 |
| 357 | 待核对 | [web_locales · web catalogs match source](review-3650ace.md#L2748) | F9 E18 | G6，首选语言、本地词表与内容保护，原版翻译工具实现排除 |
| 358 | 待核对 | [web_locales · detect unregistered or untranslated label](review-3650ace.md#L2749) | F9 E18 | G6，首选语言、本地词表与内容保护，原版翻译工具实现排除 |
| 359 | 待核对 | [web_locales · translate missing keys without overwriting on bad input](review-3650ace.md#L2750) | F9 E18 | G6，首选语言、本地词表与内容保护，原版翻译工具实现排除 |
| 360 | 待核对 | [web_locales · connection examples match the address fields](review-3650ace.md#L2751) | F9 E17 | S1，模型、连接、手输、选择与登录通知，套餐实机排除 |
| 361 | 待核对 | [config_schema · bash timeout schema matches runtime bounds](review-3650ace.md#L2752) | F4 E16 | Bash、脚本解析和运行时超时范围，见 G2 |
| 362 | 待核对 | [terminal · the palette is drawn as it is where the terminal draws every colour](review-3650ace.md#L2753) | F6 | T4，终端恢复、输入、问题卡片、链接和剪贴板，模拟器及 macOS 实机排除 |
| 363 | 待核对 | [tui · a clipboard that cannot be read is not an empty one](review-3650ace.md#L2754) | F6 | T4，终端恢复、输入、问题卡片、链接和剪贴板，模拟器及 macOS 实机排除 |
| 364 | 待核对 | [tui · a link can be clicked where rich takes the terminal for a legacy windows console](review-3650ace.md#L2755) | F6 | T4，终端恢复、输入、问题卡片、链接和剪贴板，模拟器及 macOS 实机排除 |
| 365 | 待核对 | [tui · a link is opened by the desktop where there is one](review-3650ace.md#L2756) | F6 | T4，终端恢复、输入、问题卡片、链接和剪贴板，模拟器及 macOS 实机排除 |
| 366 | 待核对 | [tui · a paste without text attaches the clipboard image or says why not](review-3650ace.md#L2757) | F6 | T4，终端恢复、输入、问题卡片、链接和剪贴板，模拟器及 macOS 实机排除 |
| 367 | 待核对 | [tui · an empty paste in the terminal puts the image in the input](review-3650ace.md#L2758) | F6 | T4，终端恢复、输入、问题卡片、链接和剪贴板，模拟器及 macOS 实机排除 |
| 368 | 待核对 | [user_input · terminal card lists the choices once it is left](review-3650ace.md#L2759) | F6 | T4，终端恢复、输入、问题卡片、链接和剪贴板，模拟器及 macOS 实机排除 |
| 369 | 待核对 | [web_preview · link copy stays reachable in a scrollable table header](review-3650ace.md#L2760) | F8 E14 | G6，表格选区和链接操作 |
| 370 | 待核对 | [web_retry · manual retry survives reload and can fail again or stop](review-3650ace.md#L2761) | F10 E08 | G5，重试、停止、刷新与失败反馈 |
| 371 | 待核对 | [web_signin_notice · signin notice scrolls into view](review-3650ace.md#L2762) | F9 E17 | S1，模型、连接、手输、选择与登录通知，套餐实机排除 |
