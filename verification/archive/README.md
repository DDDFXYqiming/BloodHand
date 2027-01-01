# 早期验证档案

本目录保留 FreeHand 0.2.1 及更早的对照记录，文中的版本、待办和耗时只适用于当时的提交。当前状态见[验收首页](../README.md)。

## 0.2.1 历史记录

[前端交互验收](frontend-fbdbc26.md)包含菜单定位实测、文件读写与预览、快捷键、Windows 窗口生命周期及真实模型任务。

**历史结果**见 [fbdbc26 行为与性能验收](acceptance-fbdbc26.md)。下方的旧构建记录留作复现历史。

## 共用 Web 界面的桌面入口

默认桌面启动器通过本机核心的 `web --background` 获取一次性连接地址，复用 [Web 入口](../../assets/index.html)、样式和同一份 Blood WASM。Windows 用 Blood 调用 WebView2 接口。桌面外壳保留图标、托盘、通知和退出检查。选择会话及写入草稿由页面负责。[备用原生界面](../../desktop/src/window.blood)只在指定 `--native` 时绘制，相关控件测试不计为 WebView2 操作验收。

Windows 使用空白测试配置验证了冷启动。首次探测曾因启动进程退出时连带终止 Web 服务而失败。改为独立启动后，`desktop --probe` 确认页面导航完成，且 Blood Web 在首份状态响应后改写了加载标题。另行设置 `BLOODHAND_TRAY_PROBE=1` 验证托盘注册、隐藏、恢复与菜单事件。当前电脑操控未能取得该窗口的可见区域，尚未确认最终画面、键盘输入或点击发送。

[同路由四轮接续复测](handoff-webview-779653.json)在独立临时目录对照 FreeHand 和本次 Windows 核心。双方都用 Magpie 的 DeepSeek-V4.1 Flash High，按 Web、CLI、Web、CLI 的顺序接续同一个会话。首请求契约相同，四轮结果和文件内容均通过检查。这项测试直接请求 Web 服务，不含窗口输入。

改造后，Windows 和 WSL Linux 分别通过 253 项 Web、共享界面、后台服务及安装更新相关测试和 62 项桌面测试。Linux 第一次运行用了旧的核心可执行文件，回滚检查失败。同一工作树重新构建核心后，整组复测通过。Linux 已编译独立窗口程序，尚未验证图形环境下的浏览器窗口。此次共索引 1,296 项 Blood 测试，未针对最终代码重复执行全部 1,296 项。

Windows 开发入口曾在二次运行时尝试覆盖后台服务占用的编译器缓存，链接器返回 errno 13。改为分目录复用构建后，同一临时配置连续通过 `desktop --probe`、`--version`、`web --status`、第二次 `desktop --probe` 和 `web --stop`。从独立项目直接调用桌面快捷方式所用的 `bloodhand.cmd` 也通过了窗口、查询和关闭检查。

Windows 验证构建的 SHA-256 如下。

| 文件 | SHA-256 |
| --- | --- |
| 核心 | `bae18a7c0ad21c44d935317c2adf3817c9f177911f6cdc41283fa245e1d64ec1` |
| 桌面窗口 | `8b6c4156e10bc3815424c3a575f886efbbc6b7ad1f98c02969b149962b6ce0e9` |
| app.wasm | `4318856d87219da4a57cf9d037931dec20f5235cc28443ce11e470f9643f0c19` |
| 开发入口核心 | `15fc107765e82fd93704d73a1ba56229cbdfdd3733cea9d98b7a60744af65b9e` |
| 开发入口桌面窗口 | `a2fca630ab29602b8fab3dfbb53d30c0c11dac0b43de067cb812790f2cb42cfa` |

## Blood 0.0.26 上的 Windows 开发验收

