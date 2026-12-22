# AI Bro

AI Bro 是一款 macOS 菜单栏应用，适用于运行 macOS 14 或更高版本的 Apple 芯片 Mac。

[下载 AI Bro 3.7.2（DMG）](https://github.com/LeeOhho/AIBro-releases/releases/download/v3.7.2/AI-Bro-3.7.2.dmg) · [更新说明](https://github.com/LeeOhho/AIBro-releases/releases/tag/v3.7.2) · [官方插件](https://github.com/LeeOhho/AIBro-plugins#官方插件列表)

## 安装与更新

首次安装时，打开 DMG，将 AI Bro 拖入「应用程序」并启动。点击屏幕顶部的菜单栏图标即可使用。关闭主窗口后，菜单栏仍可用。

AI Bro 默认自动更新。3.7.2 可在「设置」的版本号旁检查更新。插件有新版时，在「插件管理」点「更新」。

3.6.0、3.6.1 和 3.7.0 会在空闲时先自动更新到 3.7.1，再升至 3.7.2。保持 AI Bro 运行并联网即可，无需手动安装过渡版。

仍在使用 3.5.0 的用户如需现在升级，可退出 AI Bro，用上方的 3.7.2 安装包覆盖「应用程序」里的旧版。

## 3.7.2 有哪些变化

- 搭配 [AI 用量 1.8.3](https://github.com/LeeOhho/AIBro-plugins/releases/tag/local-usage-v1.8.3)，在菜单栏切换今天、7 天、30 天、90 天和全部。重新打开默认显示今天，常驻数字始终是当天用量。
- 修复后台更新失败后停留在旧版本的问题。在「设置」的版本号旁恢复「检查更新」。默认自动更新，无需手动检查。
- 移除麦克风权限和录屏旁白，保留系统声音。

## 下载校验

应用采用本地代码签名，尚未通过 Apple 公证。首次打开时，macOS 可能提示无法验证开发者。可用 [SHA256SUMS.txt](https://github.com/LeeOhho/AIBro-releases/releases/download/v3.7.2/SHA256SUMS.txt) 核对下载文件。应用内更新还会验证 Ed25519 签名和代码签名。

也可以查看[安装脚本](install.sh)后在终端安装。该脚本会更新 `/Applications/AI Bro.app` 并重新启动应用。

```sh
curl -fsSL https://raw.githubusercontent.com/LeeOhho/AIBro-releases/main/install.sh | sh
```

[插件兼容性与协议变更](https://github.com/LeeOhho/AIBro-plugins/blob/main/contracts/host-changelog.md)
