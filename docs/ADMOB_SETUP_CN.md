# 震讯 · AdMob 配置（中国大陆版）

Bundle ID：`com.dizhenyujing.zhenxun`（与日本版 `com.dizhenyujing.app` 分开）

## 1. 在 AdMob 添加新应用

1. 打开 [Google AdMob](https://admob.google.com/)
2. **应用 → 添加应用 → iOS**
3. 是否已上架选 **否**（或已上架选是并填 App Store 链接）
4. 应用名称：**震讯**
5. Bundle ID：`com.dizhenyujing.zhenxun`

## 2. 创建广告单元

为 **横幅** 创建至少 1 个单元（首页/列表/设置可共用，或各建一个）。

记下：

- **应用 ID**：`ca-app-pub-xxxxxxxx~yyyyyyyy`
- **横幅单元 ID**：`ca-app-pub-xxxxxxxx/zzzzzzzz`

## 3. 写入工程

编辑两处，保持与 AdMob 一致：

| 文件 | 键 / 变量 |
|------|-----------|
| `地震预警/Services/AdConfig.swift` | `appID`、`bannerHome` 等 |
| `地震预警/Resources/Info.plist` | `GADApplicationIdentifier` |

## 4. app-ads.txt

隐私政策站点根目录需有 `app-ads.txt`（见 `docs/app-ads.txt`）。

App Store Connect **营销网址** 填隐私站根 URL，例如：

```
https://zjloveit.github.io/zhenxun-privacy-cn/
```

上架后在 AdMob 点 **Check for updates** 验证。

## 5. 注意

- 勿在 Debug 环境点击自己的正式广告
- 预警全屏界面不展示广告（代码已实现）
- 国内填充率可能偏低，见 `ADMOB_CN.md`、`MEDIATION_CN.md`
