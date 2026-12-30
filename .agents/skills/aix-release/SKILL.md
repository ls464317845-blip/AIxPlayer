---
name: aix-release
description: >-
  Publish a new release for the AIxPlayer (aix_player) project across platforms
  (e.g. `/aix-release ios`, `/aix-release android`, `/aix-release macos`,
  `/aix-release windows`) using the unified tag format `<os>-v-<YYMMDD>-<N>`
  (such as `ios-v-261225-1`). Runs local verification, commits/pushes as
  `youppos`, creates & pushes the platform tag, triggers/monitors the matching
  GitHub Actions workflow every 5 minutes, and writes Chinese GitHub Release
  notes.
---

# AIxPlayer 多平台发版与发布说明流程

本技能规范 **AIxPlayer**（`dev.aixplayer.app`，仓库 `https://github.com/youppos/AIxPlayer.git`）从本地校验、提交推送、打规范化平台标签、触发云端编译到写入中文发布说明的完整闭环。

## 0. 平台路由与标签命名规范（必读）

### 0.1 触发参数路由
根据 `/aix-release` 后紧跟的平台参数选择对应发布流程：
- `/aix-release ios` → **iOS 发布**（标签前缀 `ios-`，工作流 `build-ios.yml`，未签名 IPA）
- `/aix-release android`（或未指定平台）→ **Android 发布**（标签前缀 `android-`，工作流 `build-apk.yml`，arm64-v8a APK）
- `/aix-release <other>`（如 `macos` / `windows` / `linux`）→ **对应平台发布**（标签前缀 `<other>-`，按相同规则打标并发布 Release；若有对应 CI 工作流则一并触发）

### 0.2 统一标签格式
所有新发布一律采用：

```text
<系统>-v-<YYMMDD>-<当日递增数字>
```

- 示例：`ios-v-261225-1`、`android-v-261225-1`、`macos-v-261225-1`、`windows-v-261225-1`
- 日期取本地当前日期 `YYMMDD`（如 2026-12-25 → `261225`）。
- 递增数字从 `1` 开始；创建标签前先查询远端当天同平台已有标签并取最大值 `+ 1`：
  ```powershell
  $prefix = "<os>-v-$(Get-Date -Format 'yyMMdd')-"
  $existing = git ls-remote --tags origin "refs/tags/${prefix}*" |
    ForEach-Object { ($_ -split "refs/tags/")[1] } |
    Where-Object { $_ -and $_ -notmatch '\^\{\}$' }
  $next = 1
  if ($existing) {
    $max = ($existing | ForEach-Object { [int]($_ -replace [regex]::Escape($prefix), '') } | Measure-Object -Maximum).Maximum
    $next = $max + 1
  }
  $tag = "$prefix$next"
  Write-Output "Next tag: $tag"
  ```

## 1. 红线约束（必须遵守）

- **Shell 语法**：Windows PowerShell 5.1 下严禁使用 `&&` / `||`，改用 `;` 并检查 `$LASTEXITCODE`。
- **隔离编译环境**：执行 `dart` / `flutter` / `adb` 前先加载 `. .\scripts\android_env.ps1`。
- **Windows Git 代理**：浏览器可访问 GitHub 但终端 `git ls-remote` / `git push` 超时或 `Connection was reset` 时，先从注册表动态读取系统代理并仅在单条命令用 `-c` 传递（**严禁**修改 `git config --global`）：
  ```powershell
  $proxy = (Get-ItemProperty 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Internet Settings').ProxyServer
  $gitArgs = @()
  if ($proxy) { $gitArgs = @('-c', "http.proxy=http://$proxy", '-c', "https.proxy=http://$proxy") }
  # 后续用 & git @gitArgs ls-remote ... / & git @gitArgs push ...
  ```
