# AGENTS.md — `aix_player` 项目开发与上下文指引

> 本文档用于在新的对话中快速恢复 `aix_player` 的完整架构、已实现功能、本地构建/调试环境及关键踩坑约束。

---

## 1. 项目概览 (Project Overview)

- **项目名称 / 品牌**：**AIxPlayer**（Dart 包名 `aix_player`，Android `applicationId` / iOS `Bundle Identifier` 为 `dev.aixplayer.app`，当前版本 `0.2.25+29`）—— 跨平台 Flutter 本地与局域网 NAS（SMB / WebDAV / 订阅）短视频刷片播放器（支持 Android、iOS/iPadOS、Desktop 及 Web 预览）。
- **本地路径**：仓库根目录（`<repo_root>`）
- **GitHub 远端**：`https://github.com/youppos/AIxPlayer.git`（主分支 `main`，自动发版 Tag `v*`）
- **真机调试设备**：Android 真机（如 Android 16 / SDK 36，运行 `adb devices` 获取 `<device_id>`）
- **视觉与文档资产**：全平台已替换为 `AI+` 玻璃质感应用图标（含 Android Adaptive Icon `mipmap-anydpi-v26/ic_launcher.xml`）及深空蓝黑启动页（`#0D1224`，`values/`、`values-night/`、`values-v31/`、`drawable/`）；`README.md` / `README_EN.md` 中英双语同构：顶部居中 Hero（一句话标语 + 橙色大号 `for-the-badge` Star 号召按钮 + 单行 HTML 内联徽章 + 3×2 六宫格核心功能 + `无广告 · 无遥测 · 数据仅留本地` 标签），`界面演示` 4 列固定 25% GIF 表格（`docs/media/` 下 `feed_swipe.gif`、`library.gif`、`browser.gif`、`settings.gif`），`官方交流群` 直接展开 QQ 群二维码（`docs/media/qq_group_qr.jpg`，群号 `1080525648`），`功能速览` 为 2 列 × 3 行 HTML 卡片（每卡 4 条通俗短句，技术细节折叠在 `<details>`）。

---

## 2. 整体架构与目录映射 (Architecture & Directory Map)

### 2.1 应用入口、全局状态与 Pro 能力门控 (`lib/main.dart`, `lib/app.dart`, `lib/core/providers/`, `lib/core/config/`)
- `lib/main.dart` / `lib/app.dart`：启动预加载 `AppPreferences`、响应式根布局与主题/多语言注入；`_AdaptiveShell` 采用纯按需懒加载 `IndexedStack`（`_visitedTabs` 初始为空，未访问「刷片」Tab 时不提前实例化 `FeedPage`），切标签时保留浏览器页面状态，并在离开「刷片」Tab 时自动暂停播放（非听视频模式下）；同时混入 `WidgetsBindingObserver`，在冷启动、切回前台（`AppLifecycleState.resumed`）及收到原生 `LocalMediaWatcher` 变动事件时触发轻量防抖静默增量本地扫描。
- `lib/core/config/pro_features.dart` & `lib/core/config/pro_license.dart`：统一 Pro 能力门控 `ProEntitlement` / `proEntitlementProvider`（Debug 包默认全开，可通过 `--dart-define=FORCE_FREE_TIER=true` 在 Debug 包模拟公开免费版以测试激活流程；Release 包需 `--dart-define=ENABLE_PRO_FEATURES=true` 或激活有效 **Ed25519 离线签名激活码** `AIX-...` 后解锁，公开免费版关闭锁定文件夹/AI 套件/7 套精选主题/自定义收藏图标/瘦身查重/统计报告并限制每日 3 次嗅探下载）；本机发码脚本 `tool/generate_license_key.dart` 私钥位于已 `.gitignore` 隔离的 `/.keys/`，严禁提交。
- `lib/core/providers/app_providers.dart`：基于 Riverpod 管理全局状态，持久化主题（10 套）、语言、**默认启动页面（`defaultStartupTab`）**、**刷片内容来源（`FeedSourceMode` + `feedSelectedSourceIds`）**、**隐藏文件夹列表（`hiddenFolderPaths`）**、**进入刷片自动播放开关（`autoPlayOnEnterFeed`，默认关闭防公共场合社死）**、播放手势预设、竖屏自动隐藏延时、画面适配模式、网络缓存策略/保留时长/上限、收藏图标样式与自定义图标、分库视图布局（`localBrowseMode` / `networkBrowseMode`）、`AiClassificationMode`、`TagTaxonomy`（JSON）、SMB 凭据、PIN 哈希、TMDB API Key 及 BYOK LLM 配置；并通过 `localLibraryRevisionProvider` 驱动本地资源库无闪烁静默刷新。
- `lib/core/layout/responsive_layout.dart`：自适应布局（手机端 4 Tab 底部导航栏：`刷片` / `资源库` / `浏览器` / `设置`；平板/桌面端侧边 `NavigationRail`）。
- `NavigationTabNotifier` + `feedReturnTabProvider` + `libraryFolderPathsProvider`：记录从资源库（Tab 1，本地库/网络库）或浏览器（Tab 2）跳转进刷片流，系统返回键与左上角返回按钮准确回到原 Tab 与原目录，不直接退出桌面。