本次使用 [Blood 0.0.26](https://github.com/anomalyco/blood/releases/tag/v0.0.26) 和同版标准库。版本与依赖固定在 [workspace.blood](../../workspace.blood)、[package.lock](../../package.lock) 和 [upstream.lock.json](../../upstream.lock.json)。官方桌面绑定保留 BloodHand 的命名空间。FreeHand 参照仍为 7796539，原始文件清单、桥接哈希和替换产品名后的提示词通过检查。

共用前端改造前，WSL Linux 和 Windows 各自的 1,225 项核心、Web、共享代码及验证工具测试和 56 项桌面测试全部通过。桌面端的终端重启用例使用独立临时配置，防止同时运行的模型测试触发繁忙保护。测试计数按 Blood 声明计算，条件测试在部分环境会提前返回。macOS 尚未实测。

在 Windows 的临时 Blood 项目中，初始的分钟计费函数用整数除法舍去了不足一分钟的部分，三个用例中一个失败。通过真实 CLI 会话修复后，零秒返回 0，正数按 `1 + (seconds - 1) / 60` 计算。保留原三个测试并增加 61 秒用例，独立重跑四项全部通过。原生窗口显示图标、DeepSeek 路由、High 设置和 CLI 历史。自动输入未能确认文本进入输入框，未从这个可见窗口发送审查请求。

同一路由和思考等级的[四轮接续结果](handoff-026-779653.json)保留了任务契约、交付物和原始请求编号。另行核对了异步答复只交付一次、排队消息与活动回合的配置边界、文件快照、撤销和停止后恢复。此处未作性能或模型智能水平的统计推断。

## 历史基线

本轮参照 [FreeHand 0.2.1 Preview 的 7796539](https://github.com/microsoft/FreeHand/tree/7796539ce4517cffaf365db940dd6c464ac91e52)。2026-12-29 06:11 UTC 复核的 main 与[本轮清单](../reference.json)一致。系统提示按产品名替换后逐字相同。交互提问的说明和请求编号已随上游更新。历史提交记录仅供回归比较。

上一次双平台全量回归使用 7796539 和 Blood 0.0.25。按[开发与验证](../../docs/development.md)分两组串行执行。每项时限 120 秒。下表是 Windows 和 WSL Linux 各自的结果，两个平台没有累加。模型交互和原生窗口有单独的运行条件。

| 原生测试 | 执行 | 通过 | 失败 | 跳过 | 拒绝执行 |
| --- | ---: | ---: | ---: | ---: | ---: |
| 核心、Web、共享界面和对照工具 | 1094 | 1094 | 0 | 0 | 0 |
| 原生桌面 | 50 | 50 | 0 | 0 | 0 |
| 合计 | 1144 | 1144 | 0 | 0 | 0 |

这组结果来自 2026-12-29 的 Windows 与 WSL Linux 运行。两端均构建本机可执行文件并指定 `BLOODHAND_TEST_ENGINE`、`BLOODHAND_TEST_MCP`，关闭测试结果复用。Windows 另提供真实模型接续和回放所需的文件。测试框架的跳过数不含用例内部按配置提前返回的情况。Linux 的桌面测试没有覆盖实际桌面窗口，macOS 尚未实测。

本表 Windows 全量回归的核心 SHA-256 为 `7777f29e4d7b9327bb95fa6d9e92146e524feb8909ce25a22c4fb38e5fa27382`。中间一次混合筛选有一项 Unicode 回退超时，六项桌面测试因使用通用编译配置而未能链接。恢复桌面专用编译配置后分组全量重跑，以上七项均通过。公开题计时使用的较早构建另列在下文。

### 当时处理的输入和会话路径

| 影响 | 改动及证据 |
| --- | --- |
| 下一次模型请求 | [消息入口](../../src/message_path_tests.blood)覆盖斜杠命令展开时机、交互终端的前导空格、排队与插入、错误附件和选择凭据。Web 队列记录已经展开的文本，消费时跳过重复展开。 |
| 模型与连接 | [配置摘要](../../src/controller_message.blood)在创建会话前复查默认连接，首条消息、Shell 和终端共用判断。重开草稿时不把旧地址的选项带给新地址，保留思考等级。[Web](../../web/src/favorites_tests.blood)与[桌面](../../desktop/src/workflow_tests.blood)均覆盖修改同名连接。 |
| 首次发送 | [目录及历史切换](../../web/src/navigation_tests.blood)验证迟到、重复点击、失败回退和取消。提交等待目录确认，目录改变或输入被修改则取消。[项目权限](../../web/src/pending_draft_tests.blood)沿用原提交记录，取消时恢复原稿，成功时保留下一条草稿。 |
| 回退和提问 | [图片历史](../../src/picture_history.blood)只读取所选消息对应的可用图片。[共享问题状态](../../client/src/turns.blood)按组保留回答，迟到回复不得清空别组内容。[网页交互测试](../../web/src/interaction_tests.blood)覆盖提交失败和问题顺序变化。 |
| 真实模型 | [交替接续](handoff-final-779653.json)使用 Windows 核心 `a3dcdca0`及锁定的 FreeHand，分别隔离运行。双方在 Magpie 上使用 `group/deepseek-v4.1-flash`、High，依次经 Web、CLI、Web、CLI 处理四条输入，四轮结果均通过，产物均为两行 `BANANA` 和 `37`。比较输入约束和产物，不按调用次数判定。另运行 [live](../../bench/src/live.blood)，队列、CSV 输出 75、差异和撤销、真实提问及停止后继续均通过。 |
| 终端选择 | [Ctrl+R 历史和未列出的模型名](../../src/terminal_choice_tests.blood)测试工作中不发送搜索文本、重复历史倒序、取消恢复和建议模型。相近度按最长连续匹配分段计算，无外部 Python 依赖。没有逐个比对超长模型名的相似度排序。 |
| 下一轮设置 | [等级适配](../../src/effort_policy_tests.blood)检查新模型不支持上次选择时如何保留队列并调整等级。显式输入不兼容的等级仍报错。[Web](../../web/src/pending_effort.blood)区分本轮和下一轮，不把显示用的等级列表写进配置。 |
| Windows 网页 | 在独立配置下输入中文草稿，验证模型菜单和刷新恢复。新导航构建的 WASM SHA-256 为 `29ffff873ed196493d59c602e759b754dd6e1f706632d506b04272d99b5f6623`。实际选择不存在的子目录后出现找不到文件夹的提示，原目录、原草稿和 High 保留。没有进行跨设备或多浏览器验收。 |

在首轮 1,135 项之后增加了[链接边界测试](../../src/link_boundary_tests.blood)。检查点记录 Git 的 `120000` 链接对象，按链接文字比较，禁止把链接作为文本参与合并。父路径仍要逐层检查。Linux 已实测新增链接指向外部仓库、从普通文件或断链变成新链接、强制撤销和清理遇到外部父链接、Git 暂存与丢弃改动。Windows 没有创建符号链接权限时用例会提前返回，不能由通过数推断已测试目录联接点。

更改终端和思考等级逻辑、修正验收工具后，分别重新构建并运行[同一项四轮真实对照](handoff-final-779653.json)。三次独立运行的报告逐字节相同，保留一份。报告不含时间指标，不用作性能证据。该对照使用真实 Web 控制器和 CLI，不经过浏览器点击。

| 本机隔离运行目录名 | Windows 核心 SHA-256 | 结果 |
| --- | --- | --- |
| `handoff-1798530053071599800` | `a3dcdca0e16c801121cbaaa0b0952c30c6a0de5fa8c6093d67ed26204fdf7821` | 四轮及文件检查通过 |
| `handoff-1798531718568369300` | `7777f29e4d7b9327bb95fa6d9e92146e524feb8909ce25a22c4fb38e5fa27382` | 四轮及文件检查通过 |
| `handoff-1798532356000911000` | `903e38800042e9a4795fa7bcc83d1020625975c08bc2dd0a9e6eb396ceaab1a4` | 四轮及文件检查通过 |

最终 WASM 的 SHA-256 为 `d3f7252b8f5ccb08e023b9a2bcf39ea43d72a5cc162f4aeb4bba855b36ae75eb`。修正进度提示验收脚本后，Windows 和 WSL Linux 又分别执行了 12 项对照工具测试，均通过。这些复测已包含在总数中。

下列三次实测使用 `7777f29e` Windows 核心、上述路由、High 和独立目录。

| Blood 命令 | 对照与检查 |
| --- | --- |
| [boundaries](../../bench/src/boundaries.blood) | 先求合计，正在执行工具时排队求最小值和最大值。三次完成分别得到 75、4、31。按首轮结束位置检查请求，首轮的两条均含进度指令，两条排队请求都不含。停止下一次工具调用后，等待消息只进入其会话的草稿。 |
| [forms](../../bench/src/boundaries.blood) | 保持未完成的问题草稿，插入算术题得到 15。随后选择 CSV，真实模型收到一次回复，重复请求被拒绝。 |
| [live](../../bench/src/live.blood) | CSV 合计为 75。单独撤销只读追问时输出文件不变，上一轮有对应的差异。另验收同步问答和中断后继续。 |

原有验收脚本曾错误地要求进度偏好写入会话待处理配置。[上游行为](https://github.com/microsoft/FreeHand/blob/7796539ce4517cffaf365db940dd6c464ac91e52/tests/test_progress_settings.py#L54-L85)要求全局设置立即保存，本轮仍用旧指令，会话配置文件不改。修订后同时检查全局、会话、待处理项和请求中的实际指令。检查脚本不要求同一次任务固定调用模型几次。

## 旧基线 fbdbc26

对照 [fbdbc26](https://github.com/microsoft/FreeHand/tree/fbdbc26fd92b05710768b5c36816b0434ad325c1)。[索引](coverage-021.json)包含 2,128 个 Python 具名测试定义和 14 个 JS 测试文件，记录 1,645 个显式关联。最早的 2,041 个定义中已有 112 项对应关系，另 1,929 项固定在[逐项审查](review-fbdbc26.md)。后续 87 个新增项中，第一批 30 项收在[关联表](../test-links.json)，其余 57 项由[新增审查清单](../review-added.json)跟踪。各批次分母独立。

[审查程序](../../bench/src/review.blood)核对[原清单](../review-map.json)、新增清单及关联表。链接指向相关测试，不能证明每条上游断言已覆盖。对照中仍有部分覆盖和待实机项目，`ported` 和 `verified` 保持为空。以下早期记录的测试数、代码位置和散列只适用于各自的构建。

### 如何判断主循环是否对齐

本轮将交付结果和逐步输入分开核对。独立运行解决的是任务是否做成，回放解决的是给定同一份历史之后框架会把什么交给模型。两者均不能证明所有条件下的行为等价。

对照 [FreeHand 的 run_turn](https://github.com/microsoft/FreeHand/blob/fbdbc26fd92b05710768b5c36816b0434ad325c1/src/freehand/runtime/agent.py#L2002) 和 [BloodHand 的 answer_loop](../../src/agent.blood#L317)。比较的是两边在相同输入和同一模型响应下如何决定下一步。模型自己选择的命令和轮数可以不同。

| 场景 | 要验证的行为 | Blood 测试 |
| --- | --- | --- |
| 开始或续聊 | 会话沿用原连接，单次任务重新计算轮数预算。普通续聊互斥，命令行分支能读取运行中会话的完整记录 | [命令行进程](../../src/print_task_tests.blood)、[轮数与花费](../../src/turn_limits_tests.blood) |
| 准备模型输入 | 提示词只替换产品名。调用前读入合法上下文修改，提交失败时保留新输入 | [输入边界](../../src/loop_boundary_tests.blood)、[跨进程续聊](../../src/headless_history_tests.blood) |
| 处理工具 | 按调用 ID 关联 Bash 结果，每条命令只交付对应的输出。拒绝或中断时不能误执行 | [工具调用](../../src/tool_flow_tests.blood)、[流式分片](../../src/chat_call_tests.blood)、[停止与锁](../../src/turn_lock_tests.blood) |
| 决定继续或结束 | 空回复重试有上限。输出被截断时继续。正常回复没有工具调用时结束 | [停止条件](../../src/loop_boundary_tests.blood)、[重试](../../src/retry_contract_tests.blood) |
| 核对实际交付 | 真实任务检查生成文件、数据库和 Git 状态。固定已观测的模型和工具输出后，再逐步核对后续请求、停止位置、会话内容与用量 | [公开题两轮](paired-review-42a47a.json)、[首轮轨迹](loop-review-42a47a.json)、[四轮交替续聊](handoff-review-779653.json) |

首轮四条真实轨迹合计 24 次模型请求，含 20 次后续请求。它们覆盖单用户、非交互式 Responses 成功路径。其他协议、传输重试、自动压缩和人工编辑需要各自的证据。下方逐项索引还包含安装、桌面、浏览器和供应商相关检查，条目占比不能表示主循环完成度。

### 新增的行为证据

#### 7796539

- [执行预算](../../src/budget_entry_tests.blood)核对保存的轮数和费用上限。非法非空对象或不可解析的字符串会在调用模型前停止，记录一次错误和脱敏的原因。可解析的数字字符串在主循环和缓存保活中采用相同费用值。旧实现把字符串轮数当成了零，导致上限失效。
- [ACP 子进程](../../src/acp_binding_tests.blood)在读取输入前延迟 350 毫秒。关闭输入后按上游的 3 秒时限等待，检查实际接收到的字节和退出标志。[MCP 标准流](../../src/mcp_contract_tests.blood)分别检查无法创建进程、提前退出以及仅关闭输出时的诊断。写入失败也会检查退出状态和允许显示的标准错误。
- [附件回合](../../src/attachment_turn_tests.blood)直接检查 Chat 和 Claude 请求体，覆盖修改原生记录、关闭后重开和源图删除。未联网调用这两个协议的其他供应商账号。[模型列表](../../src/discovery_session_tests.blood)验证本地 401、终端输入恢复、凭据轮换后的复用及独立超时配置。没有用真实的慢令牌服务复现并发问题。

- [本轮公开题实跑](paired-review-779653.json)使用 Windows 核心 `a1f48ddb6660c1ee50c2de9723314748dbd3f4feaedea429f977d0081321b8ce`。沿用下文的 [Terminal-Bench legacy](https://github.com/harbor-framework/terminal-bench/tree/4e1e52fc6ce5f00ac0cfc5572e015a0d2c7aaf4e/legacy) 四题和独立工作目录，原题未加额外指示。双方各跑一轮，四对首请求指纹相符，双方均通过全部交付检查和附加检查。[Magpie 记录](gateway-review-779653.json)覆盖 8 个会话共 46 次请求，目标均为 `group/deepseek-v4.1-flash`、High。本轮网关实际标记全部为 `minimax-cn / DeepSeek-Flash`，没有轮遍组内其他来源。

| 任务 | FreeHand 秒 | BloodHand 秒 |
| --- | ---: | ---: |
| fix-git | 36.697 | 53.860 |
| log-summary-date-ranges | 33.487 | 61.551 |
| constraints-scheduling | 25.188 | 19.100 |
| sqlite-db-truncate | 73.783 | 53.586 |
| 算术平均 | 42.289 | 47.024 |

本轮 BloodHand 端到端用时均值高 11.2%。执行期间还有构建负载，模型和命令的用时随执行路径变化。早期版本两轮的快慢方向相反。不同构建的观测值分开保留，尚不能推断框架开销或模型能力有变化。

- [本轮逐请求回放](loop-review-779653.json)固定上述 FreeHand 四次真实运行的模型回复和 Bash 输出，检查 25 次请求中的 21 次后续输入。四题的停止条件、回复、记录及累计用量均吻合。替换调用编号的反例都被拦截。首条 Bash 结果后改写提示和配置的检查确认本轮仍沿用原值。独立实跑允许模型选不同的步骤。
- [会话和主循环](../../src/loop_parity_tests.blood)覆盖重复离线编辑被拒后的回退、下一条输入前通知顺序、压缩失败后的估算值、错误重试分流和无效 Bash 请求。另测 [技能列表](../../src/skill_entry_tests.blood)、[供应商协议](../../src/provider_turn_tests.blood) 和 [终端登录](../../src/terminal_login_tests.blood)。本地未授权创建符号链接的环境不能证明链接分支已经实测。

- [命令行分支改动后再测交替续聊](handoff-print-779653.json)。Windows 核心 SHA-256 为 `7265a7d3dcce71389931b3468a959d5f7ef2da613d9a54dbe2dbf6deec1e710d`。仍使用真实 `group/deepseek-v4.1-flash` 和 High。两边都在独立目录交替使用 Web、命令行、Web、命令行，依次得到 `OK`、`37`、`BANANA`、`75`。两边都写出 `BANANA\n37\n`，首轮请求契约相同。跨客户端序号重复的处理同下。
- [真实命令行进程测试](../../src/print_task_tests.blood)以零费用预算在模型调用前停止，核对标准输入、会话锁、从运行中会话分支、日志末行、凭据提示、错误退出码与 JSON 事件。此类检查依赖 `BLOODHAND_TEST_ENGINE`，不计作真实模型任务。
- [文件与撤销](../../src/terminal_undo_tests.blood)覆盖普通恢复、个人修改冲突的二次确认和随后找回。新目录与嵌套仓库在写入前拦截。[快照索引](../../src/snapshot_index_tests.blood)覆盖替换失败和锁。[工作树读取](../../src/worktree_file_tests.blood)同时核对 Git 注册、当前目录和公共仓库，取消注册后重新检查访问范围。
- [Copilot 协议](../../src/copilot_boundary_tests.blood)、[上下文](../../src/copilot_window_tests.blood)和[设备码授权](../../src/copilot_consent_tests.blood)只验证本机逻辑。未使用供应商账号在线登录或推理，运行时兼容性仍待实际验证。
- [交替接续记录](handoff-review-779653.json)使用 Windows 下的两个独立目录和同一 Magpie 路由 `group/deepseek-v4.1-flash`、High。两方各从 Web 开始，命令行、Web、命令行依次续跑，一个会话跨四轮。均返回 `OK`、`37`、`BANANA`、`75`，写出相同的两行文件。首轮请求契约摘要一致。FreeHand 跨客户端重复使用请求序号，核对时只为其副本重排序号。候选核心 SHA-256 为 `23e5e675ebf988ebff509755f100058abbd9b878ada8005235e947e47c064159`。后续改动另做回归，这组记录只对应当次构建。
- [无界面运行](../../src/headless_history_tests.blood)按获得会话锁的实际提交记录首轮和续跑检查点。离线编辑对照最后接受的上下文，只记录一次编辑事件。拒绝时回滚非法工具结果并保留新消息。记录中的错误说明可能包含原调用 ID，验证时按字段核对。
- [待确认草稿](../../web/src/pending_drafts.blood)区分恢复副本和可编辑内容。SQLite 在同一事务内处理乱序写入和另一个标签页的替换。Chrome 在本机隔离页显示 DeepSeek V4.1 Flash 和 High，刷新后恢复未发送的中文草稿，切换“待回答”后仍保留。本次测试标签页和本机服务已关闭。浏览器真实双标签并发及拖放仍需复验。
- [建议](../../src/suggestion_lifecycle_tests.blood)沿用独立的 Low、512 输出上限、无工具、单次请求。Windows 用本轮交替接续的公开文本运行一次真实建议检查，主会话文件与用量未改动。重启后已失去所属进程的待处理请求会取消。
- [等待网络](../../src/transport_wait_tests.blood)使用真实本机 TCP 连接检查首字节前停止和 WebSocket 升级时停止，并单独测试不完整响应。该检查不覆盖同步 DNS 查找阶段。
- [无项目会话](../../src/no_project_tests.blood)覆盖真实 Bash、分支、回收站、技能作用范围和旧元数据。Git 检查仅使用临时本机仓库，包括 205 个功能分支、提交和推送目标、接收程序及 URL 编码。
- [Chat 工具调用拼接](../../src/chat_calls.blood)按 ID 和有效编号组合分片，保留供应商附加字段，缺少 ID 时先排除本轮和历史记录的已有 ID。多个未完成调用无法区分时报告流中断，避免执行错误的命令。[对应测试](../../src/chat_call_tests.blood)覆盖流式和普通 JSON。不需要其他供应商账号。
- [后台 Web 服务](../../src/daemon.blood)支持复用、空闲换版、忙碌时保留旧进程及所有权检查。页面首次访问消耗一次性票据，重新打开时由本机服务发出新票据。[后台测试](../../src/daemon_tests.blood)使用独立配置和真实子进程。Windows 需独立启动测试用的父进程，否则它结束时会连带关闭后台服务。

#### 84e8421

- [目录与会话](../../src/project_overview_tests.blood)覆盖名称冲突、隐藏、排序、重复添加。[历史和流式事件](../../src/journal_window_tests.blood)在读取时主动触发写入，检查事件游标、未写完的一行及已落盘的回复是否重复。[控制器测试](../../src/controller_message_tests.blood)检查信任、凭据、锁失败和仅发图时进入模型的文字。
- [Windows 托盘](../../desktop/src/tray.blood)用 Blood 调用系统接口，验证创建、隐藏、恢复、菜单事件和清理。测试由自有窗口触发，尚未用鼠标逐项点验实际菜单。[完整退出](../../desktop/src/quit.blood)在保存草稿前后分别检查任务和终端。Windows 桌面测试包含实际终端和隔离的 Magpie 模型任务，WSL 只跑了无图形桌面的可执行分支。
- Chrome 隔离页面观察到 9 个模型选择器图标均成功解码。关闭标签页时浏览器连接断开，测试 Web 服务已停止。后续调整的附件预览和活动筛选仍需复验。
- [回环重定向检查](../../src/provider_redirect_tests.blood)覆盖 GET、表单和三种模型协议，校验 301、302、303、307、308 均不向第二个地址发送请求。[图片记录](../../src/picture_history.blood)按实际交付顺序分配编号，保存提交时的内容。上传和读取资源仍受本地授权、范围及过期时间限制。
- 此前有一次摘要回滚用例失败，加上诊断后连续 100 轮双协议复跑及随后全套回归通过。原失败原因未确认。

#### 42a47a6

[公开题两轮对照](paired-review-42a47a.json)使用 [Terminal-Bench legacy](https://github.com/harbor-framework/terminal-bench/tree/4e1e52fc6ce5f00ac0cfc5572e015a0d2c7aaf4e/legacy) 固定提交和 Windows Git Bash，按题面将 `/app` 改为当前独立工作目录，使用 Blood 实现相应任务检查。候选核心 SHA-256 为 `60b63415a0f7b4342274d023f3dad4970d099af829a22a773b65fe49c52c6039`。第二轮交换先后顺序。8 组初始文件、题面和去掉会话编号与本机路径差异后的请求契约一致。16 次执行通过检查，SQLite 每次恢复 8 条目标记录。[Magpie 记录](gateway-review-42a47a.json)核实两个程序均使用 `group/deepseek-v4.1-flash`、High，共 99 次模型请求。

| 任务 | 每方次数 | FreeHand 平均秒数 | BloodHand 平均秒数 |
| --- | ---: | ---: | ---: |
| fix-git | 2 | 20.96 | 24.53 |
| log-summary-date-ranges | 2 | 56.26 | 20.40 |
| constraints-scheduling | 2 | 31.88 | 25.74 |
| sqlite-db-truncate | 2 | 58.94 | 53.89 |
| 全部样本 | 8 | 42.01 | 31.14 |

FreeHand 和 BloodHand 的模型时间均值分别为 26.16 秒、25.19 秒，工具时间均值分别为 13.13 秒、5.62 秒。日志题第二轮工具时间分别为 67.900 秒、8.987 秒。操作命令、服务端延迟、并行编译和两边日志时间精度都会影响均值。相减后的剩余时间包含进程启动、调度、记录误差等。本次用于验证任务与记录的可比性，暂不据此推断框架加速比例。后续应在相同机器负载下单独比较同类命令和框架路径，同时与相同条件的上一版 BloodHand 比较。

[第一轮主循环回放](loop-review-42a47a.json)将 FreeHand 的真实模型输出和 Bash 结果按顺序交给 BloodHand 的执行循环。分别核对后续请求、工具调用与返回的配对、停止位置、最终消息、协议历史和计量，并检查错误调用编号会被拒绝。[终端与 Web 对照](interactive-review-42a47a.json)使用核心 `7e6252864f04e906c1157a214e1aa105f679a03d2997393debaf1190f446377e`。两端都得到 75，终端实际请求数 3 和 2，Web 均为 2。各界面的首请求按同一标准匹配。

本机 Chrome 使用隔离配置核对了全局进度、主动提问和建议开关的默认值，单独关闭和恢复提问，设置两字连接图标与 `#7c3aed` 背景，重新打开后检查保留，再恢复自动图标。未更换路由。后续修改的时间排序和额度安装入口未在该次浏览器验收内。没有安装额外软件或查询第三方账户额度。终端模型选择在 Windows 和 Linux 的实际伪终端上检查，包括两个目录请求尚未结束时退出菜单。新会话切换后，BloodHand 把被替换的空会话移入回收站，保留恢复途径。

#### ca4b4ec 及之前的检查

[第六轮终端和 Web 对照](interactive-review6-ca4b4e.json)使用 Windows 核心 `3941409baac93a50330b126d484f834517343d624f42bd0d9c117ef99488a0bc`。双方通过 Magpie 的 DeepSeek-V4.1 Flash High 完成 CSV 任务，终端和 Web 均返回 75，每对首请求规范化后相同。这次四条路径恰好各发 2 次请求。单独检查 BloodHand 的真实摘要、后续回答、交接码和归档回收，共计 3 次模型调用。跨轮问题在另一轮结束后只接受一次迟到答复。

| 对照范围 | 已检查的分支与限制 |
| --- | --- |
| [协议差异](../../src/provider_conformance_tests.blood) | 核对直连主机、带端口和代理的模型名称、推理开关和可用等级。保留代理前缀，避免把带别名的模型误当作直连。 |
| [云服务](../../src/cloud_template_tests.blood)和[连接表单](../../client/src/template_tests.blood) | 只做离线检查。覆盖 Azure 资源名与部署、Bedrock 两种协议的认证头、Vertex 配置缺失、凭据复用和失效、一次 401 刷新。Chrome 另检查过切换模板、字段重置和缺少资源名时的保存限制。停止了测试服务，关闭最后一个标签时浏览器连接断开，无法独立确认标签已关闭。 |
| [登录和授权](../../src/plan_registration_tests.blood) | 用临时目录、本机真实回调端口和离线授权数据检查注册、回调状态、授权范围、轮换、失效和撤销请求字段。没有向第三方账户发起真实登录或撤销。外部地址即使显式选中 ChatGPT 也被拒绝，与上游直接调用 `plan_signs` 的一个分支有差异。 |
| [共享技能](../../src/shared_skill_tests.blood) | 检查文件头、字节上限、符号链接和环。当前 Windows 环境无创建符号链接权限，链接行为在 Linux 实测。 |
| [配置目录](../../src/platform.blood) | POSIX 新建目录使用 `0700`。已有目录检查真实目录描述符、所有者与权限，不跟随末级链接。只收紧空目录或能识别为本应用配置的目录，排除用户主目录、根目录和工作目录。Windows 依赖本机访问控制列表。 |

[终端与 Web 第五轮对照](interactive-review5-ca4b4e.json)使用 Windows 核心 `902a46858bb96c69af3744649cfb9aabd083994cf68e55b8705a39e8e6ed8202`，双方都使用本机 Magpie 的 DeepSeek-V4.1 Flash High。终端和 Web 都算出 75，同一入口的规范化首请求一致。终端还实际输入了 `/status` 和 `/quit`，检查模型、工具计数和退出时的恢复指令。两边终端各发 3 次请求，Web 分别发出 2 次和 3 次。[第四轮](interactive-review4-ca4b4e.json)使用核心 `b2aa0a53d28907017d099120f63aa9a6d9322827292a8fa72af1214ffff2dea8`，两边终端各发 2 次，Web 分别发 2 次和 3 次。调用数用来解释行为，未用作通过条件。不同构建和流程不合并计时。

[溢出恢复](../../src/summary_overflow_tests.blood)沿用一次真实会话的归档。将两种超长错误分别传给生产恢复函数。主动压缩启用且低于阈值，以及主动压缩关闭，两条路径均实测。每条路径都通过本机 Flash High 生成一次摘要，再用原有系统提示和工具续答，均找回 `ROSE-314`。各计费 2 次，归档与原始历史一致。触发错误来自测试输入，未声称真实服务返回了 400 或 413。另有[二次溢出检查](../../src/summary_rollback_tests.blood)，确认不会重复生成摘要。

一次 Windows 全量运行的摘要回滚测试返回了无详细信息的 `Problem`，当轮为 798/799。随后给这条路径补上诊断，使用 `BLOOD_NO_VERDICT_CACHE=1` 和 `BLOODHAND_SUMMARY_ROUNDS=100` 独立复测 100 轮，均通过。尚未定位那次失败的根因。

| 逻辑 | 本机检查 |
| --- | --- |
| [会话互斥](../../src/turn_lock_tests.blood)、[中断](../../src/interrupt_contract_tests.blood)和[传输时钟](../../src/stream_watch_tests.blood) | 同一窗口与另一窗口的输入顺序、首字前取消、实际 Bash 子进程停止、SSE 和 WebSocket 的活动与停滞。 |
| [终端](../../src/terminal_status_tests.blood)、[Markdown](../../src/terminal_markdown_tests.blood)和[回退](../../src/terminal_rewind_tests.blood) | 统计与登录状态、控制序列清理、保留原始记录、双击 Esc 回退，检测恢复前发生的文件变化。 |
| [请求记录](../../src/trace_cli_tests.blood)和[模型目录](../../src/catalog_runtime_tests.blood) | 命令行重建和删除记录、拒绝删除使用中的会话。实际目录工作进程和 CLI 同步、替换文件后窗口和推理等级更新、写入失败不污染缓存。 |
| [服务发现](../../src/discovery_contract_tests.blood)和[连接选择](../../src/connection_picker_tests.blood) | 列表请求限时 5 秒，认证保留独立限时。Messages 只查一页，匿名 Chat 能查列表也不能据此标为已登录。仅用本机元数据端点，未验证其他供应商的线上账号。 |
| [MCP 进程](../../src/mcp_persistent_tests.blood)、[结果](../../src/mcp_output_tests.blood)和[分页](../../src/mcp_contract_tests.blood) | [Blood 计数服务](../../bench/src/counter.blood)检查并发启动、排队、迟到回复、空闲退出、断管、服务崩溃及正常工具错误，检查分页上限与媒体保存。 |
| [MCP HTTP](../../src/mcp_http_tests.blood)、[登录策略](../../src/mcp_policy_tests.blood)和[回调](../../src/mcp_signin_tests.blood) | 监听两个本机地址，检查五种重定向下没有转发凭据。长连接保持打开时处理对应的 SSE 回复。用临时账号数据走无浏览器授权、回调、续期和退出。没有验证外部登录站点和弹窗。 |

Chrome 在隔离配置中展示了 42 个可选模型和当前的 Flash High 路由。无项目指令启动后，用 `!! printf local-check-75` 检查本机命令记录、展开和退出码 0。输入时曾在一个感叹号后失去焦点，随后通过编辑框完整填入并提交。没有把这次提交作为连续键入稳定性的证据。检查后关闭了测试标签和服务。

[终端和 Web 对照](interactive-review3-ca4b4e.json)使用核心 SHA-256 `a58dfbf1c3dabfa5b292e6bf25ab53916fccdfab575c39d99015d39614a7a1e9`。两边均通过本机 Magpie 的 `group/deepseek-v4.1-flash` High 读取 CSV，每个入口都返回 75，同一入口的规范化首请求一致。BloodHand 另跑了压缩续聊和跨轮提问。前者保留交接码并计入 3 次调用，后者只交付了一次迟到的答复，第二次提交被拒绝。

Linux 回归在 WSL 2 的 Ubuntu 24.04 上运行。复制仓库源码与文档后通过 `blood pkg fetch --offline` 校验依赖。与 Windows 使用同版 Blood，独立构建核心和测试辅助程序。主套件 896 项、桌面 44 项均通过。设置 `BLOODHAND_WSL_FIXTURE`，实际调用 `wslpath` 检查盘符、WSL 共享路径、中文、引号、重复文件、超限与损坏。Windows 专用录制目录、真实模型和桌面图形环境未在 Linux 重跑。

[交替接续试验](handoff-review-ca4b4e.json)使用核心 SHA-256 `fe33ad15698eaf83aba450cef8be3624985f671e494ad7136bc7191f8368265f`。双方通过本机 Magpie 请求 `group/deepseek-v4.1-flash` High。保持 Web 服务开启，用 Web、命令行、Web、命令行依次发送四条相同消息。两边的首请求经路径和会话编号归一化后相同。每轮都检查历史中的用户原文和累计成功调用。双方都写出了两行文件 `BANANA` 和 `37`，最终返回 75。

| 运行环境 | 模型请求 | 工具调用 | 四轮任务结果 | 四轮格式相符 | 原始请求编号 |
| --- | ---: | ---: | ---: | ---: | --- |
| FreeHand | 5 | 1 | 4/4 | 4/4 | 1、2、3、2、3 |
| BloodHand | 6 | 2 | 4/4 | 4/4 | 1、2、3、4、5、6 |

本次 FreeHand 跨进程后复用了请求编号。原始文件保留不动，[检查程序](../../bench/src/handoff.blood)按写入顺序在副本中重排请求行编号，再与原始请求长度和哈希比对，5 份均一致。BloodHand 直接验证原始 6 份请求。之前一次试跑中 BloodHand 收到的首条答复用中文复述了代号，未遵守只回复 OK 的格式要求，试验当时提前终止。现在分别记录交付结果与格式，仍使用原题。此例验证会话接续，不能用来估计加速比。

真实中断复验使用 `96c00f3ab53c07117c9abd240bca7d88ce14cd159f4fd20ad97a8e84fae50f7a`。等待首字时取消，历史中没有助手回复。收到输出后取消，历史中保留了已显示的文字。两次均可接着计算并得到 75，命令运行时关闭输入也阻止了第二次写入。

在 Windows 上，用 [ACP 交互程序](../../bench/src/editor.blood)、[并发与中断试验](../../bench/src/editor_workflows.blood)和 [MCP 命令行试验](../../bench/src/tool_server.blood)调用独立构建。FreeHand 对 Unix 套接字的测试在 Windows 上有限制，以下使用锁定版源代码作为预期，记录的是 BloodHand 实测。

- [实际回放检查](../../src/acp_lifecycle_tests.blood)按会话配对工具编号、消息和请求结果。真实 Flash High 读取 CSV 得到 75，加载历史后取消命令，再次提问得到 75。在等待模型和已有可见输出时取消，后续任务均成功。命令运行过程中关闭输入，工作进程记为中断，没有产生第二个文件。
- 两个并发项目都调用名为 `metrics` 的服务，各自得到 75 和 43。首次试验虽然交付物正确，但模型在寻找资源目录时多次失败。修复 `core` 环境继承后重新运行，两边首个 MCP 命令均成功。重跑使用 SHA-256 `e468a3ce50dbc2055282bee9996cd6ed35ed6da2b6a289edd3c6ffa84088af08`。未改动提示词。
- [标准流](../../src/acp_replay_tests.blood)让 300 条消息通过容量为 128 的有界通道，验证顺序、负载过大时的断连和清理。[本机工具服务](../../src/acp_channel_tests.blood)验证 HTTP 头、会话编号、SSE、服务重新绑定、取消等待和错误隐藏。[绑定检查](../../src/acp_binding_tests.blood)覆盖配置损坏、同名全局服务与标准输入释放。

### 代码与测试

| 位置 | 已核对的行为和边界 |
| --- | --- |
| [响应组装](../../src/transport_contract_tests.blood)、[账号](../../src/transport_account_tests.blood)、[请求头](../../src/provider_http_tests.blood)和[记录](../../src/trace_contract_tests.blood) | 混排和重复事件、两种传输路径各执行一次真实命令、错误响应与退避、订阅登录和单次刷新判断、恢复后跨请求保留设置、重试编号和响应状态。其他供应商只验证离线逻辑。 |
| [交互上下文](../../src/interactive_context_tests.blood)与[会话生命周期](../../src/interactive_lifecycle_tests.blood) | 终端已打开时配置损坏、指令回退、项目授权、跨目录钩子、交替入口、工具中断和排队消息。 |
| [终端命令](../../src/terminal_command_tests.blood)、[附件](../../src/image_candidate_tests.blood)与[补全](../../src/terminal_completion_tests.blood) | 命令分类及失败摘要、折叠与展开、图片路径和原文件删除、技能提示、项目文件名排序和添加目录后刷新。沿用已有的完整图片校验，上游仅含文件头的简化样本不会被作为有效图片发送。 |
| [连接管理](../../src/connection_contract_tests.blood)、[凭据](../../src/connection_credentials_tests.blood)、[模型发现](../../src/connection_discovery_tests.blood)和[共享界面](../../client/src/connection_tests.blood) | 检查模板、改名、删除、切换、模型选项恢复、凭据优先级和写入失败。浏览器实测 Magpie 返回 42 个模型，包含目标路由，草稿留在第一行。取消后没有写入列表，密码框初始为空。桌面通过探针和组件测试，未逐控件实测。 |
| [正文过大](../../src/payload_limit_tests.blood)、[压缩](../../src/summary_policy_tests.blood) 和 [恢复](../../src/summary_rollback_tests.blood) | HTTP 413 只在明确超出上下文时进入压缩。检查图片保留、摘要请求隔离、排队、取消、编辑竞争、阈值、再次超限、计费与跨轮恢复。以每次压缩的开始、通知和主请求配对，额外命令不影响判定。 |
| [快照范围](../../src/rewind_scope_tests.blood)、[Web](../../web/src/rewind_flow_tests.blood) 和 [原生窗口](../../desktop/src/rewind_flow_tests.blood) | 默认回退对话时跳过文件快照，保留文件和原有备注。查看文件时只捕获任务改动的字面路径。执行前检查并发修改。迟到的快照不能恢复已撤回消息。 |
| [项目授权](../../src/trust_tests.blood)、[个人命令](../../src/user_command_tests.blood) 和 [钩子](../../src/personal_command_tests.blood) | 检查信任与取消、指令和技能范围、Git 文件监视器、历史权限字段及实际 Bash 执行。钩子用临时文件接收 JSON。验证大输入、后台任务、超时、拒绝原因及终端切换会话。Web 开始事件按工作进程触发，完整的控制器生命周期尚待核对。 |
| [诊断和清理](../../src/diagnostic_tests.blood) | 检查代理凭据隐藏、离线诊断、回收站和临时断开的工作盘。通过 Windows 回环套接字向实际请求处理函数提交无效长度，验证 400 响应。 |
| [提问](../../src/question_contract_tests.blood) | 通过 Blood 的任务作用域并发执行真实工具等待和答复操作。检查未完成的答案、其他排队消息、问题编号、阻塞计时和历史回读。 |
| [协议](../../src/provider_contract_tests.blood)、[缓存](../../src/cache_policy_tests.blood) 和 [Persistent](../../src/persistent_policy_tests.blood) | 检查请求字段、计费、缓存位置、辅助命令退出、身份限制与时钟。其他供应商只做离线逻辑核对。 |
| [状态恢复](../../src/state_recovery_tests.blood) | 区分缺失、损坏和不完整的会话文件，检查恢复点及最近一次有效记录。 |
| [运行中的文件修改](../../src/loop_boundary_tests.blood) 和 [请求回放](../../src/loop_replay_tests.blood) | 一个任务启动时确定模型、配置、系统提示和工具。首次 Bash 执行期间替换隔离目录中的提示与配置，后续请求继续逐字段核对。允许编辑原生对话记录，覆盖保留前缀、替换后缀、追加图片、损坏记录的留存和恢复、撤回消息及工具子进程超时。 |
| [恢复会话](../../src/resume_settings_tests.blood)、[窗口](../../src/context_contract_tests.blood) 和 [进度提醒](../../src/progress_contract_tests.blood) | 恢复时同一模型保留已保存的窗口、等级和限额，切换模型使用相应配置。明确的命令行等级在恢复时生效，退出后保留原设置。交互和非交互模式分别核对提示、请求、状态、队列和持久化。 |
| [等级选择](../../src/effort_policy_tests.blood) 和 [模型目录](../../src/model_metadata_tests.blood) | 核对服务地址、同名模型、能力交集、缓存、内置数据和无效值。新任务拒绝不支持的显式等级，继承的等级按可用范围调整。其他供应商仅核对本地配置、消息和请求头。 |
| [故障反馈](../../src/service_failure_tests.blood) 和 [凭据范围](../../src/key_scope_tests.blood) | 只为服务本身选用默认密钥，另外的地址可显式指定变量。检查发现模型时的请求头、旧会话及订阅选择。检查网关嵌套消息、HTML 标题、可点击链接、等待上限和敏感内容遮盖。 |
| [计费与终端](../../src/pricing_display_tests.blood) | 区分普通输入、缓存读写和长上下文。订阅金额显示为按 API 价格估算。公开推理摘要的标题、全文和隐藏设置不改变会话输入。 |
| [受限读取](../../src/snapshot_limits_tests.blood) 和 [保留规则](../../src/snapshot_gc_tests.blood) | 对照 ef33166 新增的 18 项快照测试，检查单文件上限、整轮总额、磁盘余量、临时下载、历史过期、旧引用迁移、共享存储及回收站。真实临时 Git 仓库验证了超限不会发布半份历史，强制恢复也不覆盖已长大的文件。 |
| [嵌套仓库](../../src/snapshot_repositories_tests.blood)、[会话操作](../../src/snapshot_api_tests.blood) 和 [文件布局](../../src/restore_layout_tests.blood) | 提交变更的内层仓库、工作树和子模块阻止整批恢复。无关文件仍可单独还原。区分用户的额外文件、用户的空目录和本轮产生的目录。会话 API 测试直接调用调度函数和 HTTP 状态映射，不覆盖套接字。 |
| [预读](../../src/snapshot_warm_tests.blood)、[等待](../../src/snapshot_gate_tests.blood) 和 [回退预览](../../src/restore_preview_tests.blood) | 只预读已信任的外部项目，重新扫描发送前变化。验证过期不发布、连续 Git 超时、停用与恢复。按选定消息列出文件和行数，核对忙碌、冲突、回退后再次选择同一条消息及 Unicode 换行。 |
| [消息编号](../../src/asked_count_tests.blood) 和 [工具协议](../../src/tool_description_tests.blood) | 只把独立用户轮次计入回退编号。检查三种协议最终序列化的命令与提问工具、交互模式切换、进度开关和实际 Bash 结果。Chat 和 Anthropic 未联网。 |
| [链接与嵌套图片](../../web/src/link_labels_tests.blood) | 核对 HTML、请求记录及控件绑定。保留代码与目标路径，远程徽章只显示文字，本地图片使用会话资源，点击交由外层链接。缓存命中不重复获取图片，未验证重新挂载后浏览器是否保留同一 DOM 节点。 |
| [核心循环](../../src/agent.blood) 和 [恢复测试](../../src/rejection_replay_tests.blood) | 按请求前的历史建立压缩用量基线。422 拒绝未确认编辑时，回滚一次，保留其后的用户消息和附件。无关错误不删图片。 |
| [重试](../../src/retry_contract_tests.blood) 和 [传输](../../src/response_guard_tests.blood) | 分离请求、连接和流中断重试。检查 200 未完结、取消、服务端指定等待、无效图片和终止性错误。 |
| [命令行](../../src/status_command_tests.blood) 和 [导出](../../src/export_mcp_tests.blood) | 状态栏子进程、退出与输出裁剪。HTML 导出从日志和真实输出文件重建消息、图片、命令和用量。MCP 非 Bearer 401 不启动自动登录。 |
| [历史分页](../../src/history_pages_tests.blood)、[搜索](../../src/history_search_tests.blood) 和 [桌面](../../desktop/src/history_tests.blood) | 完整轮次分页、撤销、未写完的尾行和失效游标。按用户隔离搜索缓存。取消标记已有测试，连接断开后的自动取消仍待核实。 |
| [收藏](../../web/src/favorites_tests.blood)、[数学公式](../../web/src/tex_tests.blood)、[图片](../../web/src/picture_tests.blood) | 独立配置下的内置浏览器验证了收藏刷新保存、Flash High 回复、提问、分数和带边线矩阵。实际放大后宽高从约 602 变为 752 像素，Esc 关闭预览。触控手势只在 Blood 事件层测试。 |
| [流式显示](../../web/src/pacing_tests.blood) | 覆盖原版的四种时钟场景。官方 Blood Web 桥接只给帧时间，当前按超出一帧的间隔估计绘制成本，仍需验证实际 UI 占时、文本选择和减少动态效果设置。 |
| [文件引用](../../web/src/attachment_reference_tests.blood) | Web 的明确路径入口和桌面系统选择器保留原路径。纯浏览器不能从拖入的 File 获得本机绝对路径，Blood 0.0.25 桌面接口也只预留了 FileDrop 能力。微信拖入和 Shift 拖入仍未复现。 |
| [站点标志](../../web/src/site_icons_tests.blood) | 代码托管站点和可识别的私有地址不请求远端图标。普通网站只传主机名，禁止 Referer。图标失败后长期记住该站点尚未实现。 |
| [原生交互](../../desktop/src/interaction_tests.blood) | Windows 窗口标题栏、侧栏手形标志和桌面快捷方式已核实。窗口自动输入受系统完整性级别限制，未提升权限。原生分页已测试控制器和视图状态，未完成鼠标操作验收。 |

### 上游 ca4b4ec 的真实对照

[四题对照](paired-review-ca4b4e.json)使用 BloodHand 核心 SHA-256 `ff64ee5be624ae03fac41898ee5305f970f5c4f157dbff54716fa9bc70b33992`。双方使用同一份题面、相同的初始文件、相同的首请求规范和同一个本地路由。按题交替先后顺序。[Magpie 记录](gateway-review-ca4b4e.json)核对了 8 个会话，45 次请求均为 High 和 HTTP 200，均由 `minimax-cn` 处理。没有验证另两个来源的实际切换。

| 任务 | FreeHand 秒 | BloodHand 秒 | 请求数 FreeHand / BloodHand | 交付物 |
| --- | ---: | ---: | ---: | --- |
| fix-git | 21.925 | 19.890 | 7 / 7 | 双方通过 |
| log-summary-date-ranges | 50.317 | 64.144 | 6 / 6 | 双方通过 |
| constraints-scheduling | 18.990 | 17.963 | 3 / 3 | 双方通过 |
| sqlite-db-truncate | 42.463 | 45.935 | 5 / 8 | 双方通过 |
| 合计 | 133.695 | 147.932 | 21 / 24 | 双方 4/4 |

FreeHand 模型耗时共 80.400 秒，工具 45.000 秒。BloodHand 分别为 84.100 秒和 62.738 秒。两边分别读取各自的日志，计时精度和所执行的命令有差异。这一轮含同时进行的编译，只能用于行为回归。每个构建每题一次，不作稳定加速结论。

[主循环回放](loop-review-ca4b4e.json)使用上面四题的 FreeHand 实际响应和命令结果，逐条检查 BloodHand 生成的 21 份请求，其中 17 份是后续请求。四题均匹配结束原因、回复、会话内容和总用量，故意改错调用编号时四题都检出了差异。此场景为单用户的成功任务，排除了传输重试、压缩和手工编辑对话。

[终端与 Web 实跑](interactive-review-ca4b4e.json)使用更早的构建 `12a25b7c583b2217e4083f00077a06de1e810e4aa9aae2d60fee38295189c754`。双方的两种入口都得到 75，首请求分别一致。另一次续聊中，模型自行查看记录后触发第二次压缩，系统因摘要不会缩小上下文而跳过。[续聊校验](../../bench/src/continuation.blood)改为检查每次通知顺序、摘要隔离、归档、输入、结果和计量。原先的六次调用记录和新跑的三次调用记录都通过。重构后的核心也通过了同题实跑，第二次请求在日志中单独标明 `purpose=compaction`。

在内置浏览器打开真实 Flash High 对话，实测 [任务清单](../../web/src/blocks.blood) 的勾选与空框使用不同样式，四行待办和已完成项正文左边对齐。回退默认只处理对话，勾选文件时显示 `total.txt +0 −1`。切回仅对话并确认后，输入框恢复原文，文件仍为 75，原始 CSV 逐字节未变。验收核心为 `ac1d9c97d819b7d333a9035a66dfc6d328ecb97e4d8c19038908c0bb520acac7`。

旧版本的[终端与 Web 对照](interactive-review2-ca4b4e.json)使用上述 `ac1d9c97` 构建。终端两边请求数为 2 和 3，Web 为 3 和 2，四个交付物均为 75。同一构建的续聊发生一次有效压缩、三次计费请求。跨轮草稿保留，迟到答复只送达一次，重复提交被拒绝。[早期样本复查](loop-current-ef3316.json)重放了另一批四题的 27 次真实请求。

### 上游 ef33166 的真实对照

#### 固定运行中配置后

[本轮结果](paired-loop-ef3316.json)对应核心 SHA-256 `4e0033546f0272f19a1fe7bc8faabb87447b831b308dfcb0434ba20f55cbb491`。同组 DeepSeek-V4.1 Flash High，4 对初始任务、文件和规范化首请求一致。双方 4 题全部通过，任务执行顺序交替。[网关记录](gateway-loop-ef3316.json)显示 8 个会话的 53 次请求均为 High，HTTP 200，来源均为 `minimax-cn`。最后一列是双方从模型收到的回复次数。

| 任务 | FreeHand 秒 | BloodHand 秒 | FreeHand / BloodHand 请求数 |
| --- | ---: | ---: | ---: |
| fix-git | 24.836 | 28.522 | 7 / 9 |
| log-summary-date-ranges | 153.073 | 22.604 | 7 / 5 |
| constraints-scheduling | 35.412 | 18.323 | 4 / 4 |
| sqlite-db-truncate | 50.263 | 61.011 | 9 / 8 |

两边各有 2 题用时较短。FreeHand 的模型请求用时合计 93.100 秒，工具合计 146.600 秒。BloodHand 分别为 95.153 秒和 33.138 秒。日志汇总题中，FreeHand 第二次 Bash 执行耗时 102.1 秒。此处保留原始样本。运行期间另有编译和回归测试，无法从该命令推断框架耗时或将它归因于某一具体原因。此轮用于行为对照。后续性能实验需固定构建、隔离并发负载、重复执行同一任务，分别比较 FreeHand 和上一轮 BloodHand。按题分列总耗时、模型、可比命令、剩余时间和通过率，保留单次数据并报告平均数与中位数。

#### 较早的独立实跑

使用相同的 Terminal-Bench legacy 题面、起始文件和 Magpie 的 `group/deepseek-v4.1-flash` High。[任务结果](paired-review-ef3316.json)中双方都通过 4 道题的产物检查，4 对规范化首请求匹配。[网关记录](gateway-review-ef3316.json)核实 8 个会话、48 次请求均为 High 和 HTTP 200，全部落在 `minimax-cn`。本轮独立运行使用的 BloodHand 核心 SHA-256 为 `f1775c5d8b454ad8d7788480c6b93bf3ba21c4e6ae59a6bd2cc79c03762d6e2c`，之后又修正了嵌套仓库、会话回退、命令标题和协议字段。

| 任务 | FreeHand 秒 | BloodHand 秒 | FreeHand 请求 | BloodHand 请求 |
| --- | ---: | ---: | ---: | ---: |
| fix-git | 27.890 | 18.322 | 7 | 7 |
| log-summary-date-ranges | 19.337 | 16.760 | 6 | 5 |
| constraints-scheduling | 24.315 | 22.919 | 3 | 4 |
| sqlite-db-truncate | 78.499 | 52.606 | 6 | 10 |
| 合计 | 150.041 | 110.607 | 22 | 26 |

双方工具执行耗时共 21.500 秒和 22.193 秒，模型请求耗时共 113.200 秒和 87.317 秒。每题只跑一次，命令、上下文、工具数量和服务负载都会变化。该记录用于功能回归，不能据此量化框架加速比。

[真实轨迹回放](loop-review-ef3316.json)把 FreeHand 的 22 次模型请求、18 次后续请求及 18 次 Bash 放进 BloodHand 正式循环。逐次请求、结束条件、最终答复、持久化历史和用量匹配，4 次篡改的调用编号均被拒绝。回放时与实跑保持相同的用户名环境，工具描述也逐字核对。另在真实的 fix-git 轨迹上每两轮限停，分别在原会话和重新打开会话后继续。回放不会再次请求外部模型。

随后以核心 `1fa7f1f869a9300ad7255f639f637b7b0e97525f78756fdecf57851e99216d30` 运行[交互对照](interactive-review-ef3316.json)。终端和 Web 控制器的四次 CSV 任务都答出 75，两组首请求分别匹配。真实的压缩续接检查了摘要通知与主请求顺序、原输入归档、交接码以及上下文用量基线。另一个真实会话的异步问题跨进程保存，迟到答案只交付一次，重复提交被拒绝。

在隔离的 Web 页面内，实际向同一 High 路由发送复制 CSV 的任务。回复里，链接标签同时包含本地图片、粗体、斜体、删除线和代码，远程徽章只显示替代文字。本地图片的自然宽度为 1024，未独立获得焦点或按钮角色。点击它打开了外层 CSV 文件。选择仅回退文件时，预览显示新增的副本将删除 5 行。确认后磁盘原文件和对话均保留，副本消失。测试标签页与服务已关闭。

### 上游 7c4062a 的真实对照

本轮使用 `group/deepseek-v4.1-flash` 和 High。[公开任务](paired-review-7c4062.json)来自同一个 Terminal-Bench legacy 提交。四对题面、起始文件和首请求分别匹配，双方都通过 4 道题的产物检查。[网关记录](gateway-review-7c4062.json)核实 8 个会话共 53 次请求均为 High、HTTP 200，全部落到 `minimax-cn`。这次未观测到其他来源。候选核心 SHA-256 为 `93bd28f6a2e122bb15dd2255e6761df2871764f525dd64d27f9381ec3c840fc0`。此后又有上下文和轮次上限修复。

| 公开任务 | FreeHand 秒 | BloodHand 秒 | FreeHand 请求 | BloodHand 请求 |
| --- | ---: | ---: | ---: | ---: |
| fix-git | 26.982 | 24.829 | 6 | 7 |
| log-summary-date-ranges | 85.679 | 33.532 | 7 | 8 |
| constraints-scheduling | 26.202 | 18.589 | 4 | 3 |
| sqlite-db-truncate | 46.074 | 60.754 | 9 | 9 |
| 合计 | 184.937 | 137.704 | 26 | 27 |

本轮 FreeHand 与 BloodHand 的工具耗时分别为 87.900 秒和 32.064 秒，模型输出分别为 10,573 和 14,554 Token。两端命令和外部负载不同。结果用于功能验收，不能据此推断语言或框架的性能收益。

[真实轨迹回放](loop-review-7c4062.json)使用 FreeHand 采集到的 26 个请求，其中 22 个为后续请求，另有 22 次 Bash。四条轨迹的请求内容、停止位置、最终答复、保存的上下文和用量均匹配。四次篡改工具调用 ID 都被比较器拒绝。此回放直接读取已有响应和命令输出，不发起新的模型调用。它不检验传输层、编辑和压缩分支。

两轮独立交互见[第一轮](interactive-review-7c4062.json)和[第二轮](interactive-review-b-7c4062.json)。两端分别在终端、Web 控制器上完成同一个 CSV 任务，结果均为 75，每对首请求摘要相同。另行运行的真实压缩续接和跨进程问题恢复用例通过。浏览器检查所用的 34 轮分页会话由隔离测试日志扩展而来，首屏 32 轮，加载后 34 轮。没有把复制的日志计入模型运行次数。

后续性能阶段将同时比较 BloodHand 与锁定 FreeHand、BloodHand 与自身上一版。按题重复并交替顺序，按相同输入和命令分类核对工具耗时。保留单次原始值、成功率、样本数、均值、中位数和离散程度。模型请求数仅作诊断，首请求、任务产物、后续状态和工具配对仍为功能门槛。

### 同一上游提交的上一轮对照

真实对照分别检查任务产物与第一条请求。随后把同一轮 FreeHand 的 4 条轨迹交给 BloodHand 的正式循环，复核后续请求、工具调用和退出条件。[回放记录](loop-7c4062.json)涵盖 22 个已完成请求，其中 18 个为后续请求，另有 18 次 Bash。四条轨迹的停止位置、最终回答、保存的上下文和用量均吻合，四次故意改错调用 ID 均被拒绝。回放只覆盖已采集的轨迹，不能证明所有分支等价。

本轮真实运行的入口在 [bench/src](../../bench/src)。使用同一份测试数据和模型配置，先运行 `paired 1`，再用运行目录名分别执行 `report` 和 `gateway`。`surfaces all` 对照交互入口。`forms`、`boundaries`、`live`、`continuation`、`terminal` 和 `documents` 单独检查跨轮问题、排队、中断、压缩、终端和文档。输出报告不保存密钥。

[公开任务的原始对照](paired-7c4062.json)与[网关审计](gateway-7c4062.json)来自同一轮运行。使用原始题面、同一初始文件以及相同的 Magpie 路由 `group/deepseek-v4.1-flash` 和 High。参考端从独立目录启动官方源码。四对首请求均匹配，八次任务都通过产物检查。49 次模型请求在本轮全部命中 `minimax-cn`，均为 HTTP 200。未验证路由中的其他来源。

| 公开任务 | FreeHand 秒 | BloodHand 秒 | FreeHand 请求 | BloodHand 请求 |
| --- | ---: | ---: | ---: | ---: |
| fix-git | 25.372 | 47.576 | 6 | 8 |
| log-summary-date-ranges | 19.175 | 46.195 | 4 | 5 |
| constraints-scheduling | 21.664 | 39.106 | 3 | 7 |
| sqlite-db-truncate | 54.957 | 54.304 | 9 | 7 |
| 合计 | 121.168 | 187.181 | 22 | 27 |

配对运行时机器还在编译、执行测试，双方分别采用了自己的解题步骤。工具运行时间分别约 25.5 和 67.5 秒。没有据此判断框架开销或推理能力，未开始统一性能优化。实跑使用的 BloodHand 可执行文件 SHA-256 为 `00abbd1e2bd4fa207ce3303e6c38275a8406bf7ec9959a1a4b1f5b0f1be99f1b`。之后又修复了其他供应商的报文处理和界面撤回附件，相关行为另作测试。

| 路径 | 可复查的行为 |
| --- | --- |
| [交互首请求](interactive-7c4062.json) | 同样的 CSV 和原题，终端两端分别请求 2 次，Web 接口分别请求 2、3 次，全部得到 75。每一对的初始请求摘要一致。 |
| [长输入交接](../../bench/src/continuation.blood) | 真实模型读取 250 行清单。第二轮经压缩后正确交回 ROSE-314。压缩摘要、归档和用量检查通过。首次请求未见传输回退事件，实际传输协议未经独立确认。 |
| [核心对话](../../bench/src/boundaries.blood) | 后续消息独立开始新一轮，三轮分别返回 75、4、31。运行中更改进度偏好不改变当轮请求。中断时排队文本回到对应会话草稿，没有写入模型上下文。 |
| [提问交接](../../src/question_handoff_tests.blood) | 真实模型先提出异步问题，插入独立的算术题得到 15，再提交 CSV。模型收到一次回答，重复提交被拒绝。停止会清理表单，答复撤回可保留原选择。 |
| [交互撤销](../../bench/src/live.blood) | 创建 total.txt，排队只读追问。先撤销只读轮，文件应保留。再撤销写入轮，仅移除新增文件。实测通过提问、停止命令和继续对话。 |
| [空回复](../../src/empty_replies_tests.blood) | 本地测试验证保留用量及用户插话、两次重试和第三次失败。工具和截断重置连续计数，拒绝分支直接停止。 |
| [标题](../../src/title_tests.blood) | 自动命名另用上游 Low 设置，不计入主对话，手动命名优先。真实对照用的交互配置关闭自动命名，命名分支只做了离线测试。 |
| [终端](../../bench/src/terminal_probe.blood) | 两个独立 PTY 的工作目录、输出、改尺寸、打断、关闭、退出码 7 和跨会话拒绝均通过。提问计时和焦点切换另有离线测试。 |
| [Web 附件](../../bench/src/documents.blood) | 同源真实上传两个文件并读取一次，错误来源被拒绝。内置浏览器初次上传遇到 Wrong origin，修正页面来源策略后 input.csv 回填到草稿。确认设置页和 High 档位。尚未确认刷新后的附件回显。 |
| [原生桌面](../../desktop/src/workflow_tests.blood) | 独立窗口的标题栏与侧栏均显示红色手形标志，模型栏显示 DeepSeek Flash 和 high。桌面快捷方式指向本项目启动器，图标文件存在。 |
| [撤回和恢复](../../src/returned_drafts_tests.blood) | 对两个内容相同的排队项按独立 ID 撤回，保留未撤回的消息。原始草稿和文件卡片分开保存，模型输入中的文件展开内容不会重复进入草稿。 |
| [其他协议](../../src/provider_message_tests.blood) | 在本地检查工具字段、分段推理、消息阶段、调用 ID 配对和工具结果分组。官方直连 Astra 的指令前缀按最新提交自动启用，网关、Persistent 和压缩请求沿用原顺序。没有调用其他供应商的账号。 |

## 早期回归记录

以下结果对应 [bbd9ba0](https://github.com/microsoft/FreeHand/tree/bbd9ba0b90d56904eb70bd5d6033d6b32d07adac)。

此前的核心、终端、桌面和 Web 变更也均用 Blood 编写。下方“Windows 本地性能”记录的是旧版本的测量值。

| 问题 | 复现与验收 |
| --- | --- |
| [工具运行](../../src/tool_flow_tests.blood) | 真实 Bash 输出分段到达，按字符截断并保留完整日志。恢复到事件游标时区分工具输出和模型回答。错误参数、普通工具异常和用户中断分别处理。 |
| [压缩回退](../../src/compaction_rollback_tests.blood) | 修复前两个用例恢复后分别只有 1 条和 3 条，均丢掉最后一条消息。现在记录压缩前已归档的尾部消息数，只补回随后到达的消息。重启和手工编辑回退测试检查顺序、重复、上一份已接受记录和计费边界。 |
| [插话](../../src/steering_tests.blood) | 测试覆盖插话消息的认领、接收和真正使用，图片阻塞后续文字，已排队消息不会提前送入请求。真实 Magpie 回环测试中曾出现 WebSocket 连接失败，随后经 HTTP 正常回答。日志未说明连接失败原因。没有用其他供应商账号验证远端 WebSocket 成功插话。 |
| [CLI](../../src/cli_parity_tests.blood) | 真实 `check` 指定 Flash High，列出 42 个模型，2 次模型调用，33 个流式事件，完成 Bash 校验。目录刷新测试覆盖成功后一天、失败后一小时的间隔、禁用、并发锁与报价选择。清理测试仅操作临时目录。用量测试使用构造的日志，不扫描真实用户目录。 |
| [原生桌面](../../desktop/src/terminal_tests.blood) | 无窗口场景接入真实本地控制器，检查服务重启保留草稿、伪终端与对话分离。角标仅检查图标像素与焦点状态。开发目录未执行安装。 |
| [Web](../../web/src/markdown_tests.blood) | 表格、转义竖线、代码围栏、基本语法着色、常用数学符号与分式、代码内图片不触发资源请求。通过 Blood Web 的视图树和 WASM 构建检查，未做浏览器视觉验收。 |

[此前配对原始报告](paired-features-021.json)包含 4 道 Terminal-Bench legacy 题，双方各 4/4，初始请求与任务输入匹配。FreeHand 的 24 个完成请求和 BloodHand 的 26 个完成请求分别来自模型自己的选择。[网关审计](paired-features-021-gateway.json)核对了 8 个会话、51 次请求，全部指定 `group/deepseek-v4.1-flash` 和 `high`，均命中 `minimax-cn`。50 次返回 200，FreeHand 另有一次 529。配对完成后还修复了压缩回退、重试提示和清理保护，表中用时只对应配对当时的版本。

| 公开任务 | FreeHand 秒 | BloodHand 秒 | 结果 |
| --- | ---: | ---: | --- |
| fix-git | 35.430 | 19.933 | 均通过 |
| log-summary-date-ranges | 17.009 | 129.259 | 均通过 |
| constraints-scheduling | 29.992 | 24.780 | 均通过 |
| sqlite-db-truncate | 107.992 | 76.360 | 均通过 |

BloodHand 三题更快，总耗时 250.332 秒，FreeHand 总耗时 190.423 秒。日志汇总题里 BloodHand 第三条 Bash 即耗时 98.732 秒，同期还在本机编译。保留全部样本，不能把差异归因于语言。新一轮[固定轨迹回放](loop-features-021.json)检查 24 个完整请求、20 个后续请求和 22 次 Bash，四条轨迹的结束位置、回答、落盘记录、公开摘要事件和用量一致。四次错误调用 ID 均被拒绝。网关重试发生在回放边界之外。

早期阶段的索引数字只适用于当时的提交，现有定义和关联情况见[当前验收索引](../README.md#存档与工具输入)。

关联数量按[测试索引](coverage-021.json)的 scope 字段统计。JS 仅列文件，未拆分内部断言。

### 真实交互和长输入

- [交互测试](../../bench/src/live.blood)用了 10 次模型调用、6 次工具调用。模型算出 75 并写入文件，排队消息得到行数 4。验证差异和撤销后，选择 west 得到 27。打断 Bash 后，继续对话又得到 75。原始输入文件保持不变。
- [压缩续聊测试](../../bench/src/continuation.blood)在独立配置中启用压缩和 WebSocket 尝试，默认配置不变。发给模型的第一条消息包含 250 行清单和交接码。第二次发消息触发一次摘要，归档保留原始输入，当前上下文保留摘要。模型答出 `ROSE-314`。包括摘要共 3 次模型调用，输入 8,430、缓存命中 1,664、输出 828 Token。压缩前记录为 3,883 Token，压缩后估算 568 Token，二者口径不同。测试检查整段输入和归档，允许摘要引用个别行。该用例可用 `blood run trials.main -- continuation` 重跑。
- 先前一次综合测试和其他构建同时运行时，文件回退用例超时，部分用例未获执行。单独运行整组后通过。日常验证建议依次运行各个 Blood 构建及测试命令。

## 核心循环

[回放结果](loop-021.json)覆盖上面版本的四条非交互式命令行任务轨迹。用 [Blood 测试层](../../src/loop_replay_tests.blood) 代替正式运行中访问网络与执行 Bash 的两个操作，调用相同的 [answer_loop](../../src/agent.blood)。回放以原版首条输入为起点，每轮重建整份请求，比较通过才读取原版的真实响应。工具名、参数、顺序与调用 ID 必须匹配。Bash 输出从原始日志重新读取，由 BloodHand 负责截断、加退出信息和放回上下文。没有执行历史命令。

第一轮的 30 个请求和 33 次 Bash 调用已在优化后复验。[第二轮回放](loop-after-021.json)使用新跑的四条 FreeHand 轨迹，检查 23 个请求，其中 19 个后续请求、21 次 Bash 调用。终止轮、返回文本、落盘记录、公开摘要事件和 Token 合计匹配。在每条轨迹中故意改错一个调用 ID，比较器均拒绝。忽略 JSON 对象键顺序，沿用原会话的缓存标识，替换临时记录路径，允许状态行末尾的运行时长不同。数组次序和工具输出保留。

在独立测试环境中将 `BLOODHAND_LOOP_TRIAL` 指向本机配对试验的轮次目录，`BLOODHAND_LOOP_REPORT` 指向新的报告路径。沿用试验中不传入用户名变量的环境，执行 `blood test --engine native -k "bloodhand.ordered request comparison" --timeout 60`。未设这两个变量时只测试比较器。真实响应记录留在本机，不随报告分发。

回放检查的是同一外部输入下的决策和状态变化，不能单独验证网络传输、流式事件解析、命令执行或模型智能。此次只包含单用户、无压缩、无重试的常规路径。独立实跑另列如下。

## 独立实跑与客户端

| 范围 | 证据与结果 |
| --- | --- |
| Terminal-Bench legacy [第一轮](paired-021.json)和[优化后](paired-after-021.json) | 修复 Git、按日期汇总日志、约束排班、截断 SQLite 恢复。两轮双方均为 4/4，题面、初始文件与规范化首请求一致。新一轮耗时中位数 FreeHand 51.13 秒、BloodHand 29.10 秒。两边输出量和工具执行时间差异较大，实跑期间另有测试与编译，不能据此归因于语言或本轮优化。 |
| 路由[第一轮](paired-021-gateway.json)和[优化后](paired-after-021-gateway.json) | 两轮分别 55 和 48 次请求，均为 Magpie `group/deepseek-v4.1-flash` High，均返回 200。两轮全部命中 `minimax-cn`，没有验证另两路。 |
| [交互对照](interactive-021.json) | 原生伪终端与 Web 回环接口，双方分别计算出 75，同一入口的首请求一致。Web 接口测试不覆盖浏览器布局。 |
| 桌面 | 先前已检查快捷方式、窗口标题栏和侧栏红手标志。本轮使用 [Blood 无窗口场景](../../desktop/src/workflow_tests.blood)验证键盘、指针、查找、通知、改键与控制器重启，另接入真实伪终端和[模型任务](../../desktop/src/interaction_tests.blood)，核对输出 75、文件差异和未读状态。未在可见窗口回验新功能或任务栏闪烁。 |
| 文档预览 | [Blood 文档测试](../../bench/src/documents.blood)检查桌面与 Web 的回环链接、资源访问和失效，另用真实双页 PDF 核对分页面文字、两幅不同的 1152 × 1440 原页图像、越界页码和过期版本。图像通过本机已有的 Poppler 生成。无窗口场景检查翻页、缩放、文件切换与过期回包。 |

独立实跑比对首请求时只消除每次运行产生的会话标识和本地路径差异。模型自行选择的命令、跳数、耗时与费用是诊断数据。现有样本不足以证明模型能力等价。[真实交互](../../bench/src/live.blood)另行检查了排队、快照、差异、撤销、选择回答、打断工具和续聊。

## Windows 本地性能

[Blood 对照程序](../../bench/src/compare.blood)比较同一轮功能变更之后、优化之前和之后的两个 BloodHand 原生程序。每组共用一个隔离目录，预热一轮，交替先后顺序运行 11 轮。每轮检查 CLI 排序或控制器返回行数，并比较两边完整响应字节。表内为[原始样本](performance-021.json)换算成的毫秒，包含进程通信和序列化。仅 CLI 一行含进程启动。测试不访问模型，也不包含 GUI 绘制。

| 操作 | 优化前中位 | 优化后中位 | 优化前 P95 | 优化后 P95 |
| --- | ---: | ---: | ---: | ---: |
| CLI 列出 1,000 个会话中最近 30 个 | 377.9 | 292.7 | 417.4 | 324.2 |
| 刷新 1,000 个会话的工作台和已读状态 | 759.4 | 486.2 | 1030.0 | 692.9 |
| 打开 1,200 条消息 | 28.4 | 26.9 | 32.5 | 31.9 |
| 筛选 1,000 个会话并取首屏 60 行 | 285.3 | 219.5 | 400.5 | 268.9 |

同一程序对自身做三轮[校准](calibration-021.json)，中位数相差约 1%–8%。打开长对话的变化较小，暂不认定有稳定收益。11 个样本时 P95 是最大值。复跑沿用 bench 环境，将 `BH_BEFORE` 和 `BH_CANDIDATE` 指向两份不同版本的本机程序，在 `bench/` 执行 `blood run trials.main -- compare 11 <报告绝对路径>`。

| 本机控制器 | SHA-256 |
| --- | --- |
| 优化前 | `342c32278e7d297610c4c303e36ce8a764a1e075dfb3502367fa0102407b8d10` |
| 优化后 | `2cbeddc5cf5680f9edc1277595a236a2b39d384529e8ba63f70d9fc73ba874bc` |

## 514 项复审与后续验证

原批 1,929 项均有逐项结论。详见[上游定义和本地证据](review-779653.md)。其中 1,421 项关联断言，258 项部分覆盖，129 项待实机验证，114 项原版专属，7 项明确有差异。另列新增的 50 项有 29 项找到相关断言，其余 21 项包括语言切换、翻译资源、表格选择与主动提问。

从[上轮 658 项](../review-658.json)中排除已关联的 144 项，本轮 514 项分为[核心 101](../core-514.json)、[网络 8](../dial-514.json)、[终端 86](../terminal-514.json)、[桌面 11](../desktop-514.json)、[Web 输入 137](../input-514.json) 和 [Web 工作区 171](../work-514.json)。新增 234 项直接关联，258 项部分覆盖，8 项需实机，12 项为原版专属，2 项明确缺失。Blood 工具检查集合、重复项、实现路径与具名测试，具体断言仍需结合测试内容和平台运行记录判断。

复审发现的两个缺口是拖入文件时的品牌色高亮和旧桌面服务重启。其他未完全覆盖的行为包括跨窗口恢复、Copilot 进程复用和 HTTPS 代理嵌套 TLS。另有 5 项此前记录的差异，包括显式 ChatGPT 登录仍限制官方主机、文件拖放无法从浏览器获取真实路径、图标失败只能按可见尺寸判断。保留了路径文本、Shift 确认和原始引用卡片的测试。官方桥接没有改动。

真实路由对照使用独立配置、项目和会话。Windows 核心 `4c66e002c7914732964f65c46b4b64dbcd4425b95ff60d10015d133a68e86a24` 在 [4 轮 Web 与 CLI 接续](handoff-514-779653.json)中取得与 FreeHand 相同的回复和文件内容。两端使用 Magpie 的 `group/deepseek-v4.1-flash`，思考等级 High。另行验证了迟到回复只交付一次、设置在下一轮生效、工具中止和恢复、文件快照及撤销。路由调用次数只用于记录。本次结果针对该构建，不覆盖后续新增的外围改动。

| 顺序 | 下一批检查 | 验收依据 |
| --- | --- | --- |
| 1 | 跨窗口中断、停止时尚未送达的消息、附件顺序和连接切换 | 在下一次实际发出的请求中检查内容、顺序和重复项，配合持久化记录核对 |
| 2 | Web、终端、桌面各自的文件选择、拖放、问题分组、素材预览和恢复 | 同一任务跨入口接续，核对可见状态、草稿与模型接收的内容 |
| 3 | 其余平台和安装检查、语言切换以及界面操作 | 保留各平台独立记录，明确哪些依赖真实窗口和账号 |
| 后续 | 统一性能优化 | 使用固定任务多轮实跑，分别比较 FreeHand 与本轮 BloodHand、前后两版 BloodHand。先核对交付和请求，再报告耗时分布 |

- [上游显式登录判断](https://github.com/microsoft/FreeHand/blob/7796539ce4517cffaf365db940dd6c464ac91e52/src/freehand/runtime/agent.py#L710-L725)在 `auth=chatgpt` 时允许使用自定义地址。[BloodHand 凭据选择](../../src/credentials.blood)要求订阅令牌只用于官方地址。保留这项限制，单列为差异。网关使用独立配置的密钥。

- 默认 Magpie 仍经 HTTP 交付后续消息。已实现 Responses WebSocket 插话和退回 HTTP 的分支。远程 WSS 依赖 Blood 官方预览版 HTTP/TLS 库，未做真实远程连接、证书环境或生产稳定性验收。Anthropic 缓存保活只做了离线规则测试。
- Web 可通过原生文件表单选择文件。剪贴板文件、直接拖到消息区及桌面特有的原始文件引用尚未全部对齐。桌面 HTML 阅读模式只提取静态正文。PDF 原页图像依赖系统可找到的 `pdftoppm`，缺失时退回文本，完整布局可手动在浏览器打开。
- 侧栏按页查询和筛选，概览仍会携带完整会话列表。新版角标、托管安装更新和异常断线恢复尚未全部在真实窗口回验。Web 支持嵌套列表和常见公式。复杂 TeX 环境、原生 MathML 和完整代码着色仍有差异。
- 没有在其他供应商账号、Linux 或 macOS 上做在线验收。上游全量测试尚未逐项完成移植。锁文件的移植与验收提交保持为空。