- **Git 提交身份**：本仓库始终使用本地身份 `user.name = youppos` 与 `user.email = 47168589+youppos@users.noreply.github.com`；提交前确认 `git config --local user.name` / `user.email` 正确（缺失时仅用 `git config --local` 补齐，**严禁**修改 `git config --global`）。
- **严禁**使用 `git add -A` / `git add .`，务必显式列出待提交文件；严禁提交：
  - 自动生成文件：`macos/Flutter/GeneratedPluginRegistrant.swift`、`windows/flutter/*`
  - 私有/发码/签名文件：`.keys/`、`.env.local`、`android/key.properties`、`*.jks`、`*.keystore`、`tool/generate_license_interactive.ps1`
- **发布说明红线**：不写价格、不写作者邮箱；如需联系方式只保留官方 QQ 群 `1080525648`。
- **异常停机条件**（停下向用户汇报，不要强推或擅自绕过）：
  - `git push` 被拒绝（non-fast-forward / 远端有新提交）
  - 远端已存在目标 tag 且指向其他提交
  - CI 失败原因属于签名 / GitHub Secrets / workflow 基础设施问题
  - 同一 CI 报错修复 3 次仍失败

---

## 1. 检查当前状态与版本号

```powershell
Select-String -Path pubspec.yaml -Pattern "^version:"
git tag --sort=-creatordate | Select-Object -First 5
git status -s
git log -n 5 --oneline
gh --version
```

确认：
- 待发版本号 `X.Y.Z+BUILD`（通常基于上一个版本递增 patch 或按用户指定版本）。
- 上一版本 tag 到当前 `HEAD` 之间的变更内容（用于步骤 7 编写发布说明）：
  ```powershell
  git log <prev_tag>..HEAD --oneline
  ```

---

## 2. 分级本地验证（默认快验，大改全量）

为兼顾发版效率与质量，按本次改动规模选择验证级别：

### 2.1 常规小改 / 单点修复 / 文案 UI 调整（默认）
仅执行静态分析与**受影响模块的定向测试**（通常 10~30s）：

```powershell
. .\scripts\android_env.ps1
dart analyze
if ($LASTEXITCODE -eq 0) { flutter test --no-pub --concurrency=1 <related_test_1.dart> <related_test_2.dart> }
```

### 2.2 大改造（执行全量单元测试）
仅当满足以下**任一条件**时，才在本地跑全量单元测试，并在发版提交信息中附加 `[full-test]` 以同步触发云端测试：
1. 修改了数据库表结构或迁移（`lib/core/database/app_database.dart`、`schemaVersion` 变更）；
2. 跨模块大重构（改动涉及 ≥ 3 个核心业务模块或 ≥ 20 个源文件）；
3. 升级了 Flutter/Dart SDK 或核心依赖（`pubspec.yaml` 依赖版本变更）；
4. 修改了 Pro 授权/加密签名、删除/回收站安全逻辑或 CI 工作流本身。

```powershell
. .\scripts\android_env.ps1
dart analyze
if ($LASTEXITCODE -eq 0) { flutter test --no-pub --concurrency=1 }
```

- 期望输出：`No issues found!` 且测试全部通过。
- **Windows 本地**务必保留 `--concurrency=1`，避免 Dart VM OOM；Linux 云端 CI 可用 `--concurrency=4`。
- 若遇到 `paging file is too small` 类瞬时内存报错，可重试一次。
- **本地真机调试构建提速**：仅安装到主流 `arm64-v8a` 真机时，可加 `--target-platform android-arm64`（例如 `flutter build apk --debug --no-pub --target-platform android-arm64`），并保持 Gradle daemon 复用、避免无意义执行 `flutter clean`。

---

## 3. 升版本号与同步文档

1. 更新 `pubspec.yaml` 中的 `version: X.Y.Z+BUILD`。
2. 同步更新 `AGENTS.md` 第 1 节中的 `当前版本 \`X.Y.Z+BUILD\``。
3. 如本次包含重要架构或默认行为变更，顺手在 `AGENTS.md` 对应小节补一句简短说明。

---

## 4. 明确列出文件并本地提交

