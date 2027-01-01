# Blood 0.0.26 静态检查记录

> 本页保留功能验收时的历史记录。性能阶段已逐项处理下面的 60 条建议，最终为 0 条。见 [优化处置](blood-optimization-3650ace.md#静态检查) 及 [最终检查](performance-3650ace/build.json)。

本轮 `blood lint` 退出 0。上次 61 条建议，现有 60 条。按文件、规则、函数名和重复次数比对，无新增规则或位置。唯一消除的是 `headless_finish` 吞掉快照结束失败的提示，已将错误写入 [快照警告记录](../src/snapshot_jobs.blood#L59)。未更改 lint 规则或增加豁免。

逐项检查可能影响功能的 15 个连续字符串参数定义与 15 个忽略失败点。保留的失败处理主要是可选后台操作、失败后的清理和已有索引前置检查的容器操作。对照的是实际语义，不保证后台清理必定成功。复制、命名和循环改写留到正常维护或性能工作。

| 规则 | 上次 | 当前 |
| --- | ---: | ---: |
| `swappable_str_params` | 15 | 15 |
| `silent_try_discard` | 15 | 14 |
| `manual_for_else` | 10 | 10 |
| `unmarked_copy` | 7 | 7 |
| `needless_clone` | 4 | 4 |
| `unused_needs` | 3 | 3 |
| `unused_fails` | 2 | 2 |
| `shadowed_param` | 2 | 2 |
| `large_copy_struct` | 1 | 1 |
| `remove_front_in_loop` | 1 | 1 |
| `map_double_probe` | 1 | 1 |

## 现有项目

| 位置 | 检查 | 审查结论 |
| --- | --- | --- |
| [trials.validate_handover · 44](../bench/src/continuation.blood#L44) | `swappable_str_params` | 归档目录、前后事件和回答按序传入。 |
| [trials.Memory · 25](../bench/src/controlled.blood#L25) | `unmarked_copy` | 复制语义声明建议，本轮不改所有权。 |
| [trials.prepare · 72](../bench/src/fixtures.blood#L72) | `swappable_str_params` | 任务名、题库根、临时环境和工作区的调用顺序一致。 |
| [trials.setup_git · 46](../bench/src/fixtures.blood#L46) | `swappable_str_params` | 父目录、工作目录、来源和目标仓库分开传入。 |
| [trials.run_until · 92](../bench/src/live.blood#L92) | `silent_try_discard` | 测试已报告超时或等待问题。停止测试任务的二次错误不覆盖原失败。 |
| [trials.run_until · 115](../bench/src/live.blood#L115) | `silent_try_discard` | 测试已报告超时或等待问题。停止测试任务的二次错误不覆盖原失败。 |
| [trials.tty_call · 22](../bench/src/terminal_probe.blood#L22) | `swappable_str_params` | 先会话，再终端、操作和额外参数。双 PTY 流程已执行。 |
| [trials.sample_mcp · 13](../bench/src/tool_server.blood#L13) | `unused_fails` | 错误声明清理留作维护。 |
| [handui.changed_field · 31](../client/src/tiers.blood#L31) | `needless_clone` | 借用与复制留待性能阶段。 |
| [bloodhand_desktop.Theme · 4](../desktop/src/theme.blood#L4) | `large_copy_struct` | 主题结构体复制留待性能测量。 |
| [bloodhand_desktop.bridge_action · 42](../desktop/src/webview_requests.blood#L42) | `swappable_str_params` | 分别取 URL、方法、来源与窗口标识，测试覆盖来源和错误方法。 |
| [bloodhand.published_efforts · 62](../src/capabilities.blood#L62) | `manual_for_else` | 循环语法建议，未改变控制流。 |
| [bloodhand.sync_catalog_later · 216](../src/catalog.blood#L216) | `silent_try_discard` | 后台拉取失败使用已有目录。用户当前请求不依赖联网更新。 |
| [bloodhand.undo_plan · 233](../src/changes.blood#L233) | `manual_for_else` | 循环语法建议，未改变控制流。 |
| [bloodhand.fill_chat_ids · 89](../src/chat_calls.blood#L89) | `manual_for_else` | 循环语法建议，未改变控制流。 |
| [bloodhand.login_params · 21](../src/chatgpt.blood#L21) | `swappable_str_params` | 已核对主机、验证值、nonce、状态与回调地址顺序，登录仅离线覆盖。 |
| [bloodhand.entry · 147](../src/cli.blood#L147) | `silent_try_discard` | 仅限可选 catalog-worker 路径。失败不替换当前模型目录。 |
| [bloodhand.measure_wait · 439](../src/console.blood#L439) | `manual_for_else` | 循环语法建议，未改变控制流。 |
| [bloodhand.ContextSize · 3](../src/context_edit.blood#L3) | `unmarked_copy` | 复制语义声明建议，本轮不改所有权。 |
| [bloodhand.save_conversation · 58](../src/conversation_preferences.blood#L58) | `silent_try_discard` | 已保存禁用建议的设置。取消旧建议是清理步骤，已禁用的建议不会继续展示。 |
| [bloodhand.sdk_close · 154](../src/copilot_transport.blood#L154) | `silent_try_discard` | 退出时依次请求取消、删除会话和关闭，必要时中止子进程，清理错误不覆盖原调用结果。 |
| [bloodhand.sdk_close · 157](../src/copilot_transport.blood#L157) | `silent_try_discard` | 退出时依次请求取消、删除会话和关闭，必要时中止子进程，清理错误不覆盖原调用结果。 |
| [bloodhand.sdk_close · 159](../src/copilot_transport.blood#L159) | `silent_try_discard` | 退出时依次请求取消、删除会话和关闭，必要时中止子进程，清理错误不覆盖原调用结果。 |
| [bloodhand.proxy_display · 10](../src/diagnostics.blood#L10) | `manual_for_else` | 循环语法建议，未改变控制流。 |
| [bloodhand.remaining_roots · 5](../src/file_search.blood#L5) | `manual_for_else` | 循环语法建议，未改变控制流。 |
| [bloodhand.stage_install · 79](../src/installation.blood#L79) | `swappable_str_params` | 安装及更新调用的路径、校验键和清单顺序一致。 |
| [bloodhand.SkillScan · 131](../src/instructions.blood#L131) | `unmarked_copy` | 复制语义声明建议，本轮不改所有权。 |
| [bloodhand.commands_with_skills · 236](../src/instructions.blood#L236) | `unused_needs` | 静态能力声明清理留作维护。 |
| [bloodhand.signed_tools · 60](../src/mcp_signin_tests.blood#L60) | `shadowed_param` | 变量遮蔽。检查用途后保留，命名整理单列。 |
| [bloodhand.mcp_drain · 102](../src/mcp_transport.blood#L102) | `unused_needs` | 静态能力声明清理留作维护。 |
| [bloodhand.paste_input · 98](../src/paste.blood#L98) | `shadowed_param` | 变量遮蔽。检查用途后保留，命名整理单列。 |
| [bloodhand.hook_exit · 41](../src/personal_commands.blood#L41) | `swappable_str_params` | 主目录、会话目录、工作目录及脚本传参顺序一致。 |
| [bloodhand.personal_start · 22](../src/personal_commands.blood#L22) | `swappable_str_params` | 命令及状态栏路径的执行目录和脚本顺序已核对。 |
| [bloodhand.picture_number · 33](../src/picture_history.blood#L33) | `manual_for_else` | 循环语法建议，未改变控制流。 |
| [bloodhand.picture_transfer · 53](../src/picture_transfer.blood#L53) | `silent_try_discard` | 非空小队列清理最早的临时图像，访问前检查长度。 |
| [bloodhand.picture_transfer · 53](../src/picture_transfer.blood#L53) | `remove_front_in_loop` | 图像传输队列上限 4，数据结构留待性能测量。 |
| [bloodhand.sidebar_name · 27](../src/projects.blood#L27) | `manual_for_else` | 循环语法建议，未改变控制流。 |
| [bloodhand.verified_host · 24](../src/secure_proxy.blood#L24) | `unused_needs` | 静态能力声明清理留作维护。 |
| [bloodhand.LogPoint · 3](../src/selection.blood#L3) | `unmarked_copy` | 复制语义声明建议，本轮不改所有权。 |
| [bloodhand.sweep_snapshots · 150](../src/snapshot_gc.blood#L150) | `unused_fails` | 错误声明清理留作维护。 |
| [bloodhand.upgrade_excludes · 28](../src/snapshot_stage.blood#L28) | `manual_for_else` | 循环语法建议，未改变控制流。 |
| [bloodhand.collect_steered · 123](../src/steering.blood#L123) | `manual_for_else` | 循环语法建议，未改变控制流。 |
| [bloodhand.FindPoint · 103](../src/terminal_navigation.blood#L103) | `unmarked_copy` | 复制语义声明建议，本轮不改所有权。 |
| [bloodhand.StreamWatch · 142](../src/transport.blood#L142) | `unmarked_copy` | 复制语义声明建议，本轮不改所有权。 |
| [bloodhand.update_notice · 19](../src/updates.blood#L19) | `silent_try_discard` | 后台更新检查启动失败不阻断应用启动。显式更新有独立错误处理。 |
| [bloodhand_web.Marker · 3](../web/src/blocks.blood#L3) | `unmarked_copy` | 复制语义声明建议，本轮不改所有权。 |
| [bloodhand_web.remember_tab · 92](../web/src/document_tabs.blood#L92) | `silent_try_discard` | 仅在数量达到 12 个时移除第一个标签。 |
| [bloodhand_web.mark_draft · 11](../web/src/drafts.blood#L11) | `silent_try_discard` | 遍历期间只移除当前匹配项，随即退出循环。 |
| [bloodhand_web.action · 63](../web/src/icons.blood#L63) | `swappable_str_params` | 动作、参数、图标、无障碍名称分开处理。实测常用操作。 |
| [bloodhand_web.button · 53](../web/src/icons.blood#L53) | `swappable_str_params` | 样式、事件、参数、图标与文字分开处理。实测常用操作。 |
| [bloodhand_web.request_media · 152](../web/src/inline.blood#L152) | `map_double_probe` | 映射查找次数留待性能测量。 |
| [bloodhand_web.input_setting · 8](../web/src/input_limits.blood#L8) | `needless_clone` | 借用与复制留待性能阶段。 |
| [bloodhand_web.nav_action · 3](../web/src/landing_sidebar.blood#L3) | `swappable_str_params` | 导航动作、参数、图标与标题分开处理。 |
| [bloodhand_web.project_picker_add · 68](../web/src/project_picker.blood#L68) | `swappable_str_params` | 项目操作和附加目录的指令与显示文案一致。 |
| [bloodhand_web.project_fold · 62](../web/src/project_rail.blood#L62) | `silent_try_discard` | 只移除已找到且下标在范围内的折叠项。 |
| [bloodhand_web.menu_entry · 11](../web/src/session_menu.blood#L11) | `swappable_str_params` | 菜单项区分标题、事件、目标和图标，实测过非当前行。 |
| [bloodhand_web.with_field · 10](../web/src/session_undo.blood#L10) | `needless_clone` | 借用与复制留待性能阶段。 |
| [bloodhand_web.with_field · 10](../web/src/session_undo.blood#L10) | `needless_clone` | 借用与复制留待性能阶段。 |
| [bloodhand_web.token_input · 110](../web/src/settings_context.blood#L110) | `swappable_str_params` | 阈值和保留量绑定不同键，设置路径已验证。 |
| [bloodhand_web.drop_download · 96](../web/src/work_export.blood#L96) | `silent_try_discard` | 只移除与清理定时器匹配的有效索引。 |
