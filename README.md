# AI Bro Releases

AI Bro 是适用于 Apple 芯片 Mac 的原生菜单栏应用，需要 macOS 14 或更高版本。安装后从屏幕顶部菜单栏打开。关闭主窗口后，菜单栏仍可使用。

[下载最新版本](https://github.com/LeeOhho/AIBro-releases/releases/latest) · [3.3.1 更新说明](https://github.com/LeeOhho/AIBro-releases/releases/tag/v3.3.1) · [官方插件](https://github.com/LeeOhho/AIBro-plugins) · [插件兼容性](https://github.com/LeeOhho/AIBro-plugins/blob/main/contracts/host-changelog.md)

## 安装与更新

已有 AI Bro 的用户可在「设置」底部点击「检查更新」。首次安装请从[最新发布页](https://github.com/LeeOhho/AIBro-releases/releases/latest)下载 `.dmg` 文件，打开后将 `AI Bro.app` 拖到「应用程序」，再从那里启动。

应用使用本地代码签名，尚未通过 Apple 公证。首次打开时 macOS 可能会提示验证开发者。每个版本的发布页均附有 `SHA256SUMS.txt`，可用于核对下载文件。应用内更新还会验证 Ed25519 签名和代码签名。

也可以先查看[安装脚本](install.sh)，再从终端安装。脚本会更新 `/Applications/AI Bro.app` 并重新启动应用。

```sh
curl -fsSL https://raw.githubusercontent.com/LeeOhho/AIBro-releases/main/install.sh | sh
```

## 3.3.1 的插件管理与后台刷新

基座把相近的后台查询安排在一起。插件决定查询内容，处理结果并更新顶栏。主窗口和菜单都关着时，页面变化会留到下次打开一起刷新，顶栏读数和提醒照常更新。

打开「插件管理」即可更新已安装的插件。可以先更新基座，也可以先更新插件。关闭自动更新的插件需要手动更新，原有主题、常用顺序和插件选项会保留。

[AI 任务 1.4.0](https://github.com/LeeOhho/AIBro-plugins/releases/tag/ai-tasks-v1.4.0) 在后台采集时先显示最近一次完整的任务列表，随后自动更新。在 [AI 订阅 1.13.2](https://github.com/LeeOhho/AIBro-plugins/releases/tag/ai-subscriptions-v1.13.2) 中，多把 Key 分开计额时，可在菜单中展开查看各自的余额。配套版本见[官方插件更新说明](https://github.com/LeeOhho/AIBro-plugins#ai-bro-331-配套更新)。

在「插件管理」中选中已安装的插件，点击启用开关右侧的「卸载…」，也可以右键点击侧栏中的插件。确认后，基座会停止插件并移除安装包。设置和本机数据都会保留，重新安装后可继续使用。本地挂载的插件显示「解除挂载…」，源文件会保留。

## 常用入口

在「设置」中排列顶栏读数并选择最多三个常用插件。主窗口侧栏和菜单栏弹层共用常用顺序。其他已启用的插件仍可从侧栏打开，弹层中可从「全部」选择可见的插件。
