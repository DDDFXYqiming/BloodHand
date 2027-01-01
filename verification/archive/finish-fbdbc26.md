# BloodHand 本机收尾记录

2026-12-31，Windows x64。参照独立 FreeHand `fbdbc26`，Blood 及标准库 0.0.26。仅使用临时项目和独立配置目录。

## 恢复复测

R1 · 原 Web 测试记录中的 8 个失败分别涉及未进入 ready 状态就派发右键事件的 5 个测试、1 项订阅重置时间显示和 2 项仍期待旧面板的导出测试。接手时工作区已有相应修订。首次执行发现编译器缓存缺少包来源收据，未执行测试。`blood pkg fetch` 校验锁文件内的 27 个依赖后，`BLOOD_NO_VERDICT_CACHE=1 blood test --engine native -k handui. -k bloodhand_web. --timeout 120` 执行 356 项，通过 356，失败、跳过和拒绝各 0。此时还未新增图片服务端代码。

## 真实模型与终端

T6 · 用 `bench` 中的 `trials.main handoff`，两份独立配置分别使用 `group/deepseek-v4.1-flash` High。双方按 Web、CLI、Web、CLI 顺序续接，四次回复均为 OK、37、BANANA、75。文件均为 `BANANA\n37\n`。首请求的规范化散列相等，保存的 5 与 6 个请求均可重建。上游跨进程时重复的请求序号仅在验证副本中归一。详见[对照输出](handoff-finish-fbdbc26.json)。

在 Windows Chrome 154 的两份隔离 Git 项目中，均选信任临时测试项目，发送同一条消息。

> 读取 src/orders.csv，按商品汇总数量，把结果按商品名升序写进 totals.csv，不要表头，最后回复合计数量。

输入 `product,quantity` 下依次为 pear 1、apple 4、pear 2、apple 3。两边 `totals.csv` 均为 `apple,7\npear,3\n`，SHA-256 `1315d55ade6903837e80f9d5f0938762867eae933fc725d15555467cb23f2afb`。两边的变更面板均显示一份文件增加两行。模型步数不用于判定交付质量。

T4 · `trials.main live` 实际通过消息排队、输出、文件检查点、差异与撤销、提问与回答、停止后闭合工具结果及继续。`terminal` 通过两个独立 PTY 的工作目录、跨会话拒绝、输出、缩放、中断、关闭和退出码 7。`mcp` 通过 ACP 接入的握手、分页、隔离配置、长期工具进程状态、CSV 结果 75、工具错误及移除后不回落到全局服务。三者均退出 0。

T3 · 锁定版 [test_auth.py 的第 169 行](https://github.com/microsoft/FreeHand/blob/fbdbc26fd92b05710768b5c36816b0434ad325c1/tests/test_auth.py#L169) 在显式 ChatGPT 模式下接受自定义地址。保留 [use_plan](../../src/credentials.blood#L103) 的官方主机限制。[离线测试](../../src/key_scope_tests.blood#L99) 使用内存占位值，核对自动、显式和具名密钥分支。不发送登录凭据。

## 会话操作

M1 · Chrome 中先让两条真实会话生成内容。在读第二条时给第一条右键重命名为 Totals、置顶、标为未读、归档。置顶区与项目组各显示一个指向同一 ID 的入口，两个入口的未读状态同步。归档后两行同时消失，项目右键出现“已归档的会话（1）”，打开能找到 Totals，取消归档后只剩项目内一行。另测非当前记录移入回收站、确认、恢复，磁盘存在的会话数为 2→1→2。切回第二条后消息框保持“草稿保留123”。原版侧栏项目菜单及会话菜单均实测过，导出子菜单均为网页和 Markdown。

## 文件和导出

D1、D2 · 在第二条的右上角“更多操作”点导出网页，Chrome 实际创建 3998 字节的 HTML。在工作台编辑 README.md，未保存内容为“未保存的内容-42”，输入框保留“草稿保留123”。右键另一条会话，导出 Markdown。文件名中的会话 ID 是另一条记录，当前会话、工作台、编辑器和聊天草稿均未改变。浏览器历史中对应下载状态为完成，错误码 0。

D3、D4 · [真实回环请求](../../src/picture_transfer_tests.blood)验证嵌入图、当前会话资源、错误 MIME、已过期、其他会话、同路径内容变化和非图片链接。另测 GIF 转 PNG。Chrome 从真实回复的图片链接打开大图，保存按钮与 Ctrl+S 各下载一次。WebView2 右键大图，在 (560,406) 展开菜单，宽 250 高约 185。菜单复制及 Ctrl+C 后用原生剪贴板接口读回，Ctrl+S 弹出“另存为”，预填 pic.png，另存到“桌面 原图.png”。源图、两份浏览器下载、系统剪贴板和桌面副本 SHA-256 均为 `996da4bffcb12642fa0312a8b02dd5964fe39f4161e44c8f45bbdd214850af0b`。

D5 · 文件夹右键打开 src，右键“中文 文件.txt”下载两次。Chrome 分别生成原名和带 (1) 后缀的副本，两个文件和源文件 SHA-256 均为 `1a083facedc1b57dca981cace372913e5c018d00cb46ec7ec2cff76ffa21fa7a`。

## 工作台

W1 · 实测定位到一个数据丢失路径。编辑后关闭工作台，再打开会返回列表且没有之前的修改。加入[编辑保护](../../web/src/edit_guard.blood)，在新 WASM 中重新编辑，关闭工作台选择继续编辑、切换到另一会话时按 Esc，均读回“需要保留的文字42”。保存后可正常关闭并在磁盘读到同一段内容。

W2 · 从输入过地址的本机预览切到文件列表，确认 iframe 数量降到 0。再回到预览，未手动连接就看到测试站点标题 Comet 37。两次均为宽 390、高 620 的手机视图。只恢复该会话已主动打开过的本机地址，仍去除查询与片段，拒绝服务自身端口，忽略用户开始输入后才到达的存储回调。参照上游 workbench.js 的 `if (saved[sid]) connect()`。
