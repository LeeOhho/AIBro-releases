# AI Bro Releases

AI Bro 是适用于 Apple 芯片 Mac 的原生菜单栏应用，需要 macOS 14 或更高版本。安装后从屏幕顶部菜单栏打开。关闭主窗口后，菜单栏仍可使用。

[下载最新版本](https://github.com/LeeOhho/AIBro-releases/releases/latest) · [3.0.1 更新说明](https://github.com/LeeOhho/AIBro-releases/releases/tag/v3.0.1) · [官方插件](https://github.com/LeeOhho/AIBro-plugins) · [插件兼容性](https://github.com/LeeOhho/AIBro-plugins/blob/main/contracts/host-changelog.md)

## 安装与更新

已有 AI Bro 的用户可在「设置」底部点击「检查更新」。首次安装请从[最新发布页](https://github.com/LeeOhho/AIBro-releases/releases/latest)下载 `.dmg` 文件，打开后将 `AI Bro.app` 拖到「应用程序」，再从那里启动。

应用使用本地代码签名，尚未通过 Apple 公证。首次打开时 macOS 可能会提示验证开发者。每个版本的发布页均附有 `SHA256SUMS.txt`，可用于核对下载文件。应用内更新还会验证 Ed25519 签名和代码签名。

也可以先查看[安装脚本](install.sh)，再从终端安装。脚本会更新 `/Applications/AI Bro.app` 并重新启动应用。

```sh
curl -fsSL https://raw.githubusercontent.com/LeeOhho/AIBro-releases/main/install.sh | sh
```

## 3.0 的常用入口

在「设置」中排列顶栏读数，并选择最多三个常用插件。主窗口侧栏和菜单栏弹层共用常用顺序。其他已启用的插件仍可从侧栏打开，弹层中可从「全部」选择可见的插件。

基座和插件分别更新。安装 3.0.1 后，打开「产品中心」更新已安装的插件。关闭自动更新的插件也可在这里手动更新。升级会保留原有主题与常用顺序。

例如，AI 订阅需要 [1.10.0](https://github.com/LeeOhho/AIBro-plugins/releases/tag/ai-subscriptions-v1.10.0) 或更高版本，才会显示按周期切换的订阅仪表和独立的 API 列表。AI 用量更新到 [1.4.1](https://github.com/LeeOhho/AIBro-plugins/releases/tag/local-usage-v1.4.1) 后，可在联动时间轴上查看来源。其余插件版本和变化见[官方插件更新说明](https://github.com/LeeOhho/AIBro-plugins#ai-bro-301-配套更新)。
