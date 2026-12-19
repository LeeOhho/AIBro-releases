# AI Bro

AI Bro 是一款 macOS 菜单栏应用，适用于运行 macOS 14 或更高版本的 Apple 芯片 Mac。

[下载 AI Bro 3.5.0（DMG）](https://github.com/LeeOhho/AIBro-releases/releases/download/v3.5.0/AI-Bro-3.5.0.dmg) · [更新说明](https://github.com/LeeOhho/AIBro-releases/releases/tag/v3.5.0) · [官方插件](https://github.com/LeeOhho/AIBro-plugins#ai-bro-350-配套版本)

## 安装与更新

首次安装时，打开 DMG，将 AI Bro 拖入「应用程序」并启动。点击屏幕顶部的菜单栏图标即可使用。关闭主窗口后，菜单栏仍可用。

AI Bro 会在后台检查更新。需要立即升级时，请下载上方的 DMG。插件有新版时，打开「插件管理」，点对应插件旁的「更新」。

## 3.5.0 有哪些变化

- **外观**重新设计暖白和暖炭的背景、按钮、图表与状态色。纯白保持原样，升级后沿用已选主题。
- **AI 用量**在菜单栏和主窗口直接按工具展开模型。**AI 订阅**把同一周期的剩余额度对齐，方便比较不同服务。
- **工作助手**在菜单栏显示今日工时、敲击和亮屏时间。主窗口的 16 周出勤图逐日标注工时。
- **AI 环境**按列显示高占用应用的内存与 CPU。**AI 任务**在需要确认或出现错误时标明处理位置。
- **投资趋势**区分报价时间和休市状态。**自定义触发**显示最近一次执行的结果。**谷歌翻译**为原文和译文留出更多空间，点击「发送至 Google」才翻译。

## 下载校验

应用采用本地代码签名，尚未通过 Apple 公证。首次打开时，macOS 可能提示无法验证开发者。可用 [SHA256SUMS.txt](https://github.com/LeeOhho/AIBro-releases/releases/download/v3.5.0/SHA256SUMS.txt) 核对下载文件。应用内更新还会验证 Ed25519 签名和代码签名。

也可以查看[安装脚本](install.sh)后在终端安装。该脚本会更新 `/Applications/AI Bro.app` 并重新启动应用。

```sh
curl -fsSL https://raw.githubusercontent.com/LeeOhho/AIBro-releases/main/install.sh | sh
```

[插件兼容性与协议变更](https://github.com/LeeOhho/AIBro-plugins/blob/main/contracts/host-changelog.md)
