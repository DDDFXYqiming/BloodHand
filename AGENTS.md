# BloodHand 开发约定

BloodHand 是独立的 Blood 智能体运行环境。以 `upstream.lock.json` 锁定的 FreeHand 版本为行为参照。只在独立目录获取上游源码。不得访问原版私有资料、复用令牌、运行原版来实现产品功能或混用安装标识。

- 应用、工具、测试、性能基准和更新逻辑用 Blood。仅保留声明式资源、官方桥接、系统接口、必要的启动与构建脚本。代码不加注释。
- 使用清单固定的编译器和同版标准库。开发时执行 `blood check`、`blood test`、`blood lint` 和 `blood run bloodhand.main -- --version`。单元测试离线。端到端验收用独立的 `BLOODHAND_HOME` 和临时项目，按授权使用真实模型。真实模型单端验收与双端对照统一使用 Magpie 的 `group/deepseek-v4.1-flash`，思考等级 `low`。对照双方保持同一路由、思考等级、工作流和初始文件。不要记录密钥。
- 默认让模型决定步骤和上下文。保留 Bash、用量计量、可编辑的原生协议记录和无工具调用时结束的语义。遵循参考版本对交互提问、可选压缩、项目指令和 MCP 的限制。
- 验收对齐的是相同输入状态下框架的处理规则及任务交付物。模型自选命令、请求次数和措辞允许变化，仅用于解释资源消耗或诊断，不用来判定工作流一致性。
- 用户指令和项目规范与 `assets/prompt.md` 分离。避免把开发约定或开发技能写入运行时提示词。
- 系统提示、交互提示、工具说明、计量和提醒文案沿用对应版本原文，仅替换产品名和运行所需的路径及变量。公开任务保持原题，不加引导。
- 更新上游时逐项核对行为、修复、端口与存储隔离、交互流程和测试。在 Windows、Linux、macOS 分别记录可执行的验证证据。未完成移植或验证时不得推进对应的提交标记。只有用户明确要求时才能发布指定版本或创建定时任务。

## 常用命令

在仓库根目录准备 `upstream.lock.json` 指定的 Blood 工具链。首次运行 `blood pkg fetch`，核对 `package.lock`，再执行离线检查。

```bash
blood check --frozen --all-errors
blood lint --frozen
blood run bloodhand.main -- --version
blood test --engine native -k 'bloodhand.product version' --timeout 120
./bloodhand build-web
```

本地迭代时用 `-k` 选择受影响的测试。桌面改动在 `desktop/` 下运行 `blood test --engine native -k bloodhand_desktop. --timeout 120`。同一工作区的测试串行启动。完整的跨系统和真实浏览器检查由 CI 执行，详见[开发与验证](docs/development.md)。

## 代码布局

- `src/agent.blood` 负责循环，`src/` 还包含命令行、模型协议、服务和工具。MCP 由 Bash 调用 CLI，不能直接向模型注册额外工具。
- `client/` 是共享状态，`web/` 输出 WebAssembly，`desktop/` 管理原生宿主。`assets/` 保存提示词、翻译和界面资源。
- `*_tests.blood` 与对应代码放在一起。`bench/` 存放验收工具，`tools/` 存放必要的启动和构建脚本。根目录的 `install.ps1` 和 `install.sh` 安装便携版。

## 修改与协作

- 行为改动附回归依据。涉及模型可见内容时须单独核对，未经明确要求不增加计划、审批、子智能体或自动压缩流程。
- 版本锁中的项目与参照版本、`src/main.blood` 和五份 `package.blood` 的版本须一致。维护者在准备发行时更新 `CHANGELOG.md`。
- 不提交私人配置、真实会话或临时调试产物。只提交本次验证过的相关改动，保留无关修改。未经用户明确要求不推送或打标签。
