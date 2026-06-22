# Release 构建与上架（中国大陆版 · 震讯）

## 打包步骤

1. Xcode 顶部选 **Any iOS Device (arm64)**
2. **Product → Archive**
3. Organizer → **Distribute App** → App Store Connect → Upload

## 版本号

- 用户可见版本：`1.0.0`
- 构建号：每次上传前递增 `CFBundleVersion`

## 与日本版区别

- Bundle ID：`com.dizhenyujing.zhenxun`（需单独在 App Store Connect 创建 App）
- AdMob 需为新 Bundle ID 配置独立应用 ID
- 上架清单见 `docs/APP_STORE_CN.md`
