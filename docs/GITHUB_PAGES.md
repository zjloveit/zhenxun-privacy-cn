# GitHub Pages 发布说明（中国大陆版 · 震讯）

- `docs/index.html` — 隐私政策（App Store Connect 隐私政策 URL）
- `docs/support.html` — 技术支持（App Store Connect 技术支持 URL）
- `docs/user-agreement.html` — 用户协议（可选）

## 发布

```bash
cd ~/Desktop/XcodeProjects-backup-20260611/震讯
git init
git add docs/ .gitignore README.md
git commit -m "Add privacy policy for GitHub Pages (CN)"
git remote add origin https://github.com/你的用户名/zhenxun-privacy-cn.git
git push -u origin main
```

GitHub → Settings → Pages → Branch: **main** → Folder: **/docs**

## URL

| 字段 | URL |
|------|-----|
| 隐私政策 | `https://你的用户名.github.io/zhenxun-privacy-cn/` |
| 技术支持 | `https://你的用户名.github.io/zhenxun-privacy-cn/support.html` |
| 营销网址 / AdMob | `https://你的用户名.github.io/zhenxun-privacy-cn/` |

## 验证

浏览器应能看到「震讯 隐私政策」页面。
