<div align="center">

# AIxPlayer

<h3>把硬盘与 NAS 里的视频，变成你的私人短视频流</h3>

<p>
  <a href="https://github.com/youppos/AIxPlayer/stargazers">
    <img src="https://img.shields.io/badge/⭐_觉得好用？点右上角_Star_支持持续迭代-f59e0b?style=for-the-badge" alt="Star AIxPlayer" />
  </a>
</p>

<p>
  <a href="https://github.com/youppos/AIxPlayer/stargazers"><img src="https://img.shields.io/github/stars/youppos/AIxPlayer?style=flat-square&color=0ea5e9" alt="GitHub Stars" /></a>&nbsp;<a href="https://github.com/youppos/AIxPlayer/releases/latest"><img src="https://img.shields.io/github/downloads/youppos/AIxPlayer/total?style=flat-square&color=10b981" alt="GitHub Downloads" /></a>&nbsp;<a href="https://github.com/youppos/AIxPlayer/releases/latest"><img src="https://img.shields.io/github/v/release/youppos/AIxPlayer?style=flat-square&color=6366f1" alt="Release" /></a>&nbsp;<a href="LICENSE"><img src="https://img.shields.io/badge/License-GPLv3-64748b?style=flat-square" alt="License: GPL v3" /></a>
</p>

<p><a href="README_EN.md">English</a> · 简体中文</p>

<p><strong>AIxPlayer</strong> 是一款免费、开源、无广告、离线优先的<strong>本地短视频播放器（私人版抖音 / NAS 短视频播放器）</strong>。无需搭建额外媒体服务器，即可通过<strong>上下滑动切换视频</strong>的方式流畅浏览手机相册、自定义本地文件夹、局域网 <strong>SMB / WebDAV</strong> NAS 及 M3U 订阅源，内置隐私保护、视频嗅探下载、重复视频查重与本地 AI 识片搜片功能。</p>

<br />

<table>
  <tr>
    <td width="33%" align="center" valign="top">
      <h4>📂 多源直连</h4>
      <sub>本机相册 / 自定义文件夹<br />SMB · WebDAV · M3U 订阅</sub>
    </td>
    <td width="33%" align="center" valign="top">
      <h4>📱 抖音式刷片</h4>
      <sub>上下滑动秒开<br />顺序 / 随机 / 智能推荐</sub>
    </td>
    <td width="33%" align="center" valign="top">
      <h4>🧹 清理查重</h4>
      <sub>指纹查重 · 冷门大文件<br />待清理箱防误删 · 随时恢复</sub>
    </td>
  </tr>
  <tr>
    <td width="33%" align="center" valign="top">
      <h4>🔒 隐私防社死</h4>
      <sub>切后台模糊 · 防截屏<br />PIN / 指纹锁 · 文件夹隐藏</sub>
    </td>
    <td width="33%" align="center" valign="top">
      <h4>⬇️ 嗅探下载</h4>
      <sub>内置浏览器嗅探视频<br />多线程分片 · 断点续传</sub>
    </td>
    <td width="33%" align="center" valign="top">
      <h4>🤖 AI 识片搜片</h4>
      <sub>自动打标签 · 语义搜索<br />观影统计报告</sub>
    </td>
  </tr>
</table>

<p><code>无广告</code> · <code>无病毒</code> · <code>数据仅留本地</code></p>

<p><a href="https://www.bilibili.com/video/BV1DdU9z5Eh4/">▶ 在 B 站观看视频介绍</a></p>

</div>

<br />

## 界面演示

<p align="center">
  <sub>沉浸刷片 · 播放顺序与投屏 · 长按功能菜单 · 侧边 5 档倍速</sub><br />
  <img src="docs/media/showcase_feed.png" width="100%" alt="AIxPlayer 刷片与播控演示" />
</p>
<p align="center">
  <sub>本地库与隐藏文件夹 · 网络库 · 浏览器发现视频 · 嗅探弹窗</sub><br />
  <img src="docs/media/showcase_library_browser.png" width="100%" alt="AIxPlayer 资源库与嗅探浏览器演示" />
</p>
<p align="center">
  <sub>下载与缓存任务 · 主题与隐私保护 · 播放与缓存设置 · 统计报告与 AI 配置</sub><br />
  <img src="docs/media/showcase_settings.png" width="100%" alt="AIxPlayer 下载管理与设置演示" />