### 2.2 播放内核与网络缓存 (`lib/core/player/`, `lib/core/cache/`)
- `video_engine.dart` / `media_kit_video_engine.dart` / `screen_brightness_bridge.dart`（`_io.dart` / `_web.dart`）：封装 `media_kit`（`libmpv`，配置 64 MB `bufferSize` 前后向解复用缓存及 `volume-max=200` 软件增益）、`resolveOrientedVideoSize`（`90°/270°` 旋转校正）、`VideoPlayerDiagnostics.fetchVideoDetails()`（提取容器/编解码/帧率/码率等视频参数）及窗口亮度控制桥接。
- `player_pool_controller.dart`：3 槽位滑动窗口解码器池（`[index - 1, index, index + 1]`，实例数 `<= 3`），支持复用与静音预加载；通过 `_playlistEpoch` 代际校验与 `setPlaylist` 同步更新 `_items`/`_activeIndex` 防止切库竞态导致视频与标题错位。
- `network_cache_policy.dart` / `network_video_cache.dart`（`_io.dart` / `_web.dart`）：
  - 缓存策略：`deepWatch`（深度观看默认：≥ 15s 或 ≥ 60%）、`balanced`、`instant`、`disabled`，且仅按**实际播放时长**累计（不计入加载/缓冲时间）。
  - **缓存与下载职责隔离**：临时缓存存放在 `network_video_cache/`（通过 `cache_manifest.json` 持久化并在启动时与数据库自愈对账，受保留时长与容量上限 LRU 淘汰）；永久下载写入 `Movies/AIxPlayer`（通过 `download_manifest.json` 持久化并记录 `originItemId` 关联，不受自动清理策略控制）。
  - **相辅相成与并发优先**：支持 NAS/网络视频直接永久下载（`enqueueNetworkItemDownload`）及已缓存视频秒转存为永久下载（`promoteCacheToDownload`，转存成功后自动删除临时缓存副本）；已永久下载的视频播放时优先直连本地文件并跳过后台缓存；手动下载触发时自动取消同视频进行中/排队中的临时缓存任务，并在手动下载期间暂停 `auto` 缓存队列出队，结束后自动恢复；有活跃任务时联动 `DownloadForegroundBridge` 启动/更新 Android 前台服务保活。

