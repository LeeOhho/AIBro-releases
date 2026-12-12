# AI Bro Releases

AI Bro 是适用于 Apple 芯片 Mac 的原生菜单栏应用，需要 macOS 14 或更高版本。安装后从屏幕顶部菜单栏打开。关闭主窗口后，菜单栏仍可使用。

[下载最新版本](https://github.com/LeeOhho/AIBro-releases/releases/latest) · [3.0.0 更新说明](https://github.com/LeeOhho/AIBro-releases/releases/tag/v3.0.0) · [官方插件](https://github.com/LeeOhho/AIBro-plugins) · [插件兼容性](https://github.com/LeeOhho/AIBro-plugins/blob/main/contracts/host-changelog.md)

## 安装与更新

已有 AI Bro 的用户可在「设置」底部点击「检查更新」。首次安装请从[最新发布页](https://github.com/LeeOhho/AIBro-releases/releases/latest)下载 `.dmg` 文件，打开后将 `AI Bro.app` 拖到「应用程序」，再从那里启动。

应用使用本地代码签名，尚未通过 Apple 公证。首次打开时 macOS 可能会提示验证开发者。每个版本的发布页均附有 `SHA256SUMS.txt`，可用于核对下载文件。应用内更新还会验证 Ed25519 签名和代码签名。

也可以先查看[安装脚本](install.sh)，再从终端安装。脚本会更新 `/Applications/AI Bro.app` 并重新启动应用。

```sh
curl -fsSL https://raw.githubusercontent.com/LeeOhho/AIBro-releases/main/install.sh | sh
```

## 3.0 的常用入口

在「设置」中排列顶栏读数，并选择最多三个常用插件。主窗口侧栏和菜单栏弹层共用常用顺序。其他已启用的插件仍可从侧栏打开，弹层中可从「全部」选择可见的插件。

通过「产品中心」按需安装或更新 AI 订阅、AI 用量、AI 环境、AI 任务、工作助手等插件。基座与插件分别更新。要使用联动时间轴，请搭配 [AI 用量 1.4.0](https://github.com/LeeOhho/AIBro-plugins/releases/tag/local-usage-v1.4.0) 或更高版本。旧基座继续显示原分析页。
