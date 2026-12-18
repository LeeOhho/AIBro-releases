# AI Bro

AI Bro 是一款 macOS 菜单栏应用，适用于运行 macOS 14 或更高版本的 Apple 芯片 Mac。

[下载 AI Bro 3.4.0（DMG）](https://github.com/LeeOhho/AIBro-releases/releases/download/v3.4.0/AI-Bro-3.4.0.dmg) · [更新说明](https://github.com/LeeOhho/AIBro-releases/releases/tag/v3.4.0) · [官方插件](https://github.com/LeeOhho/AIBro-plugins#ai-bro-340-配套版本)

## 安装与更新

首次安装时，打开 DMG，将 AI Bro 拖入「应用程序」并启动。点击屏幕顶部的菜单栏图标即可使用。关闭主窗口后，菜单栏仍可用。

从 3.3.1 升级时，打开「设置」并点击「检查更新」。升级到 3.4.0 后，打开「插件管理」更新已安装的插件。新版工作助手、投资趋势、谷歌翻译和自定义触发需要 AI Bro 3.4.0 或更高版本。

## 3.4.0 有哪些变化

- 菜单栏弹层用一行图标切换插件。点选后，当前插件才展开名称。
- 「插件管理」只提供安装、更新和卸载。卸载会保留数据，支持撤销。有运行中的计划时会先提示暂停。
- AI 用量自动统计本机用量。工作助手仅在有可补记录时显示补卡按钮。例如，点击「补卡 (3)」可一次补齐三天，补完可以撤销。

## 下载校验

应用采用本地代码签名，尚未通过 Apple 公证。首次打开时，macOS 可能提示无法验证开发者。可用 [SHA256SUMS.txt](https://github.com/LeeOhho/AIBro-releases/releases/download/v3.4.0/SHA256SUMS.txt) 核对下载文件。应用内更新还会验证 Ed25519 签名和代码签名。

也可以查看[安装脚本](install.sh)后在终端安装。该脚本会更新 `/Applications/AI Bro.app` 并重新启动应用。

```sh
curl -fsSL https://raw.githubusercontent.com/LeeOhho/AIBro-releases/main/install.sh | sh
```

[插件兼容性与协议变更](https://github.com/LeeOhho/AIBro-plugins/blob/main/contracts/host-changelog.md)
