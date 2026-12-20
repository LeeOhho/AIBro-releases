# AI Bro

AI Bro 是一款 macOS 菜单栏应用，适用于运行 macOS 14 或更高版本的 Apple 芯片 Mac。

[下载 AI Bro 3.6.1（DMG）](https://github.com/LeeOhho/AIBro-releases/releases/download/v3.6.1/AI-Bro-3.6.1.dmg) · [更新说明](https://github.com/LeeOhho/AIBro-releases/releases/tag/v3.6.1) · [官方插件](https://github.com/LeeOhho/AIBro-plugins#官方插件列表)

## 安装与更新

首次安装时，打开 DMG，将 AI Bro 拖入「应用程序」并启动。点击屏幕顶部的菜单栏图标即可使用。关闭主窗口后，菜单栏仍可用。

AI Bro 会在后台检查更新。需要立即升级时，请下载上方的 DMG。插件有新版时，打开「插件管理」，点对应插件旁的「更新」。

## 3.6.1 有哪些变化

- 在插件与「插件管理」之间切换时，文字和卡片平滑移入，不再叠在一起。
- 连续点击菜单栏图标或用方向键切换时，内容跟随最后的选择。点「打开 AI Bro」直接进入当前插件。
- 主题与设置可直接互切。日期、筛选和开关的反馈更清晰。开启系统「减少动态效果」后，切换时不再滑动。

本次只需更新 AI Bro，已安装的八款配套插件可继续使用。

## 下载校验

应用采用本地代码签名，尚未通过 Apple 公证。首次打开时，macOS 可能提示无法验证开发者。可用 [SHA256SUMS.txt](https://github.com/LeeOhho/AIBro-releases/releases/download/v3.6.1/SHA256SUMS.txt) 核对下载文件。应用内更新还会验证 Ed25519 签名和代码签名。

也可以查看[安装脚本](install.sh)后在终端安装。该脚本会更新 `/Applications/AI Bro.app` 并重新启动应用。

```sh
curl -fsSL https://raw.githubusercontent.com/LeeOhho/AIBro-releases/main/install.sh | sh
```

[插件兼容性与协议变更](https://github.com/LeeOhho/AIBro-plugins/blob/main/contracts/host-changelog.md)
