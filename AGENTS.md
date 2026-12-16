# AGENTS.md — `aix_player` 项目开发与上下文指引

> 本文档用于在新的对话中快速恢复 `aix_player` 的完整架构、已实现功能、本地构建/调试环境及关键踩坑约束。

---

## 1. 项目概览 (Project Overview)

- **项目名称 / 品牌**：**AIxPlayer**（Dart 包名 `aix_player`，Android `applicationId` / iOS `Bundle Identifier` 为 `dev.aixplayer.app`，当前版本 `0.1.0+1`）—— 跨平台 Flutter 本地与局域网 NAS（SMB / WebDAV / 订阅 / 脚本）短视频刷片播放器（支持 Android、iOS/iPadOS、Desktop 及 Web 预览）。
- **本地路径**：仓库根目录（`<repo_root>`，注：本地文件夹名仍为 `swipe_nas_player`，仓库内品牌、包名与远端均已迁移至 `AIxPlayer`）
- **GitHub 远端**：`https://github.com/youppos/AIxPlayer.git`（主分支 `main`，首个 Release `v0.1.0`）
- **真机调试设备**：Android 真机（如 Android 16 / SDK 36，运行 `adb devices` 获取 `<device_id>`）
- **视觉与文档资产**：全平台已替换为 `AI+` 玻璃质感应用图标（含 Android Adaptive Icon `mipmap-anydpi-v26/ic_launcher.xml`）及深空蓝黑启动页（`#0D1224`，`values/`、`values-night/`、`values-v31/`、`drawable/`）；`README.md` 已同步当前全量特性与 `docs/media/` 下 4 张演示 GIF（`feed_swipe.gif`、`library.gif`、`browser.gif`、`settings.gif`）。

---

## 2. 整体架构与目录映射 (Architecture & Directory Map)

### 2.1 应用入口与全局状态 (`lib/main.dart`, `lib/app.dart`, `lib/core/providers/`)
- `lib/main.dart` / `lib/app.dart`：启动预加载 `AppPreferences`、响应式根布局与主题/多语言注入；`_AdaptiveShell` 采用纯按需懒加载 `IndexedStack`（`_visitedTabs` 初始为空，未访问「刷片」Tab 时不提前实例化 `FeedPage`），切标签时保留浏览器页面状态，并在离开「刷片」Tab 时自动暂停播放（非听视频模式下）。
- `lib/core/providers/app_providers.dart`：基于 Riverpod 管理全局状态，持久化主题、语言、**默认启动页面（`defaultStartupTab`）**、**进入刷片自动播放开关（`autoPlayOnEnterFeed`，默认关闭防公共场合社死）**、播放手势预设、竖屏自动隐藏延时、画面适配模式、网络缓存策略/保留时长/上限、收藏图标样式与自定义图标、分库视图布局（`localBrowseMode` / `networkBrowseMode`）、`AiClassificationMode`、`TagTaxonomy`（JSON）、SMB 凭据、PIN 哈希、TMDB API Key 及 BYOK LLM 配置。
- `lib/core/layout/responsive_layout.dart`：自适应布局（手机端 4 Tab 底部导航栏：`刷片` / `资源库` / `浏览器` / `设置`；平板/桌面端侧边 `NavigationRail`）。
- `NavigationTabNotifier` + `feedReturnTabProvider` + `libraryFolderPathsProvider`：记录从资源库（Tab 1，本地库/网络库）或浏览器（Tab 2）跳转进刷片流，系统返回键与左上角返回按钮准确回到原 Tab 与原目录，不直接退出桌面。

