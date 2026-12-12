# AGENTS.md — `swipe_nas_player` 项目开发与上下文指引

> 本文档用于在新的对话中快速恢复 `swipe_nas_player` 的完整架构、已实现功能、本地构建/调试环境及关键踩坑约束。

---

## 1. 项目概览 (Project Overview)

- **项目名称**：`swipe_nas_player` —— 跨平台 Flutter 本地与局域网 NAS（SMB）短视频刷片播放器（支持 Android、iOS/iPadOS、Desktop 及 Web 预览）。
- **本地路径**：仓库根目录（`<repo_root>`）
- **GitHub 远端**：`https://github.com/youppos/swipe_nas_player.git`（主分支 `main`，基准提交 `9635fa7`）
- **真机调试设备**：Android 真机（如 Android 16 / SDK 36，运行 `adb devices` 获取 `<device_id>`）

---

## 2. 整体架构与目录映射 (Architecture & Directory Map)

### 2.1 应用入口与状态管理
- `lib/main.dart` / `lib/app.dart`：应用启动、响应式根布局与主题/多语言注入。
- `lib/core/providers/app_providers.dart`：基于 Riverpod 管理全局状态，负责持久化 `themePreset`、`localeCode`、`autoPlayNext`、SMB 凭据、PIN 哈希与 BYOK LLM API Key。
- `lib/core/layout/responsive_layout.dart`：自适应布局（手机端底部导航栏，平板/桌面端侧边 `NavigationRail`）。

### 2.2 播放内核与旋转校正 (`lib/core/player/`)
- `video_engine.dart` / `media_kit_video_engine.dart`：
  - 将 `media_kit`（`libmpv`）封装在 `VideoPlayerHandle` 与 `VideoEngine` 抽象接口之后。
  - 提供 `resolveOrientedVideoSize({rawWidth, rawHeight, rotate})`：当 `VideoParams.rotate` 为 `90°` 或 `270°` 时交换宽高（并配合 `VideoController.rect` 兜底），防止竖屏拍摄视频被误判为横屏。
- `player_pool_controller.dart`：
  - 滑动窗口 3 槽位解码器池（`[index - 1, index, index + 1]`，严格保证活跃实例数 `<= 3`）。
  - 通过 `stop()` + `open()` 复用槽位，并对 `index + 1` 执行静音预加载。

### 2.3 数据模型与持久化 (`lib/core/models/`, `lib/core/database/`, `lib/core/storage/`)
- `lib/core/models/media_item.dart`：
  - 核心实体 `MediaItem`，包含 `playCount`、`lastPlayedAt`、`lastPositionMs`、`completionRate`、`isFavorite`、`isDisliked`、`isTrashed`、`aiSummary`、`tags`、`thumbnailPath`。
  - 定义多标签匹配枚举 `TagMatchMode { any, all }`。
- `lib/core/models/source_config.dart`：本地目录、全机媒体库及 SMB 数据源配置模型。
- `lib/core/database/app_database.dart` / `app_database.g.dart`：
  - Drift SQLite 数据库，当前 **`schemaVersion = 2`**，内置无损迁移策略（`from < 2` 时执行 `m.addColumn(mediaItems, mediaItems.isDisliked)`）。
  - 通过 `lib/core/database/database_factory.dart`（`_io.dart` / `_web.dart`）条件导出区分 Native 与 Web 端。
- `lib/core/storage/media_stats_repository.dart` / `in_memory_media_stats_repository.dart`：
  - 分别提供 `DriftMediaStatsRepository`（原生端）与 `InMemoryMediaStatsRepository`（Web/单元测试）。
  - `upsertDiscoveredItems`：增量同步扫描到的媒体，保留用户播放统计、收藏、不感兴趣、待清理与标签。
  - `setDisliked`、`updateTags`、`getAllTags`；`queryLibrary` 支持按 `sourceId`、排序、收藏/不感兴趣/待清理筛选、多标签筛选（`filterTags` + `TagMatchMode.any/all`）及关键词搜索；`findColdItems` 支持冷门大文件筛选。

### 2.4 媒体源、缩略图与 Android 原生桥 (`lib/core/sources/`, `lib/core/thumbnails/`, `android/.../MainActivity.kt`)
- `lib/core/sources/media_source.dart`：
  - 定义 `MediaSource` 接口、`SequentialBatchTrash` mixin 与 `MediaTrashCancelledException`。
  - 支持单条及批量操作：`moveManyToTrash`、`restoreManyFromTrash`、`deleteManyPermanently`。
