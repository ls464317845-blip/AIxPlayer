<div align="center">

# AIxPlayer

跨平台、隐私优先的本地与局域网 NAS 短视频滑动播放器

[English](README_EN.md) · 简体中文

[![GitHub Stars](https://img.shields.io/github/stars/youppos/AIxPlayer?style=flat-square&color=0ea5e9)](https://github.com/youppos/AIxPlayer/stargazers)
[![GitHub Downloads](https://img.shields.io/github/downloads/youppos/AIxPlayer/total?style=flat-square&color=10b981)](https://github.com/youppos/AIxPlayer/releases/latest)
[![Release](https://img.shields.io/github/v/release/youppos/AIxPlayer?style=flat-square&color=6366f1)](https://github.com/youppos/AIxPlayer/releases/latest)
[![License: GPL v3](https://img.shields.io/badge/License-GPLv3-64748b?style=flat-square)](LICENSE)

<br />

把本地文件夹、局域网 SMB / WebDAV 与 M3U 订阅变成你的私人短视频流。<br />
上下滑动秒开，支持 0.5x ~ 5.0x 长按变速、后台隐私模糊、防截屏、嗅探下载与 AI 识片搜片。<br />
无广告 · 无遥测 · 数据仅留本地。

<br />

<sub>觉得有帮助的话，欢迎在右上角点一颗 Star 支持持续迭代。</sub>

</div>

<br />

## 界面演示

<table>
  <tr>
    <th width="25%" align="center">沉浸刷片流</th>
    <th width="25%" align="center">统一资源库</th>
    <th width="25%" align="center">嗅探浏览器</th>
    <th width="25%" align="center">主题与 AI 设置</th>
  </tr>
  <tr>
    <td align="center"><img src="docs/media/feed_swipe.gif" width="100%" alt="沉浸刷片流" /></td>
    <td align="center"><img src="docs/media/library.gif" width="100%" alt="统一资源库" /></td>
    <td align="center"><img src="docs/media/browser.gif" width="100%" alt="嗅探浏览器" /></td>
    <td align="center"><img src="docs/media/settings.gif" width="100%" alt="主题与 AI 设置" /></td>
  </tr>
</table>

<br />

## 官方交流群

<table>
  <tr>
    <td width="168" align="center">
      <img src="docs/media/qq_group_qr.jpg" width="150" alt="AIxPlayer 官方 QQ 交流群二维码" />
    </td>
    <td>
      <h3>AIxPlayer 官方 QQ 群</h3>
      <p>群号：<code>1080525648</code></p>
      <p>欢迎进群反馈问题、交流 NAS / WebDAV 玩法或提出新功能建议。</p>
    </td>
  </tr>
</table>

<br />

## 核心特性全景

<p align="center">
  <img src="docs/media/feature_mindmap.svg" alt="AIxPlayer 功能全景思维导图" width="100%" />
</p>

### 功能速览

| 模块 | 核心亮点 |
| :--- | :--- |
| 隐私与防社死 | 无广告无遥测；Keystore / Keychain 加密凭据；切后台高斯模糊遮罩 + `FLAG_SECURE` 防截屏；PIN / 指纹解锁；默认关闭自动播放 |
| 多数据源直连 | 全机 MediaStore + 自定义目录（自动去重）；内置 `127.0.0.1` Token 校验 SMB HTTP `Range` 代理；WebDAV 深层目录与 M3U / JSON 订阅 |
| 抖音式刷片流 | `[prev, current, next]` 3 实例池防 OOM；顺序 / 循环 / 洗牌 / 智能推荐；倍速锁、加粗进度条、亮度与 200% 音量增益、双指缩放 |
| 嗅探与双轨下载 | Via 风格浏览器（AdBlock + 用户脚本 + 书签分组）；HLS 智能去重探测；多线程并发分片与断点续传；临时缓存与永久下载隔离 |
| 资源库与瘦身 | 4 种视图布局；两级分类/标签体系；`.nomedia` 500MB 封面缓存；待清理箱防误删 + 冷门/重复视频清理助手 |
| AI 与三级刮削 | 兼容 Ollama / LM Studio / vLLM / Gemini；`.nfo` → TMDB → 多模态 AI 关键帧打标；语义搜片与交互式观影统计报告 |
| 主题与多端适配 | 10 套精选主题、100 国语言、自定义收藏图标；手机端 4 Tab 磨砂底栏 + 平板/桌面 `NavigationRail` |

<details>
<summary>展开完整技术规格与细节</summary>

<br />

- 隐私优先与防社死保护：无广告、无遥测、无强制公网上传；SMB / WebDAV 密码、TMDB Key 与 AI Key 均通过系统级 Keystore / Keychain 加密存储；切后台自动暂停并覆盖全屏高斯模糊隐私遮罩，Android 原生支持 `FLAG_SECURE` 防截屏；支持 PIN / 指纹解锁与自定义默认启动页。
- 多数据源直连：全机 MediaStore + 自定义本地目录递归扫描（自动过滤隐藏目录与 `.swipe_trash`，物理 URI 自动去重）；局域网 SMB v2/v3 内置 `127.0.0.1` 随机端口 + Token 校验的 HTTP `Range` 代理；WebDAV 支持 16 层深扫与 XML 实体反转义（兼容 OpenList 含 `&`、`'` 路径）；支持 M3U / M3U8 / JSON 订阅源。
- 抖音式刷片与页内独立播放器：严格维护最多 3 个活跃播放器实例；支持顺序、列表循环、单片循环、无重复随机与智能推荐；支持按住加速下滑锁定/解锁、横屏禁上下滑、视频详情、亮度与 200% 音量增益；资源库与浏览器点击播放直接留在当前 Tab，不打断刷片流。
- 嗅探浏览器 & 多线程双轨下载：Via 风格极简布局、AdBlock、用户脚本、书签分组（Chrome HTML 导入/导出）及自适应横竖屏全屏；自动合并去重 HLS 主/子 `.m3u8` 并解析时长与预估大小；支持 6 并发 HLS 分片池与 MP4 多段 Range 并发断点续传、分段进度可视化及 Android 前台服务保活。
- 统一资源库、两级标签与硬盘瘦身：文件夹层级 / 双列网格 / 三列紧凑 / 详细列表 4 种布局；支持下拉刷新与 Android `MediaStore` / `FileObserver` 实时增量同步；两级分类与标签体系、`.nomedia` 500MB LRU 封面缓存、防误删待清理箱及重复视频查重。
- BYOK AI 与三级刮削：兼容 Ollama / LM Studio / vLLM / Google AI Studio；`.nfo` → TMDB → 多模态 AI 识片打标流水线；跨库语义搜片与可点击播片的观影统计报告。

</details>

<br />

## 下载安装与自动发版

- GitHub Releases：[最新版本下载](https://github.com/youppos/AIxPlayer/releases/latest)（`AIxPlayer-v*-arm64-v8a.apk`，Android 7.0+）
- 国内直连（蓝奏云）：[v0.1.2 APK](https://wwauh.lanzouu.com/iap6B4k188na)（提取码：`1wmp`）
- 自动发版：推送 `v*` 标签后由 [.github/workflows/build-apk.yml](.github/workflows/build-apk.yml) 自动执行代码生成、静态分析、单元测试、正式签名构建与 SHA-256 发布。

## Star 与下载量趋势

<table>
  <tr>
    <th width="50%" align="center">Stars 趋势（按天）</th>
    <th width="50%" align="center">下载量趋势（按天）</th>
  </tr>
  <tr>
    <td><img src="https://raw.githubusercontent.com/youppos/AIxPlayer/stats/stars_trend.svg" alt="Star 每日趋势" width="100%" /></td>
    <td><img src="https://raw.githubusercontent.com/youppos/AIxPlayer/stats/downloads_trend.svg" alt="下载量每日趋势" width="100%" /></td>
  </tr>
</table>

## 本地开发与架构

详细架构见 [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) 与 [AGENTS.md](AGENTS.md)。

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter analyze
flutter test --no-pub --concurrency=1
# Windows 本机快速预览 UI（加载内置演示数据源）
flutter run -d chrome
```

## 参与反馈

欢迎提交 Bug 报告、体验反馈、多语言校对或新功能建议，请先阅读 [CONTRIBUTING.md](CONTRIBUTING.md) 并在 [Issues](https://github.com/youppos/AIxPlayer/issues) 留言。

## 开源协议与商业授权 / License

本项目采用 GPLv3 + 商业双授权（Dual Licensing）模式：

- 开源协议（个人免费使用）：基于 [GNU General Public License v3.0 (GPL-3.0)](LICENSE) 开源。你可以免费使用、学习、修改和分发本项目，但任何衍生作品或打包分发的应用须同样以 GPL-3.0 开源并公开完整源代码。
- 商业授权（Commercial License）：如企业或个人希望集成到闭源商业应用或需要专属商业支持与定制，请通过本仓库 [Issues](https://github.com/youppos/AIxPlayer/issues) 联系作者（`youppos`）。