### 2.2 播放内核与网络缓存 (`lib/core/player/`, `lib/core/cache/`)
- `video_engine.dart` / `media_kit_video_engine.dart`：封装 `media_kit`（`libmpv`，配置 64 MB `bufferSize` 前后向解复用缓存）及 `resolveOrientedVideoSize`（`90°/270°` 旋转校正）。
- `player_pool_controller.dart`：3 槽位滑动窗口解码器池（`[index - 1, index, index + 1]`，实例数 `<= 3`），支持复用与静音预加载；通过 `_playlistEpoch` 代际校验与 `setPlaylist` 同步更新 `_items`/`_activeIndex` 防止切库竞态导致视频与标题错位。
- `network_cache_policy.dart` / `network_video_cache.dart`（`_io.dart` / `_web.dart`）：
  - 缓存策略：`deepWatch`（深度观看默认：≥ 15s 或 ≥ 60%）、`balanced`、`instant`、`disabled`，且仅按**实际播放时长**累计（不计入加载/缓冲时间）。
  - **缓存与下载职责隔离**：临时缓存存放在 `network_video_cache/`（通过 `cache_manifest.json` 持久化并在启动时与数据库自愈对账，受保留时长与容量上限 LRU 淘汰）；永久下载写入 `Movies/AIxPlayer`（通过 `download_manifest.json` 持久化并记录 `originItemId` 关联，不受自动清理策略控制）。
  - **相辅相成与并发优先**：支持 NAS/网络视频直接永久下载（`enqueueNetworkItemDownload`）及已缓存视频秒转存为永久下载（`promoteCacheToDownload`，转存成功后自动删除临时缓存副本）；已永久下载的视频播放时优先直连本地文件并跳过后台缓存；手动下载触发时自动取消同视频进行中/排队中的临时缓存任务，并在手动下载期间暂停 `auto` 缓存队列出队，结束后自动恢复；有活跃任务时联动 `DownloadForegroundBridge` 启动/更新 Android 前台服务保活。

### 2.3 数据模型、数据库与重复清理 (`lib/core/models/`, `lib/core/database/`, `lib/core/storage/`)
- `lib/core/models/media_item.dart`：核心实体 `MediaItem`，包含播放次数、进度、完播率、收藏、不感兴趣、待清理、AI 简介、`tags`、`thumbnailPath` 与 `TagMatchMode`；提供 `deduplicateLocalMediaItems` 按物理 `uri` 去重重叠本地源（如 `mediastore://all` 与自定义 `DCIM` 源），保留元数据最完整的记录。
- `lib/core/models/tag_category.dart`：「分类组 → 标签」两级体系模型（`TagCategory`、`TagTaxonomy`、`TagTaxonomyTemplate` 4 套内置模板）、`AiClassificationMode`（`strict` 严格限定 / `preferExisting` 优先已有 / `free` 自由生成）及批量输入解析 `parseBatchTagInput` / `parseBatchCategoryNames`。
- `lib/core/models/source_config.dart`：本地目录、全机媒体库与 SMB 数据源配置模型（支持编辑已有配置且留空保留原密码）。
- `lib/core/database/app_database.dart` / `app_database.g.dart`：Drift SQLite（`schemaVersion = 2`），通过 `database_factory.dart` 区分 Native 与 Web。
- `lib/core/storage/media_stats_repository.dart` / `in_memory_media_stats_repository.dart`：提供增删改查、多标签筛选、冷门大文件查询（`findColdItems`）及全局标签整理（`getTagUsageCounts`、`renameTagGlobally`、`mergeTagsGlobally`、`deleteTagGlobally`）。
- `lib/core/storage/duplicate_video_finder.dart` + `local_file_fingerprint.dart`（`_io.dart` / `_web.dart`）：分层检测**精确重复**（同大小 + 同名或本地头尾 64 KB 采样指纹）与**疑似同片**（标准化去分辨率/后缀片名一致），并推荐保留最佳副本。

### 2.4 AI 引擎与混合刮削 (`lib/core/ai/`, `lib/core/metadata/`)
- `lib/core/ai/local_llm_client.dart`：OpenAI 兼容多模态客户端（支持局域网 Ollama / LM Studio 与 Google AI Studio），支持 `String.fromEnvironment('DEV_LLM_*')` 编译期预充本地测试配置；提供关键帧打标（支持 `AiClassificationMode` 与允许分类范围约束）、`generateTaxonomyTemplate`（AI 生成分类模板）、`parseSearchIntent` / `rerankSearchCandidates`（语义搜片）与 `recommendFromCandidates`（推荐选片），统一使用 `utf8.decode(response.bodyBytes)` 解析中文响应。
- `lib/core/ai/ai_video_search_service.dart`：混合自然语言搜片引擎（LLM 意图解析与近义词扩展 + 本地离线规则兜底 + 候选召回与语义重排）。
- `lib/core/ai/hybrid_recommend_service.dart`：混合推荐引擎（本地 0 Token 偏好/完播/新鲜度算分 + 24 小时本地持久化缓存 AI 推荐池及推荐理由）。
- `lib/core/metadata/`（`nfo_parser.dart`、`tmdb_scraper_client.dart`、`hybrid_metadata_service.dart`）：三级刮削流水线——优先兼容 Kodi/Emby/MDCx `.nfo` 与本地海报，其次可选 TMDB 在线刮削，最后回退多模态 AI 识片。

