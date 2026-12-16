# AIxPlayer — 架构设计文档

开源、离线优先、跨平台（Android / iOS / 平板 / Chrome 预览）的本地与局域网 NAS 短视频滑动播放器。

## 目录结构

```text
lib/
├── app.dart                                   # 应用根组件、隐私锁/后台遮罩与手机/平板自适应导航壳
├── main.dart                                  # 入口（初始化 MediaKit 与 ProviderScope）
├── core/
│   ├── ai/
│   │   └── local_llm_client.dart              # Phase 2 BYOK OpenAI 兼容客户端（Ollama / LM Studio / vLLM）
│   ├── database/
│   │   ├── app_database.dart                  # Drift SQLite 数据库表定义与 DriftMediaStatsRepository
│   │   ├── app_database.g.dart                # build_runner 生成代码
│   │   └── database_connection.dart           # 跨平台 Drift 连接条件导入（IO / Web）
│   ├── layout/
│   │   └── responsive_layout.dart             # 手机 / 平板 / 桌面断点工具
│   ├── models/
│   │   ├── media_item.dart                    # 视频元数据、播放统计、待清理与 AI 标签模型
│   │   └── source_config.dart                 # 数据源配置模型（不含密码）
│   ├── player/
│   │   ├── media_kit_video_engine.dart        # MediaKit (libmpv) 生产播放引擎实现
│   │   ├── player_pool_controller.dart        # 3 实例滑动窗口预加载池（防 OOM）
│   │   └── video_engine.dart                  # 播放器抽象接口（支持测试注入 FakeVideoEngine）
│   ├── privacy/
│   │   ├── credential_vault.dart              # 基于 flutter_secure_storage 的 SMB 密码 / PIN / AI Key 加密存储
│   │   ├── privacy_curtain.dart               # 切后台自动模糊遮罩 + 应用解锁层
│   │   └── privacy_guard.dart                 # Android FLAG_SECURE 通道与生物识别/PIN 认证服务
│   ├── sources/
│   │   ├── media_source.dart                  # 数据源抽象接口（扫描、流解析、待清理箱、永久删除）
│   │   ├── source_factory.dart                # 条件导出（IO vs Web）
│   │   ├── native/
│   │   │   ├── local_folder_source.dart       # 本地目录扫描与 .swipe_trash 管理
│   │   │   ├── random_access_byte_source.dart # 随机字节读取抽象（解耦 SMB 与 HTTP 代理测试）
│   │   │   ├── smb_media_source.dart          # 基于 smb_connect 的 SMB v2/v3 数据源
│   │   │   ├── smb_stream_proxy.dart          # 127.0.0.1 Token 校验 HTTP Range (200/206/416) 代理
│   │   │   └── webdav_source_stub.dart        # v1.1 WebDAV 扩展桩
│   │   └── web/
│   │       └── mock_web_source.dart           # Chrome 预览内置模拟数据源
│   ├── storage/
│   │   ├── in_memory_media_stats_repository.dart # 内存仓储（Web 预览与纯逻辑测试）
│   │   └── media_stats_repository.dart        # 播放统计、搜索排序与冷数据查询抽象接口
│   └── thumbnails/
│       └── thumbnail_service.dart             # 单并发 LIFO 懒加载缩略图 + .nomedia + 500MB LRU
└── features/
    ├── feed/                                  # 抖音式垂直刷片流、队列模式、手势层与操作栏
    ├── library/                               # 响应式瀑布流媒体库、数据源管理弹窗、硬盘瘦身助手
    └── settings/                              # 播放清理设置、防社死隐私锁配置、本地大模型配置
```

## 跨平台隔离策略

所有依赖 `dart:io`、`dart:ffi` 或 `smb_connect` 的原生能力全部通过 `if (dart.library.js_interop)` 条件导入隔离，确保：
1. Android / iOS / 桌面端运行完整原生本地文件扫描、SMB v2/v3 直连与 `127.0.0.1` HTTP Range 代理；
2. Web 端（Chrome）可零错误编译与热重载预览全部响应式布局、手势与交互流程；
3. Windows 本机 `flutter test` 通过 `winsqlite3.dll` 跑通真实 Drift SQLite 内存测试，并通过 `FakeVideoEngine` 验证 3 实例池与手势层。