先提交尚未提交的功能/修复改动（如已在前序步骤提交过则跳过），再单独提交版本升级：

```powershell
# 示例：仅 stage 本次改动文件
git add <file1> <file2> ...
if ($LASTEXITCODE -eq 0) { git commit -m "feat(<scope>): <summary>" }

# 独立发版提交
git add pubspec.yaml AGENTS.md
if ($LASTEXITCODE -eq 0) { git commit -m "chore(release): bump version to X.Y.Z+BUILD" }

git status -s
git log -n 3 --oneline
```

提交后确认 `git status -s` 中无意外漏提交或误提交文件。

---

## 5. 推送远端并打 `<os>-v-<YYMMDD>-<N>` Tag 触发编译

推送前先按第 0.2 节计算出当日递增标签 `$tag`（如 `ios-v-261225-1` 或 `android-v-261225-1`），并确认远端不存在同名 tag：

```powershell
$remoteTag = git ls-remote --tags origin "refs/tags/$tag"
if ($remoteTag) { Write-Output "REMOTE_TAG_EXISTS:$remoteTag"; exit 2 }
git push origin main
if ($LASTEXITCODE -eq 0) { git tag $tag; git push origin $tag }
```

按平台参数触发对应工作流：
- **iOS（`/aix-release ios`）**：
  ```powershell
  gh workflow run build-ios.yml --ref main
  Start-Sleep -Seconds 3
  gh run list --workflow build-ios.yml --limit 3 --json databaseId,headBranch,status,conclusion,createdAt,url
  ```
  - 产物为 `aix-player-ios-unsigned-ipa`（未签名 `.ipa` + `.sha256`）。
  - 编译成功后可下载到 `build/ios-ipa`，校验 SHA-256，并用 `gh release create $tag ... --latest=false`（或 `gh release upload`）挂载说明与产物。
- **Android（`/aix-release android`）**：
  - `.github/workflows/build-apk.yml` 已自动监听 `v*` 与 `android-v-*` 标签推送（也支持 `workflow_dispatch` 手动触发，并可按需勾选 `run_tests` / `run_build_runner`）。
  - 依次执行 `flutter pub get`（带 `~/.pub-cache` 缓存）→ AGP 9 插件 ProGuard 兼容修补 → 按需 `build_runner`（默认跳过；仅勾选 `run_build_runner` 或提交信息含 `[codegen]` 时执行）→ `flutter analyze` → 按需全量测试（默认跳过；仅勾选 `run_tests` 或提交信息含 `[full-test]` 时以 `--concurrency=4` 执行）→ `flutter build apk --release --split-per-abi --target-platform android-arm64 --no-pub --dart-define=RELEASE_TAG="${VERSION_LABEL}"`（**保留 `--split-per-abi`** 以维持 `2000 + N` `versionCode` 偏移兼容覆盖升级，同时跳过无用的 `armeabi-v7a` / `x86_64` 编译）→ 发布 GitHub Release → 自动同步上传 APK 至蒲公英（PGYER，固定下载页 `https://www.pgyer.com/aixplayer`）。
  - 注意：蒲公英上传步骤使用 `continue-on-error: true`（避免第三方抖动阻塞 GitHub Release），**且 `curl` 传 COS 签名参数时必须用 `--form-string` 防止 `;` 被截断**；CI 成功后务必检查日志里出现 `PGYER upload complete:` 而不能只看步骤绿勾。
  - 若需手动补传/验证蒲公英上传，可执行 `gh workflow run build-apk.yml --ref main`（`workflow_dispatch` 不会覆盖 GitHub Release）。
- **其他平台（`/aix-release <os>`）**：推送 `<os>-v-<YYMMDD>-<N>` tag 后创建对应 GitHub Release，如有匹配 CI 工作流则一并触发。

---

## 6. 每 5 分钟巡检 CI 编译状态

若用户要求等待/监控编译结果，使用 `schedule` 工具设置非 daemon 定时任务：