### 2.5 媒体源、内置浏览器、缩略图与 Android 原生桥 (`lib/core/sources/`, `lib/core/browser/`, `lib/core/thumbnails/`, `android/.../MainActivity.kt`)
- `media_source.dart` / `local_folder_source.dart` / `smb_media_source.dart` / `smb_stream_proxy.dart`：支持全机默认媒体库（`mediastore://all`）、自定义本地文件夹与纯 Dart SMB v2/v3 流式代理。
- `remote/` & `script/`：新增 `webdav_media_source.dart`（WebDAV 源）、`remote_feed_source.dart`（M3U/M3U8/JSON 订阅源）、`script_media_source.dart` / `script_sandbox.dart` / `script_runtime_factory.dart`（基于 `flutter_js` QuickJS 的扩展脚本沙箱，支持 `.js` 文件导入与 AI 生成/修复）。
- `lib/core/browser/`：
  - `adblock_filter.dart` / `userscript_manager.dart` / `video_sniffer.dart`：广告域拦截与 CSS 隐藏、Via 用户脚本解析与匹配、JS Hook + 资源监听视频嗅探。
  - `browser_storage.dart` / `browser_persistence.dart`（`_io.dart` / `_web.dart`）：书签（支持 `folder` 分组字段及 Chrome Netscape HTML `<H3>` 文件夹层级导入/导出）、历史记录与最近访问 URL（`browser_last_url_v1`）持久化。
  - `hls_downloader.dart` / `local_video_downloader.dart` / `download_foreground_bridge.dart`（`_io.dart` / `_web.dart`）：支持 `.mp4`（HTTP `Range` 断点续传 + 自动退避重试）及 `.m3u8`（Master Playlist、`AES-128-CBC`、`#EXT-X-MAP` 含 `BYTERANGE` 的 fMP4 初始化分片、分片序号级断点续传、容器自动识别 `.mp4`/`.ts`）下载并写入系统公共 `Movies/AIxPlayer`；未完成分片持久化至 `ApplicationSupportDirectory/downloads/`。
- `MainActivity.kt` & `DownloadForegroundService.kt`：Android 权限申请（含 Android 13+ `POST_NOTIFICATIONS`）、`dataSync` 前台服务与 `WakeLock`/`WifiLock` 后台下载保活、MediaStore 扫描、硬件缩略图提取（兼容 `.trashed-`）、`saveVideoToMovies`、Android 11+ Scoped Storage 回收站/删除确认，以及无线投屏设置跳转。
- `thumbnail_service_io.dart` + `local_thumbnail_image.dart`：`.nomedia` 隔离目录 500 MB LRU 缩略图缓存。

### 2.6 四大核心业务模块 (`lib/features/`)
1. **刷片流 (`lib/features/feed/`)**：
   - `feed_controller.dart`：`FeedPlaybackMode`（顺序、列表循环、单片循环、无重复随机、**智能推荐**——接入 `HybridRecommendService` 混排与 24h AI 推荐缓存），通过 `queueRevision` 区分同队列切选与重进同视频（同队列同索引复用已缓冲句柄）。
   - `playback_view_tracker.dart`：单轮实际播放 `>= 5s` 或进度 `>= 30%` 记 1 次有效浏览（不计缓冲暂停时间）。
   - `feed_page.dart`：竖屏经典模式定时自动隐藏控件（默认 3s，不复用持久清屏模式；隐藏后**单击优先暂停并复现隐藏控件**）；网络视频缓冲持续 `>= 5s` 或卡顿 `>= 2` 次（且非结尾阶段 `progress < 90%`）时基于码率自动提示预估流畅网速；`_FeedItemSlide` 绑定 `ValueKey(item.id)` 防止状态复用；展示轻量 `✨ AI 推荐` 理由徽标与底部可交互进度条；自适应主题与自定义收藏图标。
   - `widgets/playback_options_sheet.dart`：支持**顶部往下长滑收起**、倍速、画面比例（适应/铺满/拉伸）、播放模式、自动连播、标签管理、AI 识片/刮削、**临时缓存与永久下载到相册（含缓存秒转存与下载中状态）**、投屏、后台听视频与清屏。
   - `widgets/swipe_gesture_overlay.dart` / `widgets/tag_editor_sheet.dart` / `widgets/favorite_icon_widget.dart`。
