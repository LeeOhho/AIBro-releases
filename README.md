# AI Bro

AI Bro 是一款 macOS 菜单栏应用，适用于运行 macOS 14 或更高版本的 Apple 芯片 Mac。

[下载 AI Bro 3.4.3（DMG）](https://github.com/LeeOhho/AIBro-releases/releases/download/v3.4.3/AI-Bro-3.4.3.dmg) · [更新说明](https://github.com/LeeOhho/AIBro-releases/releases/tag/v3.4.3) · [官方插件](https://github.com/LeeOhho/AIBro-plugins#ai-bro-343-配套版本)

## 安装与更新

首次安装时，打开 DMG，将 AI Bro 拖入「应用程序」并启动。点击屏幕顶部的菜单栏图标即可使用。关闭主窗口后，菜单栏仍可用。

已安装 AI Bro 的用户可在「设置」中点击「检查更新」，再到「插件管理」更新已安装的插件。

## 3.4.3 有哪些变化

- **AI 用量**在菜单栏按工具列出模型。点击或拖动全宽柱图查看对应时段的明细，点「合计」返回。
- **AI 订阅**把 Factory 的 Standard 和 Core 放在同一张卡内切换，自动续期可用授权。订阅额度与 API 余额分开展示。
- **工作助手**在菜单栏显示今日考勤、亮屏、敲击分时图、Wi-Fi 状态与近期记录。需要补卡时点击即可，操作可撤销。
- **AI 环境**显示高占用应用的 CPU 和内存用量。**自定义触发**显示今天最近一次执行的时间和结果。

## 下载校验

应用采用本地代码签名，尚未通过 Apple 公证。首次打开时，macOS 可能提示无法验证开发者。可用 [SHA256SUMS.txt](https://github.com/LeeOhho/AIBro-releases/releases/download/v3.4.3/SHA256SUMS.txt) 核对下载文件。应用内更新还会验证 Ed25519 签名和代码签名。

也可以查看[安装脚本](install.sh)后在终端安装。该脚本会更新 `/Applications/AI Bro.app` 并重新启动应用。

```sh
curl -fsSL https://raw.githubusercontent.com/LeeOhho/AIBro-releases/main/install.sh | sh
```

[插件兼容性与协议变更](https://github.com/LeeOhho/AIBro-plugins/blob/main/contracts/host-changelog.md)
