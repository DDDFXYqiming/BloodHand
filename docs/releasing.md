# 安装与发行

[预览版下载](https://github.com/DDDFXYqiming/BloodHand/releases) · [更新日志](../CHANGELOG.md) · [持续集成](ci.md)

## 安装

从同一条 Release 下载一个安装包和 `SHA256SUMS-desktop.txt`。Windows 用 `Get-FileHash -Algorithm SHA256 文件名`，Linux 用 `sha256sum 文件名`，macOS 用 `shasum -a 256 文件名`。只核对自己下载的文件。已签入 `dist/` 的历史开发包与云端附件分开构建，校验值不能混用。

- **Windows x64** 安装 Git for Windows 和 Edge WebView2，运行 `BloodHand-Setup-0.2.2.exe`。安装到当前用户，开始菜单可启动应用，可选桌面快捷方式。在系统的“已安装的应用”中卸载。便携版解压后双击 `Start BloodHand.cmd`。
- **Linux x64** 可直接解开 `.tar.gz` 运行 `./bloodhand`，或使用系统软件包管理器安装 DEB 或 RPM。AppImage 需赋予执行权限，常规启动需要 FUSE。Linux 构建基于 Ubuntu 24.04，其他发行版需满足运行库要求，DEB、RPM 在构建机上验证了解包和程序启动。
- **macOS Apple Silicon** 打开 DMG 并将 `BloodHand.app` 拖至应用程序目录，或解开 ZIP。命令行程序在 `BloodHand.app/Contents/Resources/runtime/bloodhand`。本项目没有 Apple 开发者签名和公证，系统可能阻止打开。请按所在组织的安全要求使用或[从源码构建](development.md)。

Linux 和 macOS 上需 Bash、Git。`bloodhand web` 使用浏览器，`bloodhand desktop` 需要 Chrome、Chromium、Edge 或 Brave。x64 使用 x86-64-v3。卸载程序不会删除 `~/.bloodhand` 的配置、会话和密钥。请关闭旧版后再切换。预览版手动更新，GitHub 校验清单不替代程序内的签名验证。

## 使用脚本

可选用源码根目录中的脚本安装便携版（早期 `v0.2.2` 标签的脚本位于 `tools/`）。先检查脚本，在仓库根目录执行以下适合本机的一条命令。默认目录是 Windows 的 `%LOCALAPPDATA%\Programs\BloodHand-Portable\0.2.2` 或 Unix 的 `~/.local/opt/bloodhand/0.2.2`。安装器不会修改 PATH，不覆盖已有目录。

```powershell
.\install.ps1
```

```bash
bash install.sh
```

离线时，把便携包和校验清单放入同一目录，Windows 使用 `-Archives`，Unix 使用 `BLOODHAND_ARCHIVES` 指向该目录。脚本拒绝缺失、重复或不匹配的摘要。在可信来源下载清单，防止文件与清单被一起替换。

## 维护者流程

1. 完成上游移植后同步 `upstream.lock.json`、运行时、五份包清单、安装脚本默认版本和文档。不要提前推进 `ported` 或 `verified`。维护者在准备版本时添加 `CHANGELOG.md` 的首个版本段落。
2. 确认 `main` 上同一提交的 CI 和 CodeQL 通过。在 Actions 的 **Desktop packages** 中选 `main` 手动运行。打包任务使用只读权限，三平台分别编译程序、检查归档和安装脚本、运行浏览器回归，最后汇总 8 个附件的 SHA-256。暂存产物保留 14 天。
3. 获得发行授权后，在通过检查的提交上创建对应的 `vX.Y.Z` 标签并推送。**Release** 会要求标签、锁文件与主分支上成功的三份工作流具有相同版本和提交。它只合并通过检查的文件，复核 SHA-256，建立预览草稿。若需重试，选择同一标签手动运行。已有 Release 不会被覆盖。
4. 复核草稿、下载文件、平台范围及未签名说明后再发布。不要移动已发布的标签或用其他程序替换同版本附件。若上游版本没变，日常维护继续用提交号区分。需要撤回时在发布说明和安全公告中标明原因。
