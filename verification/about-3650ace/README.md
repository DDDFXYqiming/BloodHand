# 设置 → 关于

Windows 11 与 Edge、WebView2，Blood 0.0.26。本轮对照 FreeHand 0.2.2 的[文件位置](https://github.com/microsoft/FreeHand/blob/3650ace04a9d71e786bea5e60e77171f7be65fb5/src/freehand/web/app.js#L7353)和[本机服务与帮助](https://github.com/microsoft/FreeHand/blob/3650ace04a9d71e786bea5e60e77171f7be65fb5/src/freehand/web/workbench.js#L2740)。

## 0.2.2 版本复核

[桌面窗口](version-0.2.2.png)显示 `BloodHand 0.2.2`。本轮给专项清单新增版本比对，两端各通过 75 步。命令行、ACP、服务和两个 Windows 程序的文件与产品版本均为 `0.2.2`。把隔离副本的桌面包版本改回旧值时，`upstream check` 报出具体文件。最初混合运行时一项桌面测试因编译器选择错误未链接，按项目配置分组重跑后 80 项专项和 73 项桌面测试通过。[构建校验记录](version-0.2.2.json)

## 此前的布局验收

| 画面 | 第一张 | 第二张 |
| --- | --- | --- |
| Windows 解压版 | [顶部与文件位置](desktop-top.png) | [本机服务与帮助](desktop-help.png) |
| Edge 1440 × 900 | [FreeHand](browser-upstream.png) | [BloodHand](browser.png) |
| Edge 320 × 720 | [FreeHand](narrow-upstream.png) | [BloodHand](narrow.png) |

### 复验范围

- [专项清单](../../bench/ui-about-3650ace.tsv)在两端各运行 74 步，检查 Alt+5、设置导航、配置参考链接、服务摘要、帮助操作、导出 JSON 回读和原草稿保留。沿用[双端环境](../paired-3650ace.md#边界与复现)，把清单参数换成 `bench/ui-about-3650ace.tsv` 并使用新的结果目录即可复跑。
- 1440、1024、390、320 CSS 像素下共[测量 25 组控件](geometry.tsv)。19 组位置和尺寸四项都相同，其余为卡片边框，最大差值 2 CSS 像素。[14 项文字与可访问名称](observed.tsv)一致。[原图差异](pixels.tsv)包含品牌、路径、启动时间和进程号。保留 BloodHand 版本、配置目录、命令名和自己的配置文档。
- 在独立数据目录从桌面入口操作。取消重启后 PID 保持 35092，确认重启后 PID 变为 39956，重新进入关于页显示新 PID 和启动时间。完全退出后窗口和服务均停止。最终解压包另外核对了最大化窗口、两组滚动位置和退出。托管版更新和配置修复使用[离线用例](../../web/src/settings_about_tests.blood)，没有操作日常配置或安装更新。
- 最终解压包另跑[原有双端主流程](../../bench/ui-3650ace.tsv)每端 193 步及 14 组 BloodHand 浏览器回归。较早的一批完成了页面操作，但 Edge 关闭超时。原时限下独立重跑和最终包整批执行都正常退出。
- 关闭测试结果缓存，核心与工具 1,067 项、Web 与共享界面 419 项、桌面 73 项均通过。`blood check`、`blood lint`、版本、上游清单及提示词校验通过。共用设置样式也影响其他标签页，原有主流程涵盖 11 页切换，逐项几何对照仅覆盖本次关于页。

本地未签名开发包 `BloodHand-Windows-x64-3650ace-about.zip` 的 40 份文件均通过 SHA-256 校验。包的 SHA-256 为 `361b04a2b794d9fe42e4b65b409b887b2fed12eb35ed0fd86bac04088a2a881f`。