### 2.3 数据模型、数据库与重复清理 (`lib/core/models/`, `lib/core/database/`, `lib/core/storage/`)
- `lib/core/models/media_item.dart`：核心实体 `MediaItem`，包含播放次数、进度、完播率、收藏、不感兴趣、待清理、AI 简介、`tags`、`thumbnailPath` 与 `TagMatchMode`；提供 `deduplicateLocalMediaItems` 按物理 `uri` 去重重叠本地源（如 `mediastore://all` 与自定义 `DCIM` 源），保留元数据最完整的记录。
- `lib/core/models/tag_category.dart`：「分类组 → 标签」两级体系模型（`TagCategory`、`TagTaxonomy`、`TagTaxonomyTemplate` 4 套内置模板）、`AiClassificationMode`（`strict` 严格限定 / `preferExisting` 优先已有 / `free` 自由生成）及批量输入解析 `parseBatchTagInput` / `parseBatchCategoryNames`。
- `lib/core/models/source_config.dart`：本地目录、全机媒体库与 SMB 数据源配置模型（支持编辑已有配置且留空保留原密码）。
- `lib/core/database/app_database.dart` / `app_database.g.dart`：Drift SQLite（`schemaVersion = 4`，`fileModifiedAt` 与 `updatedAt` 解耦，防止播放/收藏/封面刷新影响「最近更新」日期排序），通过 `database_factory.dart` 区分 Native 与 Web。
- `lib/core/storage/media_stats_repository.dart` / `in_memory_media_stats_repository.dart`：提供增删改查、多标签筛选、冷门大文件查询（`findColdItems`）及全局标签整理（`getTagUsageCounts`、`renameTagGlobally`、`mergeTagsGlobally`、`deleteTagGlobally`）。
- `lib/core/storage/duplicate_video_finder.dart` + `local_file_fingerprint.dart`（`_io.dart` / `_web.dart`）：分层检测**精确重复**（同大小 + 同名或本地头尾 64 KB 采样指纹）与**疑似同片**（标准化去分辨率/后缀片名一致），并推荐保留最佳副本。

### 2.4 AI 引擎与混合刮削 (`lib/core/ai/`, `lib/core/metadata/`)
- `lib/core/ai/local_llm_client.dart`：OpenAI 兼容多模态客户端（支持局域网 Ollama / LM Studio 与 Google AI Studio），支持 `String.fromEnvironment('DEV_LLM_*')` 编译期预充本地测试配置；提供关键帧打标（支持 `AiClassificationMode` 与允许分类范围约束）、`generateTaxonomyTemplate`（AI 生成分类模板）、`parseSearchIntent` / `rerankSearchCandidates`（语义搜片）与 `recommendFromCandidates`（推荐选片），统一使用 `utf8.decode(response.bodyBytes)` 解析中文响应。
- `lib/core/ai/ai_video_search_service.dart`：混合自然语言搜片引擎（LLM 意图解析与近义词扩展 + 本地离线规则兜底 + 候选召回与语义重排）。
- `lib/core/ai/hybrid_recommend_service.dart`：混合推荐引擎（本地 0 Token 偏好/完播/新鲜度算分 + 24 小时本地持久化缓存 AI 推荐池及推荐理由）。
- `lib/core/metadata/`（`nfo_parser.dart`、`tmdb_scraper_client.dart`、`hybrid_metadata_service.dart`）：三级刮削流水线——优先兼容 Kodi/Emby/MDCx `.nfo` 与本地海报，其次可选 TMDB 在线刮削，最后回退多模态 AI 识片。

### 2.5 媒体源、内置浏览器、缩略图与 Android 原生桥 (`lib/core/sources/`, `lib/core/browser/`, `lib/core/thumbnails/`, `android/.../MainActivity.kt`)
- `media_source.dart` / `local_folder_source.dart` / `local_media_watcher.dart`（`_io.dart` / `_web.dart`） / `smb_media_source.dart` / `smb_stream_proxy.dart`：支持全机默认媒体库（`mediastore://all`）、自定义本地文件夹、已锁定 `.nomedia` 目录直读扫描、Android `MediaStore ContentObserver` + `FileObserver` 实时变动通知与纯 Dart SMB v2/v3 流式代理。
- `remote/`：`webdav_media_source.dart`（WebDAV 源，默认 16 层递归深扫 / 20000 项上限 / 子目录容错 / 单遍 XML 实体反转义 `decodeXmlEntities` 兼容 OpenList 含 `&`、`'` 路径）与 `remote_feed_source.dart`（M3U/M3U8/JSON 订阅源）。
- `lib/core/browser/`：
  - `adblock_filter.dart` / `userscript_manager.dart` / `video_sniffer.dart`：广告域拦截与 CSS 隐藏、Via 用户脚本解析与匹配、JS Hook + 资源监听视频嗅探（自动探测并合并去重 HLS Master/Media 主子 `.m3u8`、解析时长与预估大小、支持下载前自定义文件名与清晰度切换）。
  - `browser_storage.dart` / `browser_persistence.dart`（`_io.dart` / `_web.dart`）：书签（支持 `folder` 分组字段及 Chrome Netscape HTML `<H3>` 文件夹层级导入/导出）、历史记录与最近访问 URL（`browser_last_url_v1`）持久化。
  - `hls_downloader.dart` / `local_video_downloader.dart` / `download_foreground_bridge.dart`（`_io.dart` / `_web.dart`）：支持 `.mp4`（支持 `Accept-Ranges` 且 ≥ 2 MB 时自动多线程分段并发 + 每段断点续传）及 `.m3u8`（6 并发分片池 `HlsConcurrentDownloader`、Master Playlist、`AES-128-CBC`、`#EXT-X-MAP` 含 `BYTERANGE` 的 fMP4 初始化分片、任意分片集合级断点续传、分段进度可视化 `segmentProgress`、容器自动识别 `.mp4`/`.ts`）下载并写入系统公共 `Movies/AIxPlayer`；未完成分片持久化至 `ApplicationSupportDirectory/downloads/`。