</p>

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

<table>
  <tr>
    <td width="50%" valign="top">
      <h4>🔒 隐私与防社死</h4>
      <ul>
        <li>无广告、无遥测，数据只留本机</li>
        <li>切后台自动模糊 + 防截屏</li>
        <li>PIN / 指纹解锁，默认不自动播放</li>
        <li>账号密码系统级加密存储</li>
      </ul>
    </td>
    <td width="50%" valign="top">
      <h4>📂 多数据源直连</h4>
      <ul>
        <li>全机相册 + 自定义文件夹，自动去重</li>
        <li>局域网 SMB 流畅拖动进度</li>
        <li>WebDAV 16 层深扫，兼容 OpenList</li>
        <li>M3U / JSON 订阅源</li>
      </ul>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <h4>📱 抖音式刷片</h4>
      <ul>
        <li>上下滑动秒开，内存占用低不闪退</li>
        <li>顺序 / 循环 / 随机 / 智能推荐</li>
        <li>长按倍速 + 下滑锁定、粗进度条</li>
        <li>亮度调节、200% 音量增益、双指缩放</li>
      </ul>
    </td>
    <td width="50%" valign="top">
      <h4>⬇️ 嗅探与下载</h4>
      <ul>
        <li>Via 风格浏览器，广告拦截 + 用户脚本</li>
        <li>同一视频自动去重，预估时长与大小</li>
        <li>多线程分片下载、断点续传</li>
        <li>缓存与永久下载分开管理</li>
      </ul>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <h4>🗂️ 资源库与瘦身</h4>
      <ul>
        <li>文件夹 / 网格 / 紧凑 / 列表 4 种视图</li>
        <li>两级分类与标签体系</li>
        <li>待清理箱防误删</li>
        <li>冷门大文件与重复视频清理</li>
      </ul>
    </td>
    <td width="50%" valign="top">
      <h4>🤖 AI 识片与刮削</h4>
      <ul>
        <li>支持 Ollama / LM Studio / vLLM / Gemini</li>
        <li>.nfo → TMDB → AI 三级识片打标</li>
        <li>语义搜片：说一句话就能找片</li>
        <li>可点击播放的观影统计报告</li>
      </ul>
    </td>
  </tr>
  <tr>
    <td colspan="2" align="center">
      🎨 10 套精选主题 &nbsp;·&nbsp; 🌍 100 国语言 &nbsp;·&nbsp; ⭐ 自定义收藏图标 &nbsp;·&nbsp; 💻 手机 / 平板 / 桌面自适应
    </td>
  </tr>
</table>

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

- Android：[最新版本下载](https://github.com/youppos/AIxPlayer/releases/latest)（`AIxPlayer-v*-arm64-v8a.apk`，Android 7.0+，正式签名可直接覆盖升级）
- iOS（Beta · 未签名）：[最新版本下载](https://github.com/youppos/AIxPlayer/releases/latest)（`AIxPlayer-v*-ios-unsigned.ipa`，`arm64`，iOS 15.0+，已在 iPhone 14 Pro Max · iOS 26.3.1 真机实测）
  - 自签有效期：免费 Apple ID 自签（Sideloadly / AltStore / SideStore）有效期为 7 天，到期后重新续签即可继续使用，App 内数据与视频不会丢失；SideStore 在首次配对后支持手机端 Wi-Fi 免电脑续签；iOS 15.0 ～ 16.6.1 / 16.7 RC / 17.0 可使用 TrollStore 永久免签。
  - 首次打开：请在「设置 → 通用 → VPN 与设备管理」信任证书；iOS 16+ 需在「设置 → 隐私与安全性 → 开发者模式」开启后重启一次手机。
- 国内直连：如需网盘分流，请加入上方 QQ 群（`1080525648`）获取群文件最新版。
- 自动发版：推送 `v*` 标签后由 [.github/workflows/build-apk.yml](.github/workflows/build-apk.yml) 自动执行代码生成、静态分析、单元测试、正式签名构建与 SHA-256 发布；iOS 未签名 IPA 由 [.github/workflows/build-ios.yml](.github/workflows/build-ios.yml) 按需手动触发构建。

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
