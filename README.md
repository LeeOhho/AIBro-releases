# AI Bro

AI Bro 是一款 macOS 菜单栏应用，适用于运行 macOS 14 或更高版本的 Apple 芯片 Mac。

[下载 AI Bro 3.7.0（DMG）](https://github.com/LeeOhho/AIBro-releases/releases/download/v3.7.0/AI-Bro-3.7.0.dmg) · [更新说明](https://github.com/LeeOhho/AIBro-releases/releases/tag/v3.7.0) · [官方插件](https://github.com/LeeOhho/AIBro-plugins#官方插件列表)

## 安装与更新

首次安装时，打开 DMG，将 AI Bro 拖入「应用程序」并启动。点击屏幕顶部的菜单栏图标即可使用。关闭主窗口后，菜单栏仍可用。

AI Bro 会在后台检查更新。需要立即升级时，请下载上方的 DMG。插件有新版时，打开「插件管理」，点对应插件旁的「更新」。

## 3.7.0 有哪些变化

- 主窗口切换页面时，侧栏选中位置跟随移动，标题和正文分层滑入。
- 菜单栏图标平滑让位，只有当前插件展开名称。
- 查看额度、切换用量范围、翻月或交换翻译方向时，只有对应内容会动。

原有布局和三套主题保持不变。开启系统「减少动态效果」后，切换时省去滑动。

动效随基座更新生效。已安装的插件可继续使用，八款[配套插件](https://github.com/LeeOhho/AIBro-plugins#官方插件列表)的权限和设置保持不变。

## 下载校验

应用采用本地代码签名，尚未通过 Apple 公证。首次打开时，macOS 可能提示无法验证开发者。可用 [SHA256SUMS.txt](https://github.com/LeeOhho/AIBro-releases/releases/download/v3.7.0/SHA256SUMS.txt) 核对下载文件。应用内更新还会验证 Ed25519 签名和代码签名。

也可以查看[安装脚本](install.sh)后在终端安装。该脚本会更新 `/Applications/AI Bro.app` 并重新启动应用。

```sh
curl -fsSL https://raw.githubusercontent.com/LeeOhho/AIBro-releases/main/install.sh | sh
```

[插件兼容性与协议变更](https://github.com/LeeOhho/AIBro-plugins/blob/main/contracts/host-changelog.md)