- `MainActivity.kt` & `DownloadForegroundService.kt`：Android 权限申请（含 `POST_NOTIFICATIONS`、`MANAGE_EXTERNAL_STORAGE` 一次性跳转授权）、`EventChannel('dev.aixplayer.app/local_media_events')` 实时媒体/电报目录监听、窗口亮度控制、`.nomedia` 文件夹隐藏与恢复、`dataSync` 前台服务与 `WakeLock`/`WifiLock` 后台下载保活、MediaStore 扫描、硬件缩略图提取（兼容 `.trashed-`）、`saveVideoToMovies`、Android 11+ Scoped Storage 回收站/删除确认，以及无线投屏设置跳转。
- `thumbnail_service_io.dart` / `thumbnail_service_web.dart` + `local_thumbnail_image.dart`：`.nomedia` 隔离目录默认 1 GB（可选 500 MB/1 GB/2 GB/5 GB，`ThumbnailCacheMaxSize`）LRU 缩略图缓存（文件名为 `sha256(itemId).jpg`），提供 `deleteThumbnail` / `deleteThumbnails` 在删除视频或清理失效记录时同步删除封面缓存并取消排队任务。支持优先读取 NAS 现成预览图（`remote_thumbnail_matcher.dart`：扫描 SMB/WebDAV/NFS 时匹配同目录同名图及 `预览/.thumbnails/thumbs/thumbnails` 子目录，`aix-remote-thumb://` 前缀存入 `thumbnailPath`，3 并发 + 100ms 防抖拉取，Android 原生 `resizeImageToJpeg` 压缩至 480px）。
- `local_file_probe.dart`（`_io.dart` / `_web.dart`）：`probeLocalFileExists(uri)` 三态探测——仅对明确的本地文件路径（`/...`、`C:\...`、`file://`）返回 `true`/`false`，对 `content://`、`http(s)://`、`smb://`、`mock://` 或权限异常一律返回 `null`（视为未知，绝不据此删除）。

