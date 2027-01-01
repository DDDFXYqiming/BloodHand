# BloodHand 更新日志

## [0.2.2 Preview](https://github.com/DDDFXYqiming/BloodHand/releases/tag/v0.2.2)

首个 GitHub 预览版，以 [FreeHand v0.2.2](https://github.com/microsoft/FreeHand/releases/tag/v0.2.2) 为行为参照。此前开发构建保留原始记录。

- 使用 Blood 实现命令行、浏览器和桌面入口。模型通过 Bash 执行任务，使用可编辑的上下文记录，并保留用量计量。
- 会话支持历史分页、搜索、分支、附件、文件预览、Git、终端和检查点回退。可配置 MCP、技能和项目指令。
- 修复前台通知、未读角标、工作台布局、图片显示和草稿恢复，减少流式响应和长对话输入时的重复处理。
- 版本号与参照版本一致。应用标识、配置、凭据和会话目录独立，安装不会导入 FreeHand 数据。

安装要求与限制见[使用说明](docs/README.md)。请核对下载包校验值，在可信目录中运行。模型可使用当前用户的系统权限。

### 下载与兼容性

| 平台 | 文件 | 运行条件 |
| --- | --- | --- |
| Windows x64 | `BloodHand-Setup-0.2.2.exe` 或 `BloodHand-Windows-x64-0.2.2.zip` | Git for Windows、WebView2 |
| Linux x64 | `.AppImage`、`.deb`、`.rpm` 或 `.tar.gz` | 在 Ubuntu 24.04 构建，桌面模式需 Chromium 系浏览器 |
| macOS Apple Silicon | `.dmg` 或 `.zip` | macOS 15 及以上，桌面模式需 Chrome、Chromium、Edge 或 Brave |

x64 版本采用 Blood 默认的 x86-64-v3 指令集。请用 `SHA256SUMS-desktop.txt` 核对本次发行附件。Windows 程序未做发布者签名，macOS 使用本机临时签名，未经 Apple 公证。预览包不启用托管签名更新。请通过本项目的 Releases 下载更新。
