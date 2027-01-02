# 用量和工作空间

对照 [FreeHand 0.2.2](https://github.com/microsoft/FreeHand/tree/3650ace04a9d71e786bea5e60e77171f7be65fb5) 的 `workbench.js`、`app.js`、`app.css` 和简体中文翻译。Windows 11 上以同一 Edge 运行两个隔离的本地服务，BloodHand 使用 Blood 0.0.26。两端使用相同的离线样本和时区，没有请求模型或读取日常会话。图中金额来自测试数据。

## 结果

97 步[交互对照](passed.json)全部通过，25 项位置和尺寸吻合，21 张严格对照的控件截图共 2,955,661 个像素样本，逐通道差异为零。多次截图覆盖部分相同区域。用量卡在 1440 × 900 视口中宽 720、高 464 CSS 像素，工作空间首行高 71 CSS 像素。两端都在设置窗后打开了「整理会议记录」，保留工作空间列表，手动关闭后读取主界面会话标题。单端浏览器 14 组回归和 1,506 项工作区离线测试全部通过，`blood check` 和 `blood lint` 通过。

应用特有的「项目与文件搜索」移到「通用」页末尾，「活动」从侧栏进入。没有修改用量统计、会话归属、目录清理权限和模型执行逻辑。

## 复测

按[逐像素对照说明](../../docs/development.md#前端逐像素对照)设置环境，进入 `bench`，用新的短输出目录执行 `trials.exe ui-pair E:/tmp/T01 <ui-data-3650ace.tsv 的绝对路径>`。长路径会使目录换行，需保持两侧父目录的长度相近。测试计划第一行 `fixture` 选择[离线样本](../../bench/src/browser_fixtures.blood)，通过设置七个会话元数据文件的修改时间来构造当期和上期。测试覆盖无花费日、小额花费、两个模型、空目录、单文件目录及未使用的目录。

[对照步骤](../../bench/ui-data-3650ace.tsv) · [逐像素记录](pixels.tsv) · [位置尺寸](geometry.tsv) · [打开的会话](observed.tsv) · [测试计划指纹](complete.json) · [浏览器回归](browser.json) · [构建指纹](assets.sha256)

## 对照图

| 页面 | FreeHand | BloodHand |
| --- | --- | --- |
| 用量 | ![用量参照](FreeHand-light-usage.png) | ![用量实测](BloodHand-light-usage.png) |
| 工作空间 | ![目录参照](FreeHand-light-spaces.png) | ![目录实测](BloodHand-light-spaces.png) |
| 按模型悬停 | ![圆环参照](FreeHand-exact-light-ring-hover.png) | ![圆环实测](BloodHand-exact-light-ring-hover.png) |
| 深色用量 | ![深色卡片参照](FreeHand-exact-dark-hover.png) | ![深色卡片实测](BloodHand-exact-dark-hover.png) |
| 窄屏用量 | ![窄屏参照](FreeHand-narrow-usage.png) | ![窄屏实测](BloodHand-narrow-usage.png) |

`exact` 对照按通道比较实际截图，任一像素不同即失败。整页另行记录差异，包括品牌、设置窗后面的主界面、隔离目录和实时磁盘余量。此次仅对 Windows Edge 简体中文进行了逐像素验证。订阅额度、共享目录、废纸篓、取消清理及请求延迟另有 Blood 离线测试。