### 2.6 四大核心业务模块 (`lib/features/`)
1. **刷片流与页内独立播放器 (`lib/features/feed/`)**：
   - `feed_controller.dart`：`FeedPlaybackMode`（顺序、列表循环、单片循环、无重复随机、**智能推荐**）、`filterItemsForFeedSource` 按 `FeedSourceMode` + `feedSelectedSourceIds` + **精确文件夹前缀 `feedSelectedFolderPrefixes`（`sourceId::folderRelPath`，含子目录）** 过滤刷片流；`syncLocalMediaIncremental` 轻量增量本地同步，并自动清理物理文件已被外部删除的本地脏记录（`LocalSyncResult.removedCount`）；`deleteItemRecords(ids)` 统一删除 DB 记录 + 封面缓存 + 刷片队列；`pruneMissingLocalItems(sourceId:)` 供手动重扫本地源时清理失效记录。
   - `widgets/feed_source_picker_sheet.dart`：设置页与刷片长按弹窗共用的「刷片内容来源」底部弹窗；`buildFolderTree` 将扁平路径构建为**可折叠多级树**（自动补全中间目录、汇总子树视频数），`resolveFolderCheckState` / `toggleFolderNodeSelection` 实现**三态多选**（勾父覆盖子并合并冗余键、部分子选父显示半选、勾父后取消某子自动保留兄弟分支），支持全部展开/收起与恢复全部文件夹。
   - 首次进入刷片弹出来源提示（`确认` / `不再提示`，持久化 `feedIntroDismissed`）；测试中构造 `AppPreferences` 需传 `feedIntroDismissed: true` 避免弹窗遮挡。
   - `standalone_player_page.dart`：独立全屏页内播放器，供资源库、浏览器、下载任务页直接 `Navigator.push` 播放并留在当前 Tab，不切回 Tab 0、不覆盖刷片队列。
   - `feed_page.dart`：竖屏经典模式定时自动隐藏控件（默认 3s，已移除竖屏左上角库返回胶囊）；横屏模式禁用上下滑切视频、退出全屏精简为纯图标、单击暂停模式下暂停自动展示进度条与控制栏；全模式底部进度条 `_FeedProgressScrubber` 采用**苹果风格无圆点粗胶囊条**（`12px` 轨道 / 拖动 `16px` / `52px` 触控热区）；长按弹窗点击 AI 打标前校验配置并在未配置时弹出直达设置页引导。
   - `widgets/swipe_gesture_overlay.dart`：长按左/右边缘自动清屏（隐藏标题、元信息、收藏、粗进度条与底部 4 Tab 导航栏），同侧弹出 **5 档竖向倍速条**（`2x / 1.5x / 1.25x / 1x / 0.75x`，支持在「设置 → 手势设置」中切换 `EdgeSpeedBarStyle.tiered` 分档竖条[默认] / `EdgeSpeedBarStyle.capsule` 苹果粗胶囊条），底部纯黑区域显示抖音风 `2px` 细进度条 + 无边框提示（`上下滑选档 · 松手生效 Xx`）；**松手直接保持当前选中档位**（无下滑锁定手势冲突，每次长按从当前倍速起步，原地不滑松手保持不变，滑到 `1x` 松手恢复原速）；松手后倍速条保留 **1 秒自动消失**，速度变化时顶部短暂提示 `1.8 秒` 后自动消失；暂停时中央 `▶` 按钮在任意手势模式下单击直接恢复播放。
   - `widgets/playback_options_sheet.dart`：支持**顶部往下长滑收起**、**刷片内容来源入口（位于「管理标签」上方，仅 `FeedPage` 传入回调）**、**视频详情弹窗**、**苹果风格 `AppleCapsuleSlider` 无圆点粗胶囊亮度滑块（36px 高）**、**0%~200% 软件音量增益粗胶囊滑块（含 100% 刻度线）**、倍速、画面比例、播放模式、自动连播、标签管理、AI 识片/刮削、**临时缓存与永久下载到相册**、投屏、后台听视频与清屏。
   - `widgets/tag_editor_sheet.dart` / `widgets/favorite_icon_widget.dart`。
2. **资源库 (`lib/features/library/`, `resource_hub_page.dart`, `LibraryScope.local` / `LibraryScope.network`)**：
   - `resource_hub_page.dart`：将「本地库」与「网络库」合并为统一的「资源库」Tab，内部分库切换展示，并通过 `MediaQuery.removePadding(removeTop: true)` 消除与内层 `SliverAppBar` 的重复状态栏留白。
   - `library_page.dart`：支持 **下拉刷新（`RefreshIndicator`）** 与静默实时更新、顶部**居中胶囊搜索栏**、4 种视图布局、两级分组筛选、批量多选（返回键先退出多选）、点击视频留在当前 Tab 页内播放；本地文件夹菜单**始终保留「锁定隐藏（仅本 App 可见）」入口**，未激活 Pro 时右侧显示 `PRO` 徽章并点击弹出 Pro 引导弹窗（已隐藏的文件夹在免费版仍允许「取消隐藏」防锁死）。
   - `ai_search_sheet.dart` / `tag_category_manager_page.dart` / `cache_tasks_page.dart`（含分段并发下载进度条 `SegmentedDownloadProgressBar` 与实时网速）/ `widgets/cold_cleanup_sheet.dart` / `widgets/folder_browser_view.dart` / `widgets/poster_placeholder_cover.dart` / `widgets/add_source_dialog.dart`。
