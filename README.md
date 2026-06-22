# 震讯 · 中国大陆版

面向中国大陆 App Store 的地震速报与第三方提醒 iOS 应用（SwiftUI）。

日本版源码保留在同级目录 `地震预警/`，本目录为独立中国大陆版本。

## 功能

- 中国地震台网地震速报（Wolfx API，最新 50 条）
- 地震预警 WebSocket 实时接收与本地通知
- 地图展示与波到达时间估算
- 隐私同意与免责说明（非官方标注）

## 技术

- iOS 17+ / SwiftUI
- 数据：[Wolfx Project](https://wolfx.jp/apidoc_zh)（中国地震台网 CENC）
- 广告：Google AdMob

## 重要说明

本应用**不是**中国地震台网中心或政府部门的官方地震预警发布应用。详见 `docs/APP_STORE_CN.md`。

## App Store 信息

| 项目 | 值 |
|------|-----|
| 名称 | 震讯 - 地震速报与提醒 |
| 副标题 | 地震速报地图 · 第三方提醒 |
| Bundle ID | `com.dizhenyujing.zhenxun` |

## 构建

```bash
open 地震预警.xcodeproj
```

上架前请在 AdMob 为 **新 Bundle ID** 单独创建 iOS 应用并替换 `AdConfig.swift` 与 `Info.plist` 中的广告 ID。

## 与日本版差异

| 项目 | 日本版 (`地震预警/`) | 中国大陆版 (`震讯/`) |
|------|---------------------|---------------------|
| 显示名 | 地震速報ヘルパー | 震讯 |
| Bundle ID | com.dizhenyujing.app | com.dizhenyujing.zhenxun |
| 数据源 | 気象庁 (JMA) | 中国地震台网 (CENC) |
| UI 语言 | 日语 | 简体中文 |
| 烈度/震度 | 震度 | 烈度 |