2. **资源库 (`lib/features/library/`, `resource_hub_page.dart`, `LibraryScope.local` / `LibraryScope.network`)**：
   - `resource_hub_page.dart`：将「本地库」与「网络库」合并为统一的「资源库」Tab，内部分库切换展示，并通过 `MediaQuery.removePadding(removeTop: true)` 消除与内层 `SliverAppBar` 的重复状态栏留白。
   - `library_page.dart`：顶部**居中胶囊搜索栏**（激活聚焦时自动收起左右图标并横向全宽展开，带 `×` 一键清空与 `✨ AI` 语义搜片入口）；右上角 `⋯` 菜单聚合添加/修改源、扫描本机、下载与缓存任务（本地/网络库均显示活跃任务角标）与硬盘瘦身助手。
   - 支持 **4 种视图布局**（`文件夹层级`、`双列海报网格`、`三列紧凑网格`、`详细列表`），点击循环切换、长按直选并分库记忆。
   - 两级分组筛选：点击 `分类/标签 ▾` 打开分组筛选面板（支持按整组或单标签筛选及跳转分类管理）；支持批量多选操作，**按系统返回键先退出多选模式**。
   - `ai_search_sheet.dart`：跨本地+NAS 语义搜片弹窗，展示命中理由、一键连播队列与未索引视频静默补全。
   - `tag_category_manager_page.dart`：**「分类组 / 标签库」双 Tab 分页**（分类卡默认折叠、批量新建分类与标签、色标与 AI 开关、4 套模板与 AI 生成模板、未分组/空标签筛选与批量移动/合并/清理）。
   - `cache_tasks_page.dart`：独立「下载与缓存任务」页，顶部拆分为 **「下载」**（`Movies/AIxPlayer`，不受自动清理影响）与 **「缓存」**（`network_video_cache/`，支持一键「转为永久下载」）双 Tab，各自支持全部/进行中/已完成筛选、暂停/继续断点续传、取消/删除与直接播放。
   - `widgets/cold_cleanup_sheet.dart`：**「冷门大文件 / 重复视频」双 Tab**，默认 0 预选防误删，支持一键勾选精确重复多余副本，所有移入/清空操作强制二次确认。
   - `widgets/folder_browser_view.dart` / `widgets/poster_placeholder_cover.dart`（主题自适应纯色几何封面）/ `widgets/add_source_dialog.dart`（支持修改已有网络源）/ `widgets/script_assistant_sheet.dart`（AI 扩展脚本生成与修复助手）。
3. **内置嗅探浏览器 (`lib/features/browser/in_app_browser_page.dart`)**：
   - **Via 风格布局与菜单**：极简顶部全宽胶囊地址栏（右侧仅保留网页收藏星标）+ 位于全局 Tab 栏上方的 5 键底部工具栏（`后退`/`前进`/`刷新或停止`/`主页`/`菜单≡` 带下载角标），点击 `≡` 弹出 Via 风格底部宫格菜单面板；主页提供居中图标与搜索框、常用站点与我的书签网格。
   - **书签分组与导航体验**：收藏时支持选择/新建分组，书签面板支持按分组筛选与移动分组；`PopScope` 拦截系统返回键逐级后退至主页再退出；`onLoadStart` 与 `onUpdateVisitedHistory` 切页自动清空旧嗅探结果；`shouldOverrideUrlLoading` 自动将 `bilibili://video/...` 转为网页 URL 并拦截非法 App Scheme。
   - **网页视频全屏**：保留网页原生播放器控制栏，进入全屏时自动识别 `<video>` 宽高比决定横屏或竖屏全屏（跨域 `iframe` 放开重力感应自由旋转），并在右下角注入「横竖屏切换」SVG 悬浮按钮。
   - **视频嗅探与下载**：支持实时视频嗅探面板（一键直连播放并由 `openFeedFromTab(2)` 记忆返回浏览器、保存到网络库、后台断点续传下载到 `Movies/AIxPlayer` 并录入本地库）、内联实时下载进度条与重启自动恢复最近访问页面。
