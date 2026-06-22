# 震讯 · 中国大陆配置说明

## 数据源（Wolfx API · 中国地震台网）

| 类型 | HTTP | WebSocket |
|------|------|-----------|
| 地震预警 | `https://api.wolfx.jp/cenc_eew.json` | `wss://ws-api.wolfx.jp/cenc_eew` |
| 地震速报 | `https://api.wolfx.jp/cenc_eqlist.json` | `wss://ws-api.wolfx.jp/cenc_eqlist` |

文档：https://wolfx.jp/apidoc_zh

**注意**：Wolfx 为第三方服务，不能替代政府官方预警渠道。

## App Store（中国大陆）

- 名称：**震讯 - 地震速报与提醒**
- 副标题：地震速报地图 · 第三方提醒
- 语言：简体中文
- 详见 `APP_STORE_CN.md`

## 测试

1. 真机测试 WebSocket 连接（首页连接状态）
2. 确认首次启动协议弹窗
3. 设置 → 免责声明与数据来源 中可见「非官方」说明

## 广告

请在 AdMob 为 Bundle ID `com.dizhenyujing.zhenxun` 单独创建应用与广告单元，并更新 `AdConfig.swift` 与 `Info.plist`。
