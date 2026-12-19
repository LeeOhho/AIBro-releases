# AI Bro

AI Bro 是一款 macOS 菜单栏应用，适用于运行 macOS 14 或更高版本的 Apple 芯片 Mac。

[下载 AI Bro 3.4.5（DMG）](https://github.com/LeeOhho/AIBro-releases/releases/download/v3.4.5/AI-Bro-3.4.5.dmg) · [更新说明](https://github.com/LeeOhho/AIBro-releases/releases/tag/v3.4.5) · [官方插件](https://github.com/LeeOhho/AIBro-plugins#ai-bro-345-配套版本)

## 安装与更新

首次安装时，打开 DMG，将 AI Bro 拖入「应用程序」并启动。点击屏幕顶部的菜单栏图标即可使用。关闭主窗口后，菜单栏仍可用。

AI Bro 会在后台检查更新。需要立即升级时，请下载上方的 DMG。插件有新版时，打开「插件管理」，点对应插件旁的「更新」。

## 3.4.5 有哪些变化

- **AI 订阅**恢复「从本机导入」。先在本机查找和去重，点击「导入」后才查询所选服务。切换账户后，旧读数不会再覆盖当前账户的额度。
- **AI 用量**修复记录正在写入或被改写时的重复和遗漏。切换时段后，热力图和明细同步更新。
- **工作助手**会在定时切换 Wi-Fi 后核对实际状态。打卡、补卡或撤销时，如果保存失败，原有记录会保留。
- **插件**在菜单栏和侧栏按相同顺序排列。AI 任务修复进度跳变，AI 环境改进清理前的检查，投资趋势避免旧报价覆盖新数据，自定义触发避免重复执行。

## 下载校验

应用采用本地代码签名，尚未通过 Apple 公证。首次打开时，macOS 可能提示无法验证开发者。可用 [SHA256SUMS.txt](https://github.com/LeeOhho/AIBro-releases/releases/download/v3.4.5/SHA256SUMS.txt) 核对下载文件。应用内更新还会验证 Ed25519 签名和代码签名。

也可以查看[安装脚本](install.sh)后在终端安装。该脚本会更新 `/Applications/AI Bro.app` 并重新启动应用。

```sh
curl -fsSL https://raw.githubusercontent.com/LeeOhho/AIBro-releases/main/install.sh | sh
```

[插件兼容性与协议变更](https://github.com/LeeOhho/AIBro-plugins/blob/main/contracts/host-changelog.md)
