# App Store Connect 填写模板（震讯 · 中国大陆）

复制到 [App Store Connect](https://appstoreconnect.apple.com) 对应字段。

## 新建 App

| 字段 | 填写 |
|------|------|
| 平台 | iOS |
| 名称 | 震讯 - 地震速报与提醒 |
| 主要语言 | 简体中文 |
| Bundle ID | `com.dizhenyujing.zhenxun` |
| SKU | `zhenxun-cn-001`（任意唯一） |

## App 信息

| 字段 | 填写 |
|------|------|
| 副标题 | 地震速报地图 · 第三方提醒 |
| 隐私政策 URL | `https://zjloveit.github.io/zhenxun-privacy-cn/` |
| 技术支持 URL | `https://zjloveit.github.io/zhenxun-privacy-cn/support.html` |
| 营销网址 | `https://zjloveit.github.io/zhenxun-privacy-cn/` |

## 描述（可复制）

```
震讯帮助您查看近期地震速报、地图分布，并在收到第三方来源的地震提醒时进行本地提示与到达时间估算。

主要功能：
· 中国地震台网地震速报列表与地图
· 地震预警实时接收（WebSocket）
· 震中距离与到达时间估算
· 预警全屏界面不展示广告

重要说明：本应用不是政府官方地震预警发布平台，数据可能存在延迟，不能替代政府权威发布。遇地震请立即按应急部门指引避险。请与手机系统、官方预警渠道配合使用。
```

## 关键词

```
地震速报,地震信息,震情,地震地图,防灾,应急,地震提醒
```

## 审核备注

```
本应用为第三方地震信息服务工具，非中国地震台网中心或政府部门的官方地震预警发布应用。
地震提醒数据来自第三方开放 API（Wolfx / 中国地震台网信息转发），界面与通知均标注「非官方」。
首次启动需用户勾选同意隐私政策与用户协议。
预警全屏界面不展示广告；广告仅出现在首页、速报列表、设置页底部横幅。
```

## App 隐私问卷要点

- 位置：App 功能，不用于追踪
- 设备 ID：第三方广告，可能用于追踪
- 与第三方共享：是（广告、地震数据 API）

## 年龄分级

建议 **4+**

## 出口合规

`ITSAppUsesNonExemptEncryption = false`（仅 HTTPS，已在 Info.plist 配置）
