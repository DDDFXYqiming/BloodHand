# 安全说明

BloodHand 会让模型以当前用户权限执行 Bash 命令。项目的信任选项控制是否载入项目指令和技能，无法隔离文件、网络或子进程。请在虚拟机或容器中处理不可信仓库和附件。配置 MCP 服务、启动钩子和终端状态命令时，先确认它们的来源与权限。

## 私下报告漏洞

请通过仓库的 **Security → Report a vulnerability** 提交[私密报告](https://github.com/DDDFXYqiming/BloodHand/security/advisories/new)。请包含操作系统、版本或提交号、最小复现步骤、影响和必要的脱敏日志。请勿在公开 Issue 中披露可利用细节。

使用测试数据或占位符代替真实密钥。不要附上 `auth.json`、完整的 `BLOODHAND_HOME`、个人会话、未脱敏的草稿或带登录票据的 URL。若凭据已经泄露，请先到提供方撤销或轮换。