3. **内置嗅探浏览器 (`lib/features/browser/in_app_browser_page.dart`)**：
   - Via 风格布局与菜单、书签分组、网页视频自适应横竖屏全屏、HLS 主/子 m3u8 智能去重与时长/大小探测、下载前重命名、分段并发下载进度条与页内独立播放；免费版触发「今日下载次数已用完」弹窗提供 `输入激活码` 与 `查看 Pro 权益` 引导按钮。
4. **设置、统计与体验配置 (`lib/features/settings/`, `lib/core/theme/`, `lib/core/l10n/`, `lib/core/privacy/`)**：
   - `settings_page.dart`：**10 套精选主题**（原 5 套 + Catppuccin Mocha / Tokyo Night / Nord Frost / Rosé Pine Dawn / Everforest Dark）、100 国语言、高级功能（**刷片内容来源**、**默认启动页面**、**进入刷片自动播放**、删除策略、网络缓存设置、网络订阅源、手势与竖屏自动隐藏延时、画面比例、收藏图标样式）、观影统计报告与 AI 配置。
   - `viewing_stats_page.dart`（AppBar 标题须保持 `观影偏好与统计报告`，测试依赖）：Hero 卡、双色容量占比条、`最常重温 / 耗时最长 / 近期观看` 可点击排行（点开 `StandaloneVideoPlayerPage`）；支持 `全部 / 日 / 周 / 月 / 年` `SegmentedButton<StatsPeriod>` + `< 时间窗 >` 前后翻页 + `高级筛选`（昨天 / 近 7 天 / 近 30 天 / 上个月 / 去年 + `showDateRangePicker` 自定义区间）。
   - `pro_purchase_page.dart`：Pro 购买说明页（6 项 Pro 权益、5 档早鸟价格、QQ 群复制引导）；`pro_features.dart` 中 `_ProActivationDialog` 含琥珀色提示框与**通栏 `OutlinedButton` 引导按钮**（`购买激活码 · 查看 Pro 权益与价格`，带皇冠图标与右侧箭头），`showProFeatureDialog` 含 `购买激活码` 按钮。
   - `network_cache_settings_page.dart` / `gesture_settings_page.dart`（含 `EdgeSpeedBarStyle` 长按侧边倍速条样式选择，已移除冗余的固定「长按倍速档位」配置）/ `video_fit_settings_page.dart` / `favorite_icon_settings_page.dart`。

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
- **构建 Android Debug APK**（加 `--target-platform android-arm64` 仅编译主流真机 ABI 以提速）：
  ```powershell
  flutter build apk --debug --no-pub --target-platform android-arm64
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
- **发版触发流程**：`.github/workflows/build-apk.yml` 监听 `v*` 与 `android-v-*` 标签推送及 `workflow_dispatch` 手动触发，依次执行 `flutter pub get`（含 `~/.pub-cache` 缓存）→ AGP 9 插件 ProGuard 兼容修补 → 按需 `build_runner`（提交含 `[codegen]` 或手动勾选时）→ `flutter analyze` → 按需 `flutter test --no-pub --concurrency=4`（提交含 `[full-test]` 或手动勾选时）→ `flutter build apk --release --split-per-abi --target-platform android-arm64 --no-pub`（保留 `2000 + N` `versionCode` 偏移兼容覆盖升级），提取 `arm64-v8a` APK 并附带 SHA-256 自动发布到 GitHub Releases 与蒲公英。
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
12. **旧版 Kotlin 插件 JVM 目标版本对齐**
    - 部分第三方旧版 Android 插件默认以 `1.8` 编译 Kotlin，而 AGP 9 默认 `JavaCompile` 为 `11`。已在 `android/build.gradle.kts` 的 `subprojects` 中通过 `afterEvaluate` 将其 `kotlinOptions.jvmTarget` 对齐至 `"11"`，新增旧版 Kotlin 插件时需沿用此方式。
13. **网络库非 SMB 源过滤与 `file_picker` v13 契约**
    - `LibraryScope.network` 查询媒体库与标签时不能写死 `MediaSourceType.smb`，必须覆盖所有 `isNetworkSource`（含 `webdav`、`remoteFeed`）。
    - `file_picker` ^13.6.1 的 `FilePicker.pickFiles(...)` 返回 `List<PlatformFile>` 且无 `withData`/`bytes` 字段，读取文件内容统一使用 `await picked.xFile.readAsBytes()`。
14. **HLS fMP4（`#EXT-X-MAP`）与容器识别**
    - 部分站点 `.m3u8` 使用 fMP4（`#EXT-X-MAP` + `.m4s` 分片）而非 MPEG-TS；`HlsSegmentStream` 必须解析 `#EXT-X-MAP`（含 `BYTERANGE`）并在首片前拼接 `ftyp`/`moov` 初始化分片，且对 MP4 box（`ftyp`/`styp`/`moov`/`moof` 等）跳过 `0x47` TS 同步头剥离、以 `.mp4`（`video/mp4`）写入 `MediaStore`，否则播放器无法解码。
