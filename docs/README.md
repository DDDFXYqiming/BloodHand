# BloodHand 使用与开发

[中文](../README.md) · [English](i18n/README.en.md) · [Español](i18n/README.es.md) · [Français](i18n/README.fr.md) · [日本語](i18n/README.ja.md) · [한국어](i18n/README.ko.md)

BloodHand 是独立的智能体运行环境，支持命令行、浏览器和 Windows 桌面。三种入口共用本机的会话记录。BloodHand 的版本号与所对齐的 FreeHand 版本一致。当前版本为 `0.2.2`，对应 [Microsoft FreeHand 0.2.2 Preview](https://github.com/microsoft/FreeHand/tree/3650ace04a9d71e786bea5e60e77171f7be65fb5)，由社区独立维护。

## 安装

[下载 0.2.2 Preview](https://github.com/DDDFXYqiming/BloodHand/releases/tag/v0.2.2) · [Windows、Linux 和 macOS 安装说明](releasing.md) · [更新日志](../CHANGELOG.md)

### 在 Windows 上开始

1. 安装 [Git for Windows](https://gitforwindows.org/)，确认已安装 [Microsoft Edge WebView2 Runtime](https://developer.microsoft.com/microsoft-edge/webview2/)。
2. 下载 [Windows x64 安装程序](https://github.com/DDDFXYqiming/BloodHand/releases/download/v0.2.2/BloodHand-Setup-0.2.2.exe)，或完整解压[便携包](https://github.com/DDDFXYqiming/BloodHand/releases/download/v0.2.2/BloodHand-Windows-x64-0.2.2.zip)后双击 `Start BloodHand.cmd`。无需安装 Blood 编译器或 FreeHand。也可以[从当前源码启动](development.md#从源码运行)。
3. 在「设置 → 模型」里添加自己的模型连接。选择一个测试目录，发送第一条消息。也可以从解压目录运行 `bloodhand.exe` 进入终端。

> [!WARNING]
> BloodHand 没有内置沙箱。模型可以直接执行 Bash 命令，拥有当前用户的文件和网络权限。只在可信项目中使用，处理不可信内容时请使用隔离的虚拟机或容器。

本次预览版的 Windows 包未签名，macOS 包使用临时签名，未经公证。请使用[本次发行的 SHA-256 清单](https://github.com/DDDFXYqiming/BloodHand/releases/download/v0.2.2/SHA256SUMS-desktop.txt)核对文件。旧的 Windows [开发构建](../dist/BloodHand-Windows-x64-0.2.2.zip)与[旧校验值](../dist/BloodHand-0.2.2.sha256)仅供历史复查。

GitHub 中的[早期双端验收包](https://github.com/DDDFXYqiming/BloodHand/raw/main/dist/BloodHand-Windows-x64-3650ace-paired.zip)和[校验清单](../dist/BloodHand-3650ace-paired.sha256)保留原始版本，供复查当时的结果。

## 按需查阅

| 想做什么 | 文档 |
| --- | --- |
| 使用桌面、Web、终端，管理草稿和检查点 | [使用手册](usage.md) |
| 配置模型、凭据、上下文和终端 | [配置说明](config.md) · [JSON Schema](config.schema.json) |
| 从源码构建，运行测试及对照流程 | [开发与验证](development.md) |
| 查看对照结果与已知差异 | [验收索引](../verification/README.md) · [双端报告](../verification/paired-3650ace.md) · [离线图册](https://github.com/DDDFXYqiming/BloodHand/raw/main/dist/BloodHand-FreeHand-3650ace-ui-comparison.zip) |
| 参与开发和发行 | [持续集成](ci.md) · [安装与发行](releasing.md) · [支持](../.github/SUPPORT.md) |
| 提交问题或改进 | [贡献指南](../.github/CONTRIBUTING.md) · [安全说明](../.github/SECURITY.md) |
| 核实来源与许可 | [MIT](../LICENSE) · [第三方声明](../THIRD_PARTY_NOTICES.md) · [版本锁](../upstream.lock.json) |

默认数据目录为 `~/.bloodhand`。更换机器时，用户配置和会话需另外备份。该目录可能包含密钥、会话正文、附件和命令输出，请勿上传到公开仓库。
