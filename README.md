# TokenTracker（星码台重打包 · 自动更新）

本仓库是星码台（StarCodeDev）对上游 [xiufengsun/TokenTracker](https://github.com/xiufengsun/TokenTracker) 官方 Windows x64 便携包的重打包仓库，**不修改上游源码**。

## 作用

- GitHub Actions（`windows-latest`）拉取上游最新 Release 便携包并校验官方 `SHA256SUMS`；
- 外层封装星码台统一签名自动更新安装包（`StarCodeDevUpdater.exe` + Ed25519 签名清单）；
- 自动关闭上游应用内更新器（安装后钩子写入 `%LOCALAPPDATA%\TokenTracker\native-settings.json` 的 `UpdateChecker.autoUpdateEnabled=false`），避免双更新器互相抢占；
- 发布 `tokentracker-<ver>-setup.exe`、`tokentracker-<ver>-win-x64.zip`、`update.json`、`update.json.sig`。

## 版本来源

上游最新 Release tag（`vX.Y.Z`）。推 `vX.Y.Z` tag 时要求与上游最新一致，否则 workflow 直接失败。