15. **新增跨平台桥接文件的 Web 兼容**
    - `browser_persistence.dart`、`local_video_downloader.dart` 与 `download_foreground_bridge.dart` 均采用 `_io.dart` / `_web.dart` 条件导入，切勿在 `lib/features/*` 直接引入 `dart:io`。
16. **`IndexedStack` 内多 Tab 的 `PopScope` 隔离**
    - Flutter 中同一 `ModalRoute` 下所有已挂载的 `PopScope.onPopInvokedWithResult` 在返回事件时都会被触发（即便某个子 Tab 的 `canPop == true`）。`IndexedStack` 内的 Tab 页面若使用 `PopScope`，务必在当前 Tab 未激活时将 `onPopInvokedWithResult` 设为 `null`（已在 `FeedPage` Tab 0、`LibraryPage` Tab 1 与 `InAppBrowserPage` Tab 2 中统一通过 `navigationTabProvider` 隔离），避免后台 Tab 误响应返回操作。
17. **AGP 9 插件 `proguard-android.txt` 兼容性与 Release R8 约定**
    - `flutter_inappwebview_android` 1.1.3 原包仍引用 AGP 9 已移除的 `getDefaultProguardFile('proguard-android.txt')`。CI 在 `flutter pub get` 后会自动将 `PUB_CACHE` 中的插件 `build.gradle*` 替换为 `proguard-android-optimize.txt`，本地如清理过 `.pub-cache` 也需留意保持该兼容。
    - `android/app/build.gradle.kts` 中 `release` 构建类型显式设置 `isMinifyEnabled = false` 与 `isShrinkResources = false`，防止 R8 裁剪 `media_kit` / `jni` / `flutter_inappwebview` 反射桥接类（Dart 代码仍为完整 Release AOT 原生编译）。
18. **新克隆仓库首次构建前必须生成 `GeneratedPluginRegistrant.java`**
    - `android/.gitignore` 忽略了 `GeneratedPluginRegistrant.java`。在新克隆或清理过的仓库首次执行 `flutter build apk` 前，必须先运行一次 `flutter pub get` 确认 `android/app/src/main/java/io/flutter/plugins/GeneratedPluginRegistrant.java` 已生成，切勿直接带 `--no-pub` 构建，否则 APK 运行时会报 `ClassNotFoundException: io.flutter.plugins.GeneratedPluginRegistrant` 并卡死在 Logo 启动页。
19. **隐藏 `.nomedia` 文件夹严禁调用 `contentResolver.delete(MediaStore.Video.Media.EXTERNAL_CONTENT_URI, ...)`**
    - Android 11+ 在已获 `MANAGE_EXTERNAL_STORAGE` 权限时，对 `MediaStore.Video.Media` 调用 `contentResolver.delete` 会连带删除磁盘上的原物理视频文件！正确做法是仅写入 `.nomedia` 空文件并调用 `MediaScannerConnection.scanFile` 让系统扫描器安全隐藏索引而不动原文件。