4. **设置、统计与体验配置 (`lib/features/settings/`, `lib/core/theme/`, `lib/core/l10n/`, `lib/core/privacy/`)**：
   - `settings_page.dart`：5 套 iOS/暗黑主题、100 国语言、高级功能（**默认启动页面**、**进入刷片自动播放**、删除策略、网络缓存设置、网络订阅源 `network_feed_settings_page.dart`、脚本引擎 `script_engine_settings_page.dart`、手势与竖屏自动隐藏延时、画面比例、收藏图标样式）、**观影偏好与时长统计报告**入口、AI 识片配置（Base URL/模型/Key/TMDB Key、`AI 分类与打标策略`及分类管理入口）。
   - `viewing_stats_page.dart`：估算累计观影时长、完播率、收藏率、偏好分类/标签权重排行、本地/NAS 容量分布与最常重温 Top 5。
   - `network_cache_settings_page.dart` / `gesture_settings_page.dart` / `video_fit_settings_page.dart` / `favorite_icon_settings_page.dart`。

---

## 3. 开发、编译与真机调试命令 (Dev, Build & Test Commands)

> **Shell 环境注意**：当前开发终端为 **Windows PowerShell 5.1**，严禁使用 `&&` 或 `||` 链接命令（请改用 `;` 并检查 `$LASTEXITCODE`），也不要假设存在 `grep`/`head`/`rm -rf` 等 POSIX 工具。

### 3.1 加载隔离 Android 编译环境（执行 `adb` 或 `flutter build apk` 前必须先执行）
```powershell
Set-Location <repo_root>
. .\scripts\android_env.ps1
```
该脚本会自动设置项目隔离环境变量：`JAVA_HOME=D:\android-dev\jdk-21`、`ANDROID_HOME=D:\android-dev\sdk`、`GRADLE_USER_HOME=D:\android-dev\gradle-home` 与同步代理，不修改全局 Java 1.8 与 `~/.gradle/init.gradle`。

### 3.2 常用验证与安装命令
- **静态分析**：
  ```powershell
  dart analyze
  ```
  （期望输出：`No issues found!`）
- **单元测试与 Widget 测试**：
  ```powershell
  flutter test --no-pub --concurrency=1
  ```
- **构建 Android Debug APK**：
  ```powershell
  flutter build apk --debug --no-pub
  ```
  （如本地存在已忽略的 `.env.local`，可附加 `--dart-define-from-file=.env.local` 预充测试环境 AI 配置）
- **真机覆盖安装**：
  ```powershell
  adb -s <device_id> install -r build\app\outputs\flutter-apk\app-debug.apk
  ```

### 3.3 真机连接调试约定 (Connected Device Debugging)
- 当用户已连接 Android 真机（`adb devices` 列出状态为 `device` 的 `<device_id>`）时，完成代码修改与本地测试后**必须同步执行真机调试闭环**：
  1. 加载隔离环境 `. .\scripts\android_env.ps1` 并确认 `adb devices` 在线。
  2. 执行 `flutter build apk --debug --no-pub` 构建最新 Debug 包。
  3. 执行 `adb -s <device_id> install -r build\app\outputs\flutter-apk\app-debug.apk` 覆盖安装。
  4. 清理旧日志并拉起应用，检查启动阶段是否存在 `flutter` / `AndroidRuntime` 异常：
     ```powershell
     adb -s <device_id> logcat -c
     adb -s <device_id> shell am start -n dev.aixplayer.app/.MainActivity
     Start-Sleep -Seconds 3
     adb -s <device_id> logcat -d -s flutter AndroidRuntime
     ```
  5. 若用户正在真机复现特定页面交互，可按需结合 `adb -s <device_id> logcat -d` 抓取实时报错堆栈定位并修复后重新安装验证。

### 3.4 正式签名与 GitHub Actions 自动发版 (`v*` Tag → Release)
- **正式签名配置**：`android/app/build.gradle.kts` 通过读取 `android/key.properties`（指向 `android/keystore/aixplayer-release.jks`，均已 `.gitignore` 隔离）加载 `release` 签名；若外部 Fork 环境不存在 `key.properties` 则自动回退 `debug` 签名以保证可编译性。
- **云端 Secrets**：GitHub 仓库已配置 `ANDROID_KEYSTORE_BASE64`、`ANDROID_STORE_PASSWORD`、`ANDROID_KEY_PASSWORD`、`ANDROID_KEY_ALIAS`。
- **发版触发流程**：`.github/workflows/build-apk.yml` 监听 `v*` 标签推送及 `workflow_dispatch` 手动触发，依次执行 `flutter pub get` → AGP 9 插件 ProGuard 兼容修补 → `build_runner` → `flutter analyze` → `flutter test --no-pub --concurrency=1` → `flutter build apk --release --split-per-abi --no-pub`，提取 `arm64-v8a` APK（命名为 `AIxPlayer-<tag>-arm64-v8a.apk`）并附带 SHA-256 自动发布到 GitHub Releases。
- **标准发新版本操作**：更新 `pubspec.yaml` 版本号并提交推送 `main` 后，执行 `git tag vX.Y.Z; git push origin vX.Y.Z` 即可全自动发版。

