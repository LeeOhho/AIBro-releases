# AI Bro Releases

**AI Bro** 是 macOS（Apple Silicon · macOS 14+）原生轻内核 AI 额度与本机用量仪表盘，通过按需下载的独立插件（[`AIBro-plugins`](https://github.com/ysq3058301557-a11y/AIBro-plugins)）提供官方 Codex 额度监控、自定义 API Key 额度监控与本机用量统计。

当前最新版本：**v1.0.1**

## 方式一：一键终端安装（推荐 · 零弹窗直接可用）

在任意一台 Apple Silicon Mac 终端运行以下一行命令（自动完成下载、SHA-256 校验、写入 `/Applications/AI Bro.app` 并清除系统隔离标记）：

```bash
curl -fsSL https://raw.githubusercontent.com/ysq3058301557-a11y/AIBro-releases/main/install.sh | sh
```

## 方式二：手动下载 DMG 安装

1. 前往 [Releases](https://github.com/ysq3058301557-a11y/AIBro-releases/releases/latest) 下载 `AI-Bro-1.0.1.dmg`；
2. 双击打开并将 `AI Bro.app` 拖入 `Applications`（应用程序）文件夹；
3. 本应用暂未购买 Apple 付费公证，首次从浏览器下载打开前可在终端执行一次：

```bash
xattr -cr "/Applications/AI Bro.app"
```

之后直接打开即可，**后续应用内自动更新与一键重启更新均不再触发系统拦阻**。

## 自动更新与安全校验

- AI Bro 内置原生更新器（在「设置 → 关于与更新」可随时点击「检查更新」，也会在后台静默检查）。
- 每次更新均经过 **HTTPS 传输 + Ed25519 公钥签名 + SHA-256 哈希** 双重校验，原子备份替换并在失败时自动回滚；所有加密 API Key、已安装插件与本机用量历史 100% 保留。
