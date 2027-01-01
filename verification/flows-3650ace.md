# BloodHand 前端交互回归

对照 FreeHand 0.2.2 Preview 的 `3650ace04a9d71e786bea5e60e77171f7be65fb5`，使用 Blood 0.0.26。测试在独立的项目和数据目录内运行。保留 BloodHand 自有标识、独立存储与 Windows 标题栏。

## 从官方源码到运行中的界面

| 对照依据 | 必须保留的状态变化 | 本地实现和复验 |
| --- | --- | --- |
| [活动卡片](https://github.com/microsoft/FreeHand/blob/3650ace04a9d71e786bea5e60e77171f7be65fb5/src/freehand/web/workbench.js#L907) | 有问题先显示待回答。没有运行任务但有未读时优先待查看。手动选择的页签不随刷新跳转，最后一个问题消失时退出待回答页 | [状态和目标会话](../web/src/activity.blood) · [视图](../web/src/activity_view.blood) · [状态转换测试](../web/src/activity_tests.blood) |
| [侧栏计数与会话菜单](https://github.com/microsoft/FreeHand/blob/3650ace04a9d71e786bea5e60e77171f7be65fb5/src/freehand/web/app.js#L4261) | 当前会话使用实时运行和提问状态。批量已读按可见分类和更新时间限定对象。失败会话查看后仍留在全部 | [版本校验](../src/review.blood) · [活动数据](../src/activity_view.blood) · [已读回归](../src/review_tests.blood) |
| [会话内查找](https://github.com/microsoft/FreeHand/blob/3650ace04a9d71e786bea5e60e77171f7be65fb5/src/freehand/web/app.js#L8013) | 默认查找对话，未命中时可扩至执行过程。搜索折叠输出会打开对应工作记录。Esc 关闭，Enter、Shift+Enter、Ctrl+G 和 Ctrl+Shift+G 跳转 | [查找栏](../web/src/find_bar.blood) · [匹配与定位](../web/src/reading.blood) · [回归](../web/src/reading_tests.blood) |
| [回到最新与查找栏](https://github.com/microsoft/FreeHand/blob/3650ace04a9d71e786bea5e60e77171f7be65fb5/src/freehand/web/app.css#L348) | 缩小窗口时仍能看到最后一条回复的操作。向上阅读后保持位置，点击输入框上方的按钮才重新跟随 | [跟随逻辑](../web/src/reading_position.blood) · [浏览器几何检查](../bench/src/browser_driver.blood) |
| [输入栏](https://github.com/microsoft/FreeHand/blob/3650ace04a9d71e786bea5e60e77171f7be65fb5/src/freehand/web/app.js#L3152) · [下一问](https://github.com/microsoft/FreeHand/blob/3650ace04a9d71e786bea5e60e77171f7be65fb5/src/freehand/web/app.css#L724) | 有输入时可以插入，空输入时可以停止。附件读取中禁用发送。下一问贴合占位符，Tab 写入草稿 | [输入栏](../web/src/ui.blood) · [附件状态](../web/src/input_card_tests.blood) · [下一问](../web/src/suggestion.blood) |
| [代码块](https://github.com/microsoft/FreeHand/blob/3650ace04a9d71e786bea5e60e77171f7be65fb5/src/freehand/web/md.js#L326) · [模型图标](https://github.com/microsoft/FreeHand/blob/3650ace04a9d71e786bea5e60e77171f7be65fb5/src/freehand/web/app.js#L3517) | 语言和工具分开，换行与复制放在右侧，Markdown 保留原文和渲染结果。深色下保留彩色标识原色 | [代码块](../web/src/transcript.blood) · [Markdown 测试](../web/src/work_markdown_tests.blood) · [样式](../assets/style.css) |

## 浏览器实测

[入口与场景](../bench/src/browser_scenarios.blood)直接操作 Edge 的页面节点和键盘，读取实际边界、辅助功能值与 DOM 状态。独立浏览器资料目录由本次运行创建。调试端口只绑定本机。测试在临时 Git 仓库写入两轮中文对话、带独立输出文件的失败命令、Markdown 和 CSV，使用 BloodHand 服务自己的加载、存储和上传路径。消息内容是[固定样本](../bench/src/browser_fixtures.blood)，不发模型请求，不更改系统剪贴板。

- 新建页检查禁用态，打开项目和模型选择器，再展开空工作台。
- 从活动进入两轮对话，核对两组回复时间与分支按钮，展开失败输出，再折叠。
- 标为未读、全部已读、撤销、重新打开，确认计数随操作变化。特别检查首次刷新迟到时不切走当前筛选。
- 取消编辑标题，输入草稿，通过 Ctrl+K 搜索活动。用两级菜单进入上下文，打开文件树，筛选并切换 Markdown 源码，切换 Git 与预览后读取提交说明。
- 打开通用、外观、快捷键、模型、上下文、技能、MCP、用量、工作区、回收站、关于。检查主题选中状态和快捷键数量。仅在测试项目上传并移除本地文件，读取输入框原值。
- 切换代码换行，从正文查找进入折叠的命令输出，再切回正文范围。刷新后读取保留的主题、时间和草稿。滚轮上翻、改变窗口尺寸、点击回到底部，比较末条操作和输入框边界。
- 在宽度 1440、1024、390、320 CSS 像素下检查标题、模型、输入框、发送、查找与活动。检查页面宽度及关键按钮边界。视口检查不涵盖所有设备、字体和缩放组合。

[逐组结果](flows-3650ace/passed.json) · [构建与回归摘要](flows-3650ace/result.json) · [会话](flows-3650ace/thread-1440.png) · [活动](flows-3650ace/drawer-1440.png) · [窄屏](flows-3650ace/thread-320.png) · [深色](flows-3650ace/theme-dark.png) · [浅色](flows-3650ace/theme-light.png)

## Windows 快捷方式

使用隔离的 `BLOODHAND_HOME` 启动现有快捷方式。用 Windows 辅助功能树从“活动 → 全部”打开浏览器写入的 Orbit Review，确认两组复制、分支、时间和“保留草稿”。会话菜单手动标为未读后检查“活动 待查看 1”。在活动中全部标为已查看，确认“都看过了”，跨过多次刷新再查计数已消失。从设置的关于页完全退出，验证宿主与服务进程已结束。

另启临时项目与空配置目录，在独立工作区用 Magpie 的 DeepSeek V4.1 Flash、High 发送“你好👋，请只回复「收到」。”。运行时辅助功能树出现“活动 运行中 1”“正在思考”和“停止”。完成后显示“收到”、复制、分支、17:34 和空输入框的发送按钮，运行数清空。点击分支后，原始目录和新目录各保留一条用户消息、回复和结束记录。新标题使用官方 `(branch)` 后缀。退出后没有遗留这两个窗口的本机服务。

本轮实测的是应用内未读数。Windows 前后台通知和任务栏图标的实测依据见[消息与提醒](replies-3650ace.md)，这次保留宿主原有实现并运行桌面回归。其他交互仍可按[工作台实测](workbench-3650ace.md)与[既有功能验收](closure-3650ace.md)查证。未重新执行整套真实模型对照，未推进跨平台标记。

[Windows 控件实测摘录](flows-3650ace/desktop.json)只列测试对话中用于判定结果的控件文字，省略了本地地址和窗口句柄。

## 检查结果

| 组别 | 结果 | 说明 |
| --- | --- | --- |
| 核心及验收工具 | 首轮 1052 / 1060，单独复测 8 / 8 | 首轮三进程并行。失败集中于文件恢复和回退，含两次超时。随后按原名称仅选这八项，以单进程、原 120 秒时限复测。没有更改恢复逻辑、断言或时限 |
| Web 与共享界面 | 401 / 401 | 旧查找样本缺少回复结束标记，导致内容按工具过程分类。补全结束标记并保留原断言，新增相反情形后整组通过 |
| Windows 宿主 | 73 / 73 | 与上次实机通知测试的宿主文件一致 |
| 编译与静态检查 | `blood check` 成功，`blood lint` 零提示 | `blood run bloodhand.main -- --version` 输出 `bloodhand 0.1.0`。单测关闭结果缓存 |

三个分组共 1534 个不同测试都取得过通过记录。核心的八项失败仍保留在[检查摘要](flows-3650ace/result.json)中。上述数字不代表一次性全绿。成品未经签名或发布，命令行与桌面宿主仍使用 O3、ThinLTO，WASM 采用 O3。

## 复现

在配置好 Blood 工具链的 Git Bash 中从项目根目录执行。`BLOODHAND_BROWSER` 指向本地 Edge 或 Chromium。最后一个参数必须是尚不存在的绝对目录。每次运行写入进度和检查点截图，失败时保留当时的页面。运行目录含独立的浏览器资料和服务状态，分享时只取已检查过的截图和结果文件。

```bash
source .local/dev
export BLOODHAND_BROWSER='C:/Program Files (x86)/Microsoft/Edge/Application/msedge.exe'
export BH_CANDIDATE="$(cygpath -am dist/BloodHand-Windows-x64-3650ace-flows/bloodhand.exe)"
export BLOODHAND_ASSETS="$(cygpath -am dist/BloodHand-Windows-x64-3650ace-flows/assets)"
export OUT="$(cygpath -am .local)"
(cd bench && blood build trials.main --dev -o "$OUT/trials.exe")
"$OUT/trials.exe" browser "$OUT/browser-$(date +%s)"
```