20. **删除视频必须同步清理封面缓存与脏记录，且清理判断必须保守**
    - 永久删除 / 批量删除 / 清空待清理箱后，统一走 `FeedController.deleteItemRecords` 或 `thumbnailServiceProvider.deleteThumbnails`，不要只调 `repo.removeItem`，否则会残留封面并导致点开播放失败。
    - 自动清理失效记录只能在 `probeLocalFileExists == false` 时执行；某个本地源 `scanMedia()` 抛异常时必须跳过该源的清理（`failedSourceIds`），防止权限暂失或瞬时错误误删整库。网络源（SMB/WebDAV/订阅）一律不做存在性清理。
    - `deletePermanently` 返回 `false` 但文件确已不存在时，应直接清理残留记录并提示「文件已不存在，已清理残留记录」，而不是报错卡死。
21. **README 排版约定**
    - 徽章必须写成同一行内联 HTML `<a><img/></a>`，不要用多行 Markdown 徽章（IDE 预览图片未加载时会竖排大片留白）；用户明确不喜欢大量加粗，正文与卡片避免 `**`/`<b>`。
    - shields 静态徽章文字中的半角 `?` 必须编码为 `%3F`（中文可用全角 `？`），否则会被当作查询参数截断。
    - 中文 README 不写价格、不放邮箱；联系方式**只保留 QQ 群 `1080525648`**（严禁在任何代码或文档中写入作者邮箱）。修改 `README.md` 时同步修改 `README_EN.md`。
22. **Windows 终端 Git 推送/拉取超时（代理未传给 Git）**
    - 浏览器能打开 GitHub 但终端 `git push` / `git ls-remote` 报 `Connection was reset` 或 `Failed to connect to github.com port 443` 时，通常是因为终端没有继承 Windows 系统代理（当前常见为 `127.0.0.1:9674`）。
    - **不要修改 `git config --global`**；先读取系统代理，再用 `-c http.proxy` / `-c https.proxy` 临时指定代理执行 Git 命令：
      ```powershell
      $proxy = (Get-ItemProperty 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Internet Settings').ProxyServer
      if ($proxy) { git -c http.proxy="http://$proxy" -c https.proxy="http://$proxy" push origin main }
      ```

---

## 5. Pro 商业化与发码约定 (Pro Monetization)

- **门控**：所有 Pro 能力统一读取 `proEntitlementProvider`（`lib/core/config/pro_features.dart`）；Debug 包默认全开，公开 Release 免费版关闭：锁定文件夹、AI 套件、7 套精选主题、自定义收藏图标、瘦身查重、观影统计报告，嗅探下载每日限 3 次（`FREE_DAILY_DOWNLOAD_LIMIT`，计数持久化在 `daily_download_date` / `daily_download_count`）。
- **离线激活码**：Ed25519 签名 `AIX-...`，公钥内置于 `lib/core/config/pro_license.dart`，私钥位于已忽略的 `.keys/aixplayer_ed25519_private.json`（严禁读出、打印或提交）。发码命令：
  ```powershell
  dart run tool/generate_license_key.dart --tier founder50 --prefix F --start 1 --count 50
  ```
- **早鸟永久买断价格（只写进 APK 内 `ProPurchasePage` / 激活弹窗，不写进 README）**：
  | 名次 | 价格 | 名称 |
  | :--- | :--- | :--- |
  | 1 ~ 50 | ¥4.9 | 首发特惠 |
  | 51 ~ 100 | ¥9.9 | 创世早鸟 |
  | 101 ~ 300 | ¥14.9 | 早鸟价 |
  | 301 ~ 500 | ¥19.9 | 抢先价 |
  | 501 起 | ¥24.9 | 正式价 |
- **购买渠道**：加入官方 QQ 群 `1080525648` 联系群主获取激活码（不使用爱发电等第三方平台）；App 内与 README 均只展示 QQ 群，不展示邮箱。

## 6. 工作流偏好 (Collaboration Preferences)

- 用户未显式输入 `/swarm` 时**不要启动 swarm**（token 消耗过大），优先单代理直接完成。
- 有真机连接时，改完代码必须走「`dart analyze` → 定向 `flutter test --no-pub --concurrency=1` → 构建安装 Debug APK → 启动校验 `mCurrentFocus` / `logcat`」闭环。
- **未经用户在真机确认，不要提交 / 推送 / 发版**；用户确认后再 `git commit` + `git push`。