- `lib/core/sources/native/local_folder_source.dart` + `local_media_bridge.dart` + `MainActivity.kt`：
  - 通过 `MethodChannel('dev.openswipe.swipe_nas_player/local_media')` 与 Android 原生通信：
    - `requestVideoPermission`：申请 `READ_MEDIA_VIDEO` / `READ_MEDIA_VISUAL_USER_SELECTED` / `READ_EXTERNAL_STORAGE`。
    - `queryMediaStoreVideos`：支持全机默认媒体库扫描（`mediastore://all`）与指定目录扫描，兼容 SAF URI 解析。
    - `extractLocalThumbnail`：API 29+ 使用 `ThumbnailUtils.createVideoThumbnail`，辅以 `MediaMetadataRetriever` 兜底，并兼容 `.trashed-` 前缀 MediaStore 文件查找。
    - `trashMediaItems` / `deleteMediaItems`：适配 Android 11+ Scoped Storage（`MediaStore.createTrashRequest` / `MediaStore.createDeleteRequest`）；返回 `true`（确认）、`false`（用户取消，Dart 层抛出 `MediaTrashCancelledException`）或 `null`（Android < 11 或非 MediaStore 路径，回退 `File.rename` / `File.delete`）。
    - `openCastSettings`：通过条件导入 `lib/core/sources/system_cast_bridge.dart` 跳转系统无线投屏设置。
- `lib/core/sources/native/smb_media_source.dart` + `smb_stream_proxy.dart`：
  - 纯 Dart SMB v2/v3 客户端，配合本地回环 HTTP Range（`200` / `206` / `416`）流式代理，校验 session token。
- `lib/core/thumbnails/thumbnail_service_io.dart` + 条件导入 `local_thumbnail_image.dart`：
  - 优先调用 Android 硬件缩略图提取，失败回退 `media_kit` 关键帧截图；缓存于 `.nomedia` 隔离目录，默认上限 500 MB LRU 淘汰。

### 2.5 三大业务模块 (`lib/features/`)
- **刷片流 (`lib/features/feed/`)**：
  - `feed_controller.dart`：`FeedPlaybackMode`（`sequential` 顺序、`listLoop` 列表循环、`singleLoop` 单曲循环、`shuffleNoRepeat` 无重复随机、`smartRecommend` 智能推荐），默认队列自动排除 `isDisliked` 视频；提供 `setDisliked`、`updateItemTags`、`scanDefaultLocalMedia`。
  - `playback_view_tracker.dart`：有效浏览判定规则——单轮中**实际播放时长 `>= 5s` 或进度 `>= 30%`** 记为 1 次有效浏览（暂停不计时，每轮最多计 1 次，循环重播后重置）。
  - `widgets/swipe_gesture_overlay.dart`：单击播放/暂停、双击红心收藏动效、水平拖动快进/快退 HUD、双指缩放（`InteractiveViewer`）、长按呼出播放配置弹窗。
  - `widgets/playback_options_sheet.dart`：深色圆角底部弹窗，集成「不感兴趣」、「管理标签」、「清理 / 移至待清理箱」、离散倍速（`0.75x ~ 3.0x`）、播放模式切换、**自动播放（`autoPlayNext`）开关**、投屏、听视频（后台仅音频）与清屏播放。
  - `widgets/tag_editor_sheet.dart`：支持空格/逗号/`#` 分割批量添加标签、移除已选标签与可滚动历史标签快捷选择（`maxHeight: 170`）。
  - `feed_page.dart`：纯心形收藏图标（无透明外圈）、左下角元数据与最多 5 个 `#tag`、仅真横屏视频（`width > height > 0`）在视频下方居中展示「全屏观看」按钮（`SystemChrome` + `PopScope` 控制横竖屏）、底部可交互进度条 `_FeedProgressScrubber`、播放结束按 `autoPlayNext` 自动切下一条（`singleLoop` 除外）、通过 `lib/core/ui/quick_snackbar.dart` 显式传入 `persist: false` 实现 1 秒自动消失的「不感兴趣」与「已移入待清理箱」撤销 SnackBar。
- **媒体库 (`lib/features/library/`)**：
  - `library_page.dart`：可折叠 `SliverAppBar`（`floating: true, snap: true`）与可展开搜索栏；顶部筛选区——第 1 行来源切换、第 2 行状态胶囊（`全部` | `收藏` | `不感兴趣` | `待清理箱`）+ 排序菜单，存在标签时单独渲染第 3 行标签筛选栏（左侧 `标签 ▾` 多选弹窗支持搜索与 `满足任一 / 同时包含` + 快捷清除，右侧横向可滚动 `#tag` 快捷胶囊）；支持单选/批量多选模式（右上角复选框、全选/取消全选、数量与体积统计、批量恢复/移入/彻底删除）。
  - `widgets/cold_cleanup_sheet.dart`：冷门大文件清理助手与转码清单导出。
  - `widgets/add_source_dialog.dart`：添加本地文件夹或 SMB NAS 数据源。
