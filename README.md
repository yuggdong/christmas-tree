# 星河圣诞树 · Galaxy Christmas Tree

完全离线自包含的单页 3D 圣诞树（所有依赖都在 `vendor/` 下，不访问外部 CDN）。

## 本地预览

由于页面使用 ES Module，直接双击 `index.html`（`file://`）会被浏览器拦截，需要通过 HTTP 打开：

```powershell
.\start-server.ps1
```

然后访问 http://127.0.0.1:8765/

（摄像头手势在 `localhost` 下可用，会弹出权限请求。）

## 部署到 GitHub Pages（免费、无需服务器）

1. 把 `index.html` 和整个 `vendor/` 目录放到一个干净文件夹，例如 `site/`：
   ```
   site/
     index.html
     vendor/
       three.module.js
       fonts/*.woff2
       mediapipe/vision_bundle.mjs
       mediapipe/hand_landmarker.task
       mediapipe/wasm/*
   ```
   （`nobody.*`、`teruyi.*`、`zwxll.*` 是参考源码，不需要上传。）

2. 在 GitHub 新建一个 **Public** 仓库（例如 `christmas-tree`），不要勾选 README/LICENSE。

3. 在 `site/` 目录执行：
   ```powershell
   git init
   git add .
   git commit -m "Initial commit"
   git branch -M main
   git remote add origin https://github.com/<用户名>/christmas-tree.git
   git push -u origin main
   ```

4. 仓库 **Settings → Pages → Source** 选 `Deploy from a branch`，分支 `main`、目录 `/ (root)`，保存。

5. 约一分钟后访问 `https://<用户名>.github.io/christmas-tree/`。
   GitHub Pages 自带 HTTPS，所以摄像头手势功能可以直接使用。

## 更新内容

修改 `index.html` 后重新 `git add . && git commit -m "update" && git push`，等待约 1 分钟，浏览器按 `Ctrl+F5` 强刷。

## vendor 依赖清单

| 文件 | 用途 |
| --- | --- |
| `vendor/three.module.js` | Three.js 0.160.0 |
| `vendor/fonts/*.woff2` | Cormorant Garamond / Great Vibes 拉丁装饰字体（中文使用系统宋体/雅黑） |
| `vendor/mediapipe/vision_bundle.mjs` | MediaPipe Tasks Vision 0.10.14 |
| `vendor/mediapipe/wasm/*` | MediaPipe WASM（SIMD / 非 SIMD 两套） |
| `vendor/mediapipe/hand_landmarker.task` | 手部关键点模型（约 7.8 MB） |
