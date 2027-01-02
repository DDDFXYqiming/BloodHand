# BloodHand 验收记录

本轮对照 [FreeHand 0.2.2 Preview](https://github.com/microsoft/FreeHand/tree/3650ace04a9d71e786bea5e60e77171f7be65fb5)，当前 BloodHand 与参照版本同号，均为 `0.2.2`。历史日志、截图及压缩包记录各自生成时的版本。Windows 成品及源码入口的用法见[安装说明](../docs/README.md)。

## 最新结果

| 需要查证的内容 | 记录 |
| --- | --- |
| 设置中的用量和工作空间 | [明暗主题、窄屏、会话跳转和逐像素对照](settings-3650ace/README.md) |
| 侧栏菜单、归档撤销、首页控件与逐像素比较 | [Windows 实测和差异记录](pixels-3650ace/README.md) · [复测方法](../docs/development.md#前端逐像素对照) |
| 0.2.2 版本对齐 | [关于页版本](about-3650ace/version-0.2.2.png) · [成品校验](about-3650ace/version-0.2.2.json) |
| 设置中的关于页、健康状态、帮助和桌面操作 | [专项验证与桌面截图](about-3650ace/README.md) · [控件测量](about-3650ace/geometry.tsv) |
| 第二轮性能、官方循环回放与最终包 | [性能报告](performance-06967db.md) · [重放方法](performance-06967db/method.md) · [构建信息](performance-06967db/build.json) |
| 0.2.2 双端用户操作、设置与四档宽度 | [最新报告](paired-3650ace.md) · [原图对照](paired-3650ace/index.html) · [成品校验](paired-3650ace/result.json) |
| 活动、已读、查找、附件、草稿与窗口布局 | [前端回归、验收截图和复现方式](flows-3650ace.md) |
| 消息操作、时间、标题、工具和任务栏 | [真实会话与桌面通知复验](replies-3650ace.md) |
| 新建页、右侧工作台、文件和 Git | [本轮截图和实测](workbench-3650ace.md) |
| 功能范围、20 条前端流程和平台限制 | [功能验收](closure-3650ace.md) · [371 条场景归组](scope-3650ace.md) |
| 版本升级的变化、界面实测和已知差异 | [移植记录](rebase-3650ace.md) · [逐项审查](review-3650ace.md) |
| 性能改善、回退和测试重跑 | [性能报告](performance-3650ace.md) · [最终构建与校验值](performance-3650ace/build.json) |
| 三个版本的公开任务交付 | [36 次原始结果](performance-3650ace/rotation.json) · [统计](performance-3650ace/distribution.json) |
| 复现实验、源码优化和静态检查 | [复现方法](performance-method-3650ace.md) · [Blood 优化记录](blood-optimization-3650ace.md) |

上一性能版本首次全量测试通过 1501/1502，唯一失败的 Bash 超时检查按原条件独立复验 3 次均通过。最终 `blood lint` 为零提示。功能阶段的 [60 条建议](lint-3650ace.md) 和 [1496 项测试](closure-windows-3650ace.json) 是优化前的记录。

## 如何判断主循环是否对齐

对同一输入状态，检查系统提示、工具定义、原生协议记录、请求重建、工具结果回传和结束规则。另用真实任务检查交付文件、会话连续性和用户操作。模型选用的命令、调用次数及回复措辞可以不同。详见[优化版四轮接力](performance-3650ace/handoff.json)、[功能版四轮接力](closure-handoff-3650ace.json)和[早期比对方法](archive/README.md#如何判断主循环是否对齐)。

## 存档与工具输入

[旧版存档](archive/README.md)保留早期版本的说明和原始证据。[重构清单](archive/checklist-3650ace.md)记录了当时的任务编号，当前状态见[双端验收报告](paired-3650ace.md)。

供 `upstream check` 和 `trials.main` 使用的[文件清单](reference.json)、[测试映射](test-links.json)、[审查分组](review-map.json)、`*-514.json`、`review-658.json` 及 `review-added.json` 保留在此目录。优化前的 [0.2.2 测试索引](coverage-022.json) 保留原始行号和分类，可从[开发文档](../docs/development.md)中的命令生成新索引。