- **设置、主题、多语言与隐私 (`lib/features/settings/`, `lib/core/theme/`, `lib/core/l10n/`, `lib/core/privacy/`, `lib/core/ai/`)**：
  - `app_themes.dart`：5 套精选主题（`iosDark`、`iosLight`、`obsidianGold`、`auroraTeal`、`sakuraVelvet`）、`AppThemeTokens` 扩展、紧凑 `54dp` 毛玻璃 `FrostedBottomBarShell`（内部包裹 `NavigationBar`）。
  - `app_localizations.dart`：内置 100 个国家/地区语言并校验 `GlobalMaterialLocalizations` 与 `GlobalCupertinoLocalizations` 覆盖，默认 `'system'`（系统语言优先）。
  - `settings_page.dart`：Apple iOS inset-grouped 分组布局、主题可视化预览卡片、可搜索 100 语言选择器、删除策略单选、缩略图缓存统计与一键清空、隐私开关（`PrivacyCurtainWrapper`、`FLAG_SECURE`、PIN/生物识别锁）与本地 LLM（BYOK）配置。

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
- **单元测试与 Widget 测试**（10 个测试文件、共 31 条用例）：
  ```powershell
  flutter test --no-pub --concurrency=1
  ```
- **构建 Android Debug APK**：
  ```powershell
  flutter build apk --debug --no-pub
  ```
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
     adb -s <device_id> shell am start -n dev.openswipe.swipe_nas_player/.MainActivity
     Start-Sleep -Seconds 3
     adb -s <device_id> logcat -d -s flutter AndroidRuntime
     ```
  5. 若用户正在真机复现特定页面交互，可按需结合 `adb -s <device_id> logcat -d` 抓取实时报错堆栈定位并修复后重新安装验证。

---

## 4. 红线约束与已踩坑记录 (Constraints & Known Pitfalls)

1. **严禁修改全局 Git 配置 (`git config --global`)**
   - 本仓库已在 `.git/config` 本地配置 `user.name = youppos` 与 `user.email = 47168589+youppos@users.noreply.github.com`，切勿执行 `git config --global` 覆盖开发者的全局 Git 身份配置。
2. **保持 Web 构建兼容性**
   - 严禁在 `lib/features/*` 等跨平台 UI 文件中直接导入 `dart:io` 或 `lib/core/sources/native/*`。原生与 Web 差异能力必须通过条件导入桥接文件暴露（`local_thumbnail_image.dart`、`system_cast_bridge.dart`、`source_factory.dart`、`database_factory.dart`）。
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

---

## 5. 近期增量功能模块速查 (Recent Feature Modules)

- **分类与标签体系**：`lib/core/models/tag_category.dart`（两级分类模型、`AiClassificationMode` 策略、4 套内置模板、批量输入解析）+ `lib/features/library/tag_category_manager_page.dart`（「分类组 / 标签库」双 Tab、批量创建、AI 建模板、合并与清理）。
- **混合元数据刮削**：`lib/core/metadata/`（`nfo_parser.dart` 兼容 Kodi/Emby/MDCx `.nfo`、`tmdb_scraper_client.dart`、`hybrid_metadata_service.dart`）。
- **AI 语义搜片**：`lib/core/ai/ai_video_search_service.dart` + `lib/features/library/ai_search_sheet.dart`（自然语言意图解析 + 本地离线回退 + 跨库联合检索 + 命中理由 + 一键连播队列），集成于 `LibraryPage` 顶部居中全宽展开搜索栏。
- **混合推荐引擎**：`lib/core/ai/hybrid_recommend_service.dart`（本地 0 Token 偏好算分 + 24h 本地缓存 AI 推荐池），接入 `FeedController` (`FeedPlaybackMode.smartRecommend`) 并在 `FeedPage` 展示轻量推荐理由徽标。
- **观影统计与体验优化**：`lib/features/settings/viewing_stats_page.dart`（累计时长/完播率/分类标签偏好报告）；竖屏清屏单击优先暂停并唤醒控件；网络缓冲 ≥ 5s 或 ≥ 2 次提示预估流畅网速；`PlaybackOptionsSheet` 支持顶部下拉手势收起。
- **4 种媒体库布局与重复清理**：`LibraryBrowseMode`（`folder` / `grid2` / `grid3` / `list`）分库持久化；多选模式支持系统返回键先退出多选；`lib/core/storage/duplicate_video_finder.dart` + `ColdCleanupSheet`（「冷门大文件 / 重复视频」双 Tab、默认 0 预选、强制二次确认）。
