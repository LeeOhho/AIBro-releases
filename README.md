# AI Bro Releases

**AI Bro** 是 macOS（Apple Silicon · macOS 14+）原生轻内核菜单栏陪伴基座，采用 Direction A（精密工业仪器）视觉设计语言，通过按需下载的独立官方插件（[`AIBro-plugins`](https://github.com/LeeOhho/AIBro-plugins)）提供 AI 订阅与额度监控、30 来源本机 AI 用量统计、Mac 状态监控、AI 任务、考勤助手、定时断网、投资趋势与自定义触发等能力。

- 当前最新版本：**v1.4.0**
- 官方插件与商店索引：[`LeeOhho/AIBro-plugins`](https://github.com/LeeOhho/AIBro-plugins)
- 基座面向插件能力变更日志：[`contracts/host-changelog.md`](https://github.com/LeeOhho/AIBro-plugins/blob/main/contracts/host-changelog.md)

## 方式一：一键终端安装（推荐 · 零弹窗直接可用）

在任意一台 Apple Silicon Mac 终端运行以下一行命令（自动完成下载、SHA-256 校验、写入 `/Applications/AI Bro.app` 并清除系统隔离标记）：

```bash
curl -fsSL https://raw.githubusercontent.com/LeeOhho/AIBro-releases/main/install.sh | sh
```

## 方式二：手动下载 DMG 安装

1. 前往 [Releases](https://github.com/LeeOhho/AIBro-releases/releases/latest) 下载 `AI-Bro-1.4.0.dmg`；
2. 双击打开并将 `AI Bro.app` 拖入 `Applications`（应用程序）文件夹；
3. 本应用暂未购买 Apple 付费公证，首次从浏览器下载打开前可在终端执行一次：

```bash
xattr -cr "/Applications/AI Bro.app"
```

之后直接打开即可，**后续应用内自动更新与一键重启更新均不再触发系统拦阻**。

## 自动更新与安全校验

- AI Bro 内置极速原生更新器（支持后台静默预下载、断点续传、实时网速显示以及安静空闲自动重启，也可在「设置 → 关于」随时手动检查）。
- 每次更新均经过 **HTTPS 传输 + Ed25519 公钥签名 + SHA-256 哈希 + 代码签名** 校验，通过 APFS 内核级原子互换安全替换 `/Applications/AI Bro.app`；所有加密 API Key、已安装插件与本机用量历史 100% 保留。
