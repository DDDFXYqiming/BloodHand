# 持续集成

[CI](https://github.com/DDDFXYqiming/BloodHand/actions/workflows/ci.yml) · [CodeQL](https://github.com/DDDFXYqiming/BloodHand/actions/workflows/codeql.yml) · [本地复现](development.md) · [发行与安装](releasing.md)

提交 `main`、创建或更新 PR 时运行 CI。也可以手动运行。纯文档 PR 执行范围判断、工作流语法、编译静态检查和上游核对。主分支始终执行完整矩阵。`CI result` 汇总结果，任一必需任务失败即失败。重复推送会取消同一分支上过时的 CI。

## 实际检查

- 从 `upstream.lock.json` 选取与系统及架构匹配的 Blood 归档，下载后比对 SHA-256，检查同版标准库。首次用 `blood pkg fetch` 获取依赖与来源记录，再执行离线冻结检查。锁文件变化会使 CI 失败。
- 在独立目录检出锁定的 FreeHand 发行标签，检查提交、版本、源码清单、系统提示和桥接文件。上游 `main` 的变化不会自行切换参照。
- 在 Ubuntu、Windows、macOS 上编译 CLI、WASM 和桌面宿主。原生离线测试分为核心、工具与共享界面，以及桌面两批。关闭测试结果缓存。真实账号、模型调用和需要外部资料的可选路径不在此范围。
- 用 `bench` 中的 Blood 驱动在本机回环地址启动隔离浏览器，重放两轮合成会话和临时 Git 项目，检查 14 组操作。截图和通过列表保留 7 天，只上传指定的合成页面，不上传浏览器资料、令牌或会话目录。
- CodeQL 分析 Actions 和 C/C++ 桥接。Blood 源码用编译器和 Lint 检查，官方压缩版 DOM 桥接用语法检查和哈希校验。Dependabot 每周检查 Actions。Blood 依赖由维护者按版本锁审核。
- PR 提醒只读变更文件列表与说明，提示界面证据、核心行为和更新日志维护。结果显示在检查摘要中，不向贡献者代码提供写令牌。CI 不使用个人密钥，不运行定时真实模型任务。

安装脚本校验、Windows 安装卸载和各平台归档检查由[桌面打包](https://github.com/DDDFXYqiming/BloodHand/actions/workflows/desktop-release.yml)单独执行。托管运行器上的无头检查无法代替多显示器、系统权限、签名、公证和真实账号的实机验收。