---

## 4. 红线约束与已踩坑记录 (Constraints & Known Pitfalls)

1. **严禁修改全局 Git 配置 (`git config --global`)**
   - 本仓库已在 `.git/config` 本地配置 `user.name = youppos` 与 `user.email = 47168589+youppos@users.noreply.github.com`，切勿执行 `git config --global` 覆盖开发者的全局 Git 身份配置。
2. **保持 Web 构建兼容性**
   - 严禁在 `lib/features/*` 等跨平台 UI 文件中直接导入 `dart:io` 或 `lib/core/sources/native/*`。原生与 Web 差异能力必须通过条件导入桥接文件暴露（`local_thumbnail_image.dart`、`system_cast_bridge.dart`、`source_factory.dart`、`database_factory.dart`、`local_file_fingerprint.dart`）。
3. **底部导航栏测试契约**
   - `test/widget_test.dart` 在手机宽度下直接断言 `find.byType(NavigationBar)`，因此 `FrostedBottomBarShell` 内部必须保留 `NavigationBar` 组件。
4. **Windows Gradle/Kotlin JVM 内存上限**
   - `android/gradle.properties` 与 `scripts/android_env.ps1` 已将 JVM 内存限制为 `-Xmx896m -XX:MaxMetaspaceSize=256m -XX:ReservedCodeCacheSize=96m`、`kotlin.daemon.jvm.options=-Xmx384m`、`org.gradle.workers.max=2`，以防 Windows 提交内存耗尽触发 `0x800705AF` / `hs_err_pid*.log`。
5. **单元测试必须单并发运行**
   - 在 Windows 上务必使用 `flutter test --no-pub --concurrency=1`，避免多 Isolate 并发测试触发 Dart VM OOM。
6. **Android 11+ Scoped Storage 清理与恢复限制**
   - `/storage/emulated/0/DCIM/...` 等外部公共目录不能直接 `File.rename` 或 `File.delete`，必须走 `MainActivity.kt` 中的 `MediaStore.createTrashRequest` / `MediaStore.createDeleteRequest`，并在查询缩略图/恢复时兼容 `.trashed-` 文件名。
7. **沉浸态状态防泄漏**
   - `FeedPage` 销毁（或切换底部 Tab）时必须在 `FeedPage.initState` post-frame 回调及 `NavigationTabNotifier.selectTab(index != 0)` 中重置 `immersiveFeedProvider`，防止进入媒体库/设置页后底部导航栏仍处于隐藏状态。
8. **Dart 3.7+ `unnecessary_underscores` Lint**
   - 多参数忽略占位请统一使用 `(_, _)`，不要使用 `(_, __)`。
9. **带 `SnackBarAction` 的提示必须显式设置 `persist: false`**
   - Flutter 3.35+ 中 `SnackBar` 默认 `persist = persist ?? action != null`；在 `ScaffoldMessengerState` 中只要 `snackBar.persist == true` 就会在超时回调里直接 `return`，导致带有「撤销」等 `SnackBarAction` 的提示永久常驻不消失。
   - 所有瞬态反馈统一通过 `lib/core/ui/quick_snackbar.dart` 的 `showQuickFeedbackSnackBar` 弹出（显式传入 `persist: false` 与 `duration: kQuickUndoDuration` 等，并先清理排队中的旧 SnackBar），避免切 Tab 或无障碍模式下残留不消。
10. **弹窗 `TextEditingController` 严禁在 `showDialog` 返回后立即同步销毁**
    - `showDialog` 关闭时存在退出过渡动画，若在 `await showDialog(...)` 之后立即调用 `controller.dispose()`，仍处于退出动画中的 `TextField` 会触发 `'_dependents.isEmpty': is not true` 崩溃。所有带输入框的弹窗需封装为独立 `StatefulWidget`，并在 `State.dispose()` 中销毁控制器。
