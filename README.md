# 星河圣诞树 · Galaxy Christmas Tree

自包含的单页 3D 圣诞树：常规功能完全离线（Three.js、字体都在 `vendor/` 下）；手势识别优先加载本地 `vendor/` 中的模型与 WASM，若网络慢或失败会自动切换到国内可访问的 CDN 镜像。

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
       mediapipe/vision_bundle.js
       mediapipe/gesture_recognizer.task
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
| `vendor/mediapipe/vision_bundle.js` | MediaPipe Tasks Vision 0.10.14 |
| `vendor/mediapipe/wasm/*` | MediaPipe WASM（SIMD / 非 SIMD 两套） |
| `vendor/mediapipe/gesture_recognizer.task` | 官方手势分类模型（约 8.0 MB，直接识别张掌/握拳/捏合并输出 21 点骨架） |

## 手势识别的加载策略

首次开启手势时会依次尝试：本地 `vendor/` → `registry.npmmirror.com`（WASM）/ `cdn.jsdelivr.net`（模型）→ 官方 CDN，下载过程显示 MB 进度；模型和 WASM 只下载一次并缓存在内存中，重试或切换 GPU/CPU 不会重复下载。浏览器会缓存文件，后续打开无需重新下载。
