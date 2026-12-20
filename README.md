# AIxPlayer

> 觉得好用的话，欢迎在页面右上角点一个免费的 **⭐️ Star**，你的支持是项目持续迭代的最大动力！

[English](README_EN.md) | **简体中文**

[![GitHub Stars](https://img.shields.io/github/stars/youppos/AIxPlayer?style=flat)](https://github.com/youppos/AIxPlayer/stargazers)
[![GitHub Downloads](https://img.shields.io/github/downloads/youppos/AIxPlayer/total)](https://github.com/youppos/AIxPlayer/releases/latest)
[![License: GPL v3](https://img.shields.io/badge/License-GPLv3-blue.svg)](LICENSE)

[![Typing SVG](https://readme-typing-svg.demolab.com?font=Fira+Code&weight=600&size=20&duration=3200&pause=1200&color=38BDF8&center=false&vCenter=true&width=720&lines=%E8%AE%A9%E4%BD%A0%E7%9A%84+NAS+%E5%92%8C%E7%A1%AC%E7%9B%98%E4%B8%8D%E5%86%8D%E5%90%83%E7%81%B0%EF%BC%8C%E5%83%8F%E5%88%B7%E6%8A%96%E9%9F%B3%E4%B8%80%E6%A0%B7%E7%9C%8B%E7%89%87;%E5%88%87%E5%90%8E%E5%8F%B0%E7%A7%92%E6%A8%A1%E7%B3%8A+%2B+%E9%98%B2%E6%88%AA%E5%B1%8F+%2B+%E9%BB%98%E8%AE%A4%E4%B8%8D%E8%87%AA%E5%8A%A8%E6%92%AD%E6%94%BE%E9%98%B2%E7%A4%BE%E6%AD%BB;%E6%97%A0%E5%B9%BF%E5%91%8A+%C2%B7+%E6%97%A0%E9%81%A5%E6%B5%8B+%C2%B7+Via+%E5%97%85%E6%8E%A2+%C2%B7+BYOK+AI+%E8%AF%86%E7%89%87%E6%90%9C%E7%89%87)](https://github.com/youppos/AIxPlayer)

> **硬盘里囤了几百 G 甚至几个 T 的日韩、国产、欧美小姐姐的视频，却永远在文件夹里吃灰？**
>
> **AIxPlayer** 专为“电子仓鼠”与**深夜私人影库**打造——把本地文件夹、局域网 **SMB / WebDAV** 与 **M3U 订阅**变成只属于你自己的「抖音」，上下一划秒开，**0.5x~5.0x 长按快进**找名场面，**AI 自动识片打标 + 语义搜片**帮你想起“那部叫啥来着”。配备**切后台秒高斯模糊、Android `FLAG_SECURE` 防截屏、PIN/指纹锁**与**默认关闭自动播放**防社死设计，内置 **Via 风格嗅探浏览器**与**断点续传下载**，无广告、无遥测，数据只留在你自己的设备里。

## 界面演示

| 沉浸刷片流 | 统一资源库 | 内置嗅探浏览器 | 主题统计与 AI 设置 |
| :---: | :---: | :---: | :---: |
| <img src="docs/media/feed_swipe.gif" width="200"/> | <img src="docs/media/library.gif" width="200"/> | <img src="docs/media/browser.gif" width="200"/> | <img src="docs/media/settings.gif" width="200"/> |

## 核心特性全景

<p align="center">
  <img src="docs/media/feature_mindmap.svg" alt="AIxPlayer 功能全景思维导图" width="100%" />
</p>

### 功能速览

| 模块 | 核心亮点 |
| :--- | :--- |
| **隐私与防社死** | 无广告无遥测；Keystore/Keychain 加密凭据；切后台高斯模糊遮罩 + `FLAG_SECURE` 防截屏；PIN/指纹解锁；自定义默认启动页（默认关闭自动播放） |
| **多数据源直连** | 全机 MediaStore + 自定义目录（自动去重）；内置 `127.0.0.1` Token 校验 SMB HTTP `Range` 代理；WebDAV 与 M3U/JSON 订阅 |
| **抖音式刷片流** | `[prev, current, next]` 3 实例池防 OOM；顺序/列表循环/单片循环/洗牌/AI 智能推荐；单击/双击/进度 HUD/右侧 `0.5x~5.0x` 长按调速/双指缩放 |
| **嗅探与双轨下载** | Via 风格浏览器（AdBlock + 用户脚本 + 书签分组）；实时嗅探直连或后台下载；`network_video_cache/` 临时缓存与 `Movies/AIxPlayer` 永久下载隔离 |
| **资源库与瘦身** | 4 种视图布局；「分类组 → 标签」两级体系（4 套模板 + AI 生成）；`.nomedia` 500MB 封面缓存；`.swipe_trash/` 防误删 + 冷门/重复视频清理 |
| **AI 与三级刮削** | 支持 Ollama / LM Studio / vLLM / Gemini；`.nfo` → TMDB → 多模态 AI 关键帧打标；语义搜片与观影统计报告 |
| **主题与多端适配** | 5 套 iOS/暗黑主题、100 国语言、自定义收藏图标；手机 4 Tab 磨砂底栏 + 平板/桌面 `NavigationRail` |

<details>
<summary>点击展开完整技术规格与细节</summary>

- **隐私优先与防社死保护**：
  - 无广告、无遥测、无强制公网上传；SMB / WebDAV 密码、TMDB Key 与 AI Key 均通过系统级 Keystore / Keychain 加密存储。
  - 切后台自动暂停并覆盖全屏高斯模糊隐私遮罩，Android 原生支持 `FLAG_SECURE` 防截屏与多任务卡片偷窥。
  - 支持应用 PIN 码与指纹/面容（`local_auth`）解锁；支持自定义**默认启动页面**，且进入刷片默认关闭自动播放以防公共场合社死。
- **全能多数据源直连**：
  - **本地媒体库**：全机 MediaStore 扫描 + 自定义本地目录递归扫描（自动过滤隐藏目录与 `.swipe_trash`，兼容 Android 11+ Scoped Storage 与物理 URI 自动去重）。
  - **局域网 SMB v2/v3 直连**：内置 `127.0.0.1` 随机端口 + Token 校验的本地 HTTP `Range` 流式代理（完整支持 `200`/`206`/`416`），让 `media_kit`（`libmpv`）在移动端丝滑拖动进度条。
  - **WebDAV 与网络订阅**：支持 WebDAV 目录挂载，以及 M3U / M3U8 / JSON 网络订阅源。
- **抖音式沉浸刷片体验与 3 实例池防 OOM**：
  - 严格维护 `[prev, current, next]` 最多 3 个活跃播放器实例，划出窗口立即释放解码器内存，下一个视频静默预缓冲首帧。
  - **5 种播放模式**：顺序播放、列表循环、单片循环、无重复随机洗牌、**✨ 智能推荐**（本地 0 Token 偏好/完播率算分 + 24h AI 推荐池混排与推荐理由徽标）。
  - **全套手势与交互**：单击暂停/显示控件、双击自定义收藏图标、水平拖动进度 HUD、右侧长按上下拖动 `0.5x ~ 5.0x` 无级变速、双指缩放与平移；支持竖屏定时自动隐藏控件、底部可交互进度条、卡顿网速预估、后台听视频与无线投屏。
- **内置嗅探浏览器 & 缓存/下载双轨分离**：
  - **Via 风格极简浏览器**：顶部全宽胶囊地址栏 + 5 键底部工具栏与宫格菜单，内置 AdBlock 广告过滤、Via 用户脚本、书签分组（支持 Chrome Netscape HTML 导入/导出）及网页视频全屏横竖屏自适应切换。
  - **实时视频嗅探**：自动嗅探页面视频流，支持一键直连刷片播放、转存网络库或后台下载。
  - **缓存与永久下载隔离**：临时缓存（`network_video_cache/`）支持深度观看 / 均衡 / 即时 / 关闭策略与 LRU 淘汰，并支持一键秒转存为永久下载；永久下载写入系统公共 `Movies/AIxPlayer`（不受自动清理影响），支持 `.mp4` Range 断点续传与 `.m3u8`（含 fMP4 `#EXT-X-MAP`、`AES-128-CBC`）分片级断点续传，并联动 Android 前台服务保活。
- **统一资源库、两级标签体系与硬盘瘦身**：
  - 聚合「本地库 / 网络库」分库管理，支持 **4 种视图布局**（文件夹层级、双列海报网格、三列紧凑网格、详细列表）并分库记忆。
  - **「分类组 → 标签」两级体系**：内置 4 套模板与 AI 生成模板，支持颜色标记、批量新建/移动/合并/清理与按组或单标签筛选。
  - **隐私封面缓存**：`.nomedia` 隔离目录与 **500 MB LRU** 自动淘汰，兼容 `.trashed-` 文件及硬件缩略图提取。
  - **防误删与硬盘瘦身助手**：支持 `.swipe_trash/` 待清理箱或 Android 系统回收站（支持撤销、恢复与清空）；内置「冷门大文件 / 重复视频（精确重复 & 疑似同片）」双 Tab 清理助手，默认 0 预选并强制二次确认。
- **本地大模型（BYOK）与三级混合刮削**：
  - 兼容 Ollama / LM Studio / vLLM 与 Google AI Studio。
  - **三级刮削流水线**：优先读取 Kodi/Emby/MDCx `.nfo` 与本地海报 → 可选 TMDB 在线刮削 → 回退多模态 AI 关键帧识片与打标（支持严格限定 / 优先已有 / 自由生成 3 种策略）。
  - **✨ AI 跨库语义搜片**（意图解析 + 离线兜底 + 候选重排 + 一键连播）与**观影偏好/时长统计报告**。

</details>

## 架构说明

详细架构请参考 [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) 与 [AGENTS.md](AGENTS.md)。

## 下载安装与自动发版（GitHub Releases）

- **直接下载安装包**：前往 [**GitHub Releases 最新版本**](https://github.com/youppos/AIxPlayer/releases/latest) 下载 `AIxPlayer-v*-arm64-v8a.apk`（适用于主流 64 位 Android 手机与平板，Android 7.0+）。
- **国内直连下载（蓝奏云）**：[v0.1.2 APK](https://wwauh.lanzouu.com/iap6B4k188na)（提取码：`1wmp`）。
- **云端自动构建与发布**：项目已配置 [.github/workflows/build-apk.yml](.github/workflows/build-apk.yml)，每当推送 `v*` 版本标签（或在 Actions 页面手动触发 `workflow_dispatch`），GitHub Actions 会自动在隔离环境中依次执行：
  1. `dart run build_runner build --delete-conflicting-outputs`
  2. `flutter analyze` 与 `flutter test`
  3. 使用正式签名证书构建 `arm64-v8a` Release APK，并自动发布到 GitHub Releases（附带 SHA-256 校验值）。

## Star 与下载量趋势

| ⭐ Stars 趋势（按天） | ⬇️ 下载量趋势（按天） |
| :---: | :---: |
| <img src="https://raw.githubusercontent.com/youppos/AIxPlayer/stats/stars_trend.svg" alt="Star 每日趋势" width="100%" /> | <img src="https://raw.githubusercontent.com/youppos/AIxPlayer/stats/downloads_trend.svg" alt="下载量每日趋势" width="100%" /> |

## 本地开发与验证

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter analyze
flutter test --no-pub --concurrency=1
# Windows 本机快速预览 UI（加载内置演示数据源）
flutter run -d chrome
```

## 交流群与 Pro 早鸟授权

欢迎加入 **AIxPlayer 官方交流群** 反馈问题、交流玩法、优先提出新功能建议，或联系群主获取 Pro 永久会员激活码：

- **QQ 交流群**：`1080525648`
- **备用联系邮箱**：`3222792823@qq.com`
- **Pro 早鸟永久买断（限前 500 名，满额即涨，永久免补差价）**：
  - 第 1 ~ 50 名：**¥5.9**（首发特惠）
  - 第 51 ~ 100 名：**¥9.9**（创世早鸟）
  - 第 101 ~ 300 名：**¥14.9**（早鸟价）
  - 第 301 ~ 500 名：**¥19.9**（抢先价）
  - 第 501 名起：**¥24.9**（正式价）

<p align="center">
  <img src="docs/media/qq_group_qr.jpg" alt="AIxPlayer 官方 QQ 交流群二维码" width="240" />
</p>

## 参与反馈

非常欢迎提交 Bug 报告、体验反馈、多语言校对或新功能建议！请先阅读 [CONTRIBUTING.md](CONTRIBUTING.md) 并在 [Issues](https://github.com/youppos/AIxPlayer/issues) 中留言。

## 开源协议与商业授权 / License

本项目采用 **GPLv3 + 商业双授权（Dual Licensing）** 模式：

- **开源协议（个人免费使用）**：本项目基于 [GNU General Public License v3.0 (GPL-3.0)](LICENSE) 开源。你可以免费使用、学习、修改和分发本项目，但任何基于本项目的修改、衍生作品或打包分发的应用，均须同样以 **GPL-3.0** 协议开源并公开完整源代码。
- **商业授权（Commercial License）**：如企业或个人希望将本项目集成到**闭源商业应用**中、规避 GPL-3.0 的开源传染义务，或需要专属商业支持与定制，请通过本仓库 [Issues](https://github.com/youppos/AIxPlayer/issues) 联系作者（`youppos`）获取商业授权。
