# AI Bro

AI Bro 是一款 macOS 菜单栏应用，适用于运行 macOS 14 或更高版本的 Apple 芯片 Mac。

[下载 AI Bro 3.8.0（DMG）](https://github.com/LeeOhho/AIBro-releases/releases/download/v3.8.0/AI-Bro-3.8.0.dmg) · [更新说明](https://github.com/LeeOhho/AIBro-releases/releases/tag/v3.8.0) · [官方插件](https://github.com/LeeOhho/AIBro-plugins#官方插件列表)

## 安装与更新

首次安装时，打开 DMG，将 AI Bro 拖入「应用程序」并启动。点击屏幕顶部的菜单栏图标即可使用。关闭主窗口后，菜单栏仍可用。

AI Bro 默认自动更新。保持运行并联网，应用会在空闲时更新。也可以在「设置」的版本号旁检查更新。

3.7.2 可直接升级。3.6.0、3.6.1 和 3.7.0 会先自动更新到 3.7.1，再升至 3.8.0，无需手动安装过渡版。

仍在使用 3.5.0 的用户如需现在升级，可退出 AI Bro，用上方的安装包覆盖「应用程序」里的旧版。

## 3.8.0 有哪些变化

- 主窗口和菜单栏加入液态玻璃动效。按下时亮起，拖动时跟手，松开后回弹。
- 按住插件图标、时间范围或筛选项，滑到目标再松手即可切换。拖出控件或按 Esc 取消。
- 原有布局和纯白、暖白、暖炭三套配色保持不变。8 款官方插件随基座生效，无需重装。

## 下载校验

应用采用本地代码签名，尚未通过 Apple 公证。首次打开时，macOS 可能提示无法验证开发者。可用 [SHA256SUMS.txt](https://github.com/LeeOhho/AIBro-releases/releases/download/v3.8.0/SHA256SUMS.txt) 核对下载文件。应用内更新还会验证 Ed25519 签名和代码签名。

也可以查看[安装脚本](install.sh)后在终端安装。该脚本会更新 `/Applications/AI Bro.app` 并重新启动应用。

```sh
curl -fsSL https://raw.githubusercontent.com/LeeOhho/AIBro-releases/main/install.sh | sh
```

[插件兼容性与协议变更](https://github.com/LeeOhho/AIBro-plugins/blob/main/contracts/host-changelog.md)
