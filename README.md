# AI Bro

AI Bro 是一款 macOS 菜单栏应用，适用于运行 macOS 14 或更高版本的 Apple 芯片 Mac。

[下载 AI Bro 3.6.0（DMG）](https://github.com/LeeOhho/AIBro-releases/releases/download/v3.6.0/AI-Bro-3.6.0.dmg) · [更新说明](https://github.com/LeeOhho/AIBro-releases/releases/tag/v3.6.0) · [官方插件](https://github.com/LeeOhho/AIBro-plugins#ai-bro-360-配套版本)

## 安装与更新

首次安装时，打开 DMG，将 AI Bro 拖入「应用程序」并启动。点击屏幕顶部的菜单栏图标即可使用。关闭主窗口后，菜单栏仍可用。

AI Bro 会在后台检查更新。需要立即升级时，请下载上方的 DMG。插件有新版时，打开「插件管理」，点对应插件旁的「更新」。

## 3.6.0 有哪些变化

- **插件管理**改为四列卡片。每张卡片写明用途，开关、更新和卸载都在卡片上。停用后保留数据和顺序。
- **工作助手**把考勤和月报放在同一页。月历逐日显示工时和敲击次数，月报给出日均敲击次数，补卡后可以撤销。
- **AI 环境**把磁盘空间放回本机状态，可按 CPU 或内存查看占用最高的应用。**AI 任务**单列待确认与失败，短暂漏读不会误报完成。
- **AI 订阅**在额度重置后自动补查。**AI 用量**按工具展开模型，区分今天与最近 24 小时。
- **投资趋势**让报价和涨幅对应同一时刻。**自定义触发**记住哪些任务显示在菜单栏。**谷歌翻译**支持撤销原文替换，交换语言时可将当前译文放入草稿。

## 下载校验

应用采用本地代码签名，尚未通过 Apple 公证。首次打开时，macOS 可能提示无法验证开发者。可用 [SHA256SUMS.txt](https://github.com/LeeOhho/AIBro-releases/releases/download/v3.6.0/SHA256SUMS.txt) 核对下载文件。应用内更新还会验证 Ed25519 签名和代码签名。

也可以查看[安装脚本](install.sh)后在终端安装。该脚本会更新 `/Applications/AI Bro.app` 并重新启动应用。

```sh
curl -fsSL https://raw.githubusercontent.com/LeeOhho/AIBro-releases/main/install.sh | sh
```

[插件兼容性与协议变更](https://github.com/LeeOhho/AIBro-plugins/blob/main/contracts/host-changelog.md)