11. **测试环境密钥与 Release 签名凭据隔离**
    - 本地 `.env.local`、`.agents/rules/local-test-env.md` 以及正式签名文件（`/android/key.properties`、`/android/keystore/`、`*.jks`、`*.keystore`）均已加入 `.gitignore`，严禁将任何测试 API Key 或签名私钥/密码写入 Git 追踪文件或命令行日志。
    - 在 Windows PowerShell 中更新 GitHub Secrets 时务必使用 `gh secret set <NAME> --body $val`，切勿使用 `$val | gh secret set` 管道以免末尾带入 `\r\n` 导致 Linux CI `base64 --decode` 报错。
12. **AGP 9 + `flutter_js` Kotlin JVM 目标版本对齐**
    - `flutter_js` 默认以 `1.8` 编译 Kotlin，而 AGP 9 默认 `JavaCompile` 为 `11`，会导致 `:flutter_js:compileDebugKotlin` 报错。已在 `android/build.gradle.kts` 的 `subprojects` 中通过 `afterEvaluate` 将其 `kotlinOptions.jvmTarget` 对齐至 `"11"`，升级或新增旧版 Kotlin 插件时需沿用此方式。
13. **网络库非 SMB 源过滤与 `file_picker` v13 契约**
    - `LibraryScope.network` 查询媒体库与标签时不能写死 `MediaSourceType.smb`，必须覆盖所有 `isNetworkSource`（含 `webdav`、`remoteFeed`、`script`）。
    - `file_picker` ^13.6.1 的 `FilePicker.pickFiles(...)` 返回 `List<PlatformFile>` 且无 `withData`/`bytes` 字段，读取文件内容统一使用 `await picked.xFile.readAsBytes()`。
14. **HLS fMP4（`#EXT-X-MAP`）与容器识别**
    - 部分站点 `.m3u8` 使用 fMP4（`#EXT-X-MAP` + `.m4s` 分片）而非 MPEG-TS；`HlsSegmentStream` 必须解析 `#EXT-X-MAP`（含 `BYTERANGE`）并在首片前拼接 `ftyp`/`moov` 初始化分片，且对 MP4 box（`ftyp`/`styp`/`moov`/`moof` 等）跳过 `0x47` TS 同步头剥离、以 `.mp4`（`video/mp4`）写入 `MediaStore`，否则播放器无法解码。
15. **新增跨平台桥接文件的 Web 兼容**
    - `browser_persistence.dart`、`local_video_downloader.dart`、`download_foreground_bridge.dart` 与 `script_runtime_factory.dart` 均采用 `_io.dart` / `_web.dart` 条件导入，切勿在 `lib/features/*` 直接引入 `dart:io` 或 `flutter_js`。
16. **`IndexedStack` 内多 Tab 的 `PopScope` 隔离**
    - Flutter 中同一 `ModalRoute` 下所有已挂载的 `PopScope.onPopInvokedWithResult` 在返回事件时都会被触发（即便某个子 Tab 的 `canPop == true`）。`IndexedStack` 内的 Tab 页面若使用 `PopScope`，务必在当前 Tab 未激活时将 `onPopInvokedWithResult` 设为 `null`（已在 `FeedPage` Tab 0、`LibraryPage` Tab 1 与 `InAppBrowserPage` Tab 2 中统一通过 `navigationTabProvider` 隔离），避免后台 Tab 误响应返回操作。
17. **AGP 9 插件 `proguard-android.txt` 兼容性与 Release R8 约定**
    - `flutter_inappwebview_android` 1.1.3 原包仍引用 AGP 9 已移除的 `getDefaultProguardFile('proguard-android.txt')`。CI 在 `flutter pub get` 后会自动将 `PUB_CACHE` 中的插件 `build.gradle*` 替换为 `proguard-android-optimize.txt`，本地如清理过 `.pub-cache` 也需留意保持该兼容。
    - `android/app/build.gradle.kts` 中 `release` 构建类型显式设置 `isMinifyEnabled = false` 与 `isShrinkResources = false`，防止 R8 裁剪 `media_kit` / `jni` / `flutter_inappwebview` 反射桥接类（Dart 代码仍为完整 Release AOT 原生编译）。
