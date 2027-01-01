# 侧栏会话菜单与前端像素对照

参照为 [FreeHand 0.2.2 Preview](https://github.com/microsoft/FreeHand/tree/3650ace04a9d71e786bea5e60e77171f7be65fb5)。BloodHand 使用 Blood 0.0.26。双端在 Windows 11 上用同一个 Edge、同一语言、独立的测试配置和相同的离线会话记录。两端配置为 DeepSeek V4.1 Flash、Low，此项验证没有请求模型。桌面实测另用 WebView2 和 150% 系统缩放。

## 三个点为什么偶尔点不中

旧版用 `translateY(-50%)` 把按钮放在会话行中间。按下时，通用的 `transform:scale(.97)` 覆盖了平移。实际测量中，指针保持在纵坐标 281.0625，按下 160 毫秒后按钮上沿从 274.5625 变成 287.9525。松开时指针已经在按钮外。这个触发条件与按下位置和持续时间有关。归档撤销会重建会话行，也需要验证恢复后的第一次点击。

修复后按钮采用参照版的 24 × 24 CSS 像素、距上边和右边各 3 像素的定位。菜单打开或焦点留在列表时暂停周期刷新，主动归档和撤销仍立即更新。菜单按触发位置展开，保留亚像素坐标。撤销按钮支持鼠标悬停和键盘焦点暂停计时。

在隔离桌面窗口打开一条会话，用鼠标点击另一条会话三个点的上半部，归档后立即撤销，首次点击恢复行进入菜单。主会话标题未改变。另有单端浏览器回归在启用动效时分别按住归档前和撤销后的按钮，两次都检查实际可见的菜单和展开状态。

| 控件 | FreeHand | BloodHand |
| --- | --- | --- |
| 浅色会话菜单 | ![浅色参照](FreeHand-light-menu.png) | ![浅色实测](BloodHand-light-menu.png) |
| 深色会话菜单 | ![深色参照](FreeHand-dark-menu.png) | ![深色实测](BloodHand-dark-menu.png) |
| 归档提示 | ![归档提示参照](FreeHand-archive.png) | ![归档提示实测](BloodHand-archive.png) |
| 撤销后重新打开 | ![恢复行参照](FreeHand-restored-menu.png) | ![恢复行实测](BloodHand-restored-menu.png) |

## 结果与适用范围

在 1440 × 900 的视口下，40 个控件截图及其位置和尺寸完全一致，共比较 531,505 个像素样本。部分区域存在重叠。每个通道都参与判断，任意差异会使 `exact` 步骤所在组失败。静态截图使用减少动态效果模式。另用独立的浏览器流程验证正常动效。

| 验收计划 | 结果 | 原始记录 |
| --- | --- | --- |
| [侧栏、菜单、归档和撤销](../../bench/ui-sidebar-3650ace.tsv) | 20 张控件截图零差异 | [位置与尺寸](sidebar-geometry.tsv) · [像素](sidebar-pixels.tsv) · [计划指纹](sidebar-complete.json) |
| [标题、工具栏、项目选择和输入区](../../bench/ui-controls-3650ace.tsv) | 20 张控件截图零差异 | [位置与尺寸](controls-geometry.tsv) · [像素](controls-pixels.tsv) · [计划指纹](controls-complete.json) |
| [主流程](../../bench/ui-3650ace.tsv) | 194 步完成，21 项控件位置及尺寸一致，覆盖草稿恢复、菜单、设置、预览和终端 | [位置与尺寸](primary-geometry.tsv) · [像素](primary-pixels.tsv) · [计划指纹](primary-complete.json) |
| [浅色和深色布局](../../bench/ui-layout-3650ace.tsv) | 56 项测量中 50 项一致。1440、1024、390 像素宽的已测控件全部一致 | [位置与尺寸](layout-geometry.tsv) · [像素](layout-pixels.tsv) · [计划指纹](layout-complete.json) |

整页仍有差异。`different_pixels` 统计任一通道不同的像素，包含各自的品牌图标和文字。主流程的 1440 × 900 整页截图中，首页有 18,020 个像素不同，消息页有 53,894 个，设置页有 245,313 个。设置、模型选择、消息排版等区域尚未完成全页逐像素对齐。`delta_above_24` 沿用历史报告指标，单独列出。其他系统、浏览器、语言和缩放比例需要分别验证。

在 320 像素宽的参照页，发送按钮右边缘达到 335.95 像素。BloodHand 保留完整显示按钮的布局。两个主题下的输入框纵坐标、模型按钮和发送按钮仍有差异，详见布局表。

[构建资源校验值](assets.sha256) · [复测命令与环境变量](../../docs/development.md#前端逐像素对照) · [鼠标按压回归](../../bench/src/browser_driver.blood) · [双端比较程序](../../bench/src/browser_pair.blood)