- `DurationSeconds`: `300`（单次 5 分钟，完成后未结束则续设）或 `CronExpression`: `"*/5 * * * *"`
- `Prompt`: `检查 AIxPlayer <tag> GitHub Actions 编译：gh run list --workflow <build-ios.yml|build-apk.yml> --limit 3；失败则用 gh run view <id> --log-failed 定位修复并重跑；成功则下载产物（如需要）、写入 Release 功能说明并取消本定时任务。`

每次触发执行：

```powershell
gh run list --workflow <build-ios.yml|build-apk.yml> --limit 3 --json databaseId,headBranch,status,conclusion,createdAt,url
```

- **`queued` / `in_progress`**：继续等待下一轮检查。
- **`failure`**：
  1. 拉取失败日志：`gh run view <databaseId> --log-failed`。
  2. 仅针对报错本身在本地修复，不要做无关重构。
  3. 重新通过步骤 2 的本地验证。
  4. 提交 `fix(ci): <原因与修复>` 并 `git push origin main`。
  5. 重新触发对应 workflow（若使用 tag 触发，先 `gh release delete $tag --yes` 再 `git tag -f $tag; git push -f origin $tag`）。
- **`success`**：
  - Android 发布还须核对蒲公英上传日志（`gh run view <databaseId> --log | Select-String -Pattern "PGYER upload complete|COS upload|RuntimeError"`），确认真正上传成功（而非被 `continue-on-error: true` 吞掉）。
  - 立即进入步骤 7，并使用 `manage_task`（`list` → `kill`）取消定时任务。

---

## 7. 创建/更新 GitHub Release 发布说明（CI 成功后执行）

> **注意**：若目标工作流会自动创建/覆盖 Release，**必须在 CI 最终 `success` 之后**再写入中文功能说明；若为手动触发的 `build-ios.yml` 等不会自动建 Release 的工作流，则使用 `gh release create $tag` 创建（建议非主平台使用 `--latest=false` 以免覆盖最新稳定版标记）。

1. 若 Release 已存在，先读取原始说明（**必须完整保留**产物文件名、SHA-256 与 `Full Changelog`）：
   ```powershell
   gh release view $tag --json url -q .url
   gh release view $tag --json body -q .body
   ```
2. 将中文功能说明 + 产物信息/SHA-256 写入临时文件（例如会话 scratch 目录下的 `release_notes_$tag.md`，UTF-8 编码）；Android 发布同时保留国内蒲公英下载页 `https://www.pgyer.com/aixplayer`：
   ```markdown
   ### ✨ 新功能与优化
   - **<功能标题>**：<简洁说明用户可感知的变化与入口路径>
   - **<修复/优化标题>**：<简洁说明修复或性能提升>

   ### 📥 安装包下载 (Android)
   - **国内快速下载（蒲公英）**：https://www.pgyer.com/aixplayer
   <产物文件名 / SHA-256 / Full Changelog>
   ```
3. 创建或更新并校验结果：
   ```powershell
   # 已存在 Release：
   gh release edit $tag --notes-file <path_to_release_notes.md>
   # 新建 Release（例如 iOS）：
   # gh release create $tag --title "AIxPlayer $tag" --notes-file <path_to_release_notes.md> --latest=false
   if ($LASTEXITCODE -eq 0) { gh release view $tag }
   ```

---

## 8. 最终汇报清单

向用户简洁汇报：
- 平台与本次标签 `<os>-v-<YYMMDD>-<N>`（以及功能/发版提交 hash，确认为 `youppos` 提交）
- 本地验证结果（`dart analyze` 与定向/全量 `flutter test` 通过数，并注明本次是否属于大改造）
- GitHub Actions 运行链接与结论（Android 须明确写明蒲公英上传日志是否出现 `PGYER upload complete:`，以及期间做过的修复）
- GitHub Release 链接（确认已包含新功能说明、蒲公英国内下载页链接、产物与 SHA-256）
- 定时巡检任务已取消（如开启过）
