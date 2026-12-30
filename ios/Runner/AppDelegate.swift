import AVFoundation
import CryptoKit
import Flutter
import Photos
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  private let migrationQueue = DispatchQueue(label: "dev.aixplayer.media-migration", qos: .userInitiated)
  private var localMediaChannel: FlutterMethodChannel?
  private var privacyChannel: FlutterMethodChannel?
  private var initialBrightness: CGFloat?
  private var secureScreenEnabled = false
  private var privacyOverlayView: UIVisualEffectView?

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    NotificationCenter.default.addObserver(
      self,
      selector: #selector(handleWillResignActive),
      name: UIApplication.willResignActiveNotification,
      object: nil
    )
    NotificationCenter.default.addObserver(
      self,
      selector: #selector(handleDidBecomeActive),
      name: UIApplication.didBecomeActiveNotification,
      object: nil
    )
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)

    let messenger = engineBridge.applicationRegistrar.messenger()

    let mediaChannel = FlutterMethodChannel(
      name: "dev.aixplayer.app/local_media",
      binaryMessenger: messenger
    )
    mediaChannel.setMethodCallHandler { [weak self] call, result in
      guard let self = self else {
        result(FlutterMethodNotImplemented)
        return
      }
      switch call.method {
      case "requestVideoPermission":
        self.handleRequestVideoPermission(result: result)
      case "queryMediaStoreVideos":
        self.migrationQueue.async {
          let items = self.queryPhotoLibraryVideos()
          DispatchQueue.main.async {
            result(items)
          }
        }
      case "resolvePhotoAssetUrl":
        let args = call.arguments as? [String: Any]
        let uri = (args?["uri"] as? String) ?? ""
        self.resolvePhotoAssetUrl(uri: uri, result: result)
      case "checkPhotoAssetStatus":
        let args = call.arguments as? [String: Any]
        let uri = (args?["uri"] as? String) ?? ""
        result(self.checkPhotoAssetStatus(uri: uri))
      case "saveVideoToPhotos":
        let args = call.arguments as? [String: Any]
        let tempPath = (args?["tempPath"] as? String) ?? ""
        self.saveVideoToPhotos(tempPath: tempPath, fileName: args?["fileName"] as? String ?? "", result: result)
      case "setFolderHiddenFromGallery":
        let args = call.arguments as? [String: Any]
        let folderPath = (args?["folderPath"] as? String) ?? ""
        let hidden = (args?["hidden"] as? Bool) ?? false
        self.migrationQueue.async {
          let response = self.setSandboxFolderHidden(folderPath: folderPath, hidden: hidden)
          DispatchQueue.main.async {
            result(response)
          }
        }
      case "scanHiddenFolderVideos":
        let args = call.arguments as? [String: Any]
        let folderPath = (args?["folderPath"] as? String) ?? ""
        DispatchQueue.global(qos: .userInitiated).async {
          let items = self.scanHiddenSandboxFolderVideos(folderPath: folderPath)
          DispatchQueue.main.async {
            result(items)
          }
        }
      case "movePrivateVideos":
        let args = call.arguments as? [String: Any]
        let uris = args?["uris"] as? [String] ?? []
        let restore = args?["restore"] as? Bool ?? false
        self.migrationQueue.async {
          do {
            let paths = try self.movePrivateVideos(uris, restore: restore)
            DispatchQueue.main.async { result(paths) }
          } catch {
            DispatchQueue.main.async {
              result(FlutterError(code: "MIGRATION", message: error.localizedDescription, details: nil))
            }
          }
        }
      case "extractLocalThumbnail":
        let args = call.arguments as? [String: Any]
        let videoPath = (args?["videoPath"] as? String) ?? ""
        let outputPath = (args?["outputPath"] as? String) ?? ""
        DispatchQueue.global(qos: .utility).async {
          let ok = self.extractThumbnail(videoPath: videoPath, outputPath: outputPath)
          DispatchQueue.main.async {
            result(ok)
          }
        }
      case "deleteMediaItems":
        let args = call.arguments as? [String: Any]
        let paths = (args?["paths"] as? [String]) ?? []
        self.deletePhotoAssets(paths: paths, result: result)
      case "getAppVersion":
        let info = Bundle.main.infoDictionary
        let version = (info?["CFBundleShortVersionString"] as? String) ?? ""
        let buildNumber = (info?["CFBundleVersion"] as? String) ?? ""
        result([
          "version": version,
          "buildNumber": buildNumber,
          "osVersion": "iOS \(UIDevice.current.systemVersion)",
          "deviceModel": UIDevice.current.model,
        ])
      case "getScreenBrightness":
        DispatchQueue.main.async {
          result(Double(UIScreen.main.brightness))
        }
      case "setScreenBrightness":
        let args = call.arguments as? [String: Any]
        let brightness = (args?["brightness"] as? NSNumber)?.doubleValue ?? -1.0
        DispatchQueue.main.async {
          if self.initialBrightness == nil {
            self.initialBrightness = UIScreen.main.brightness
          }
          if brightness < 0 {
            if let restored = self.initialBrightness {
              UIScreen.main.brightness = restored
            }
          } else {
            let clamped = max(0.0, min(1.0, brightness))
            UIScreen.main.brightness = CGFloat(clamped)
          }
          result(true)
        }
      default:
        result(FlutterMethodNotImplemented)
      }
    }
    self.localMediaChannel = mediaChannel

    let privChannel = FlutterMethodChannel(
      name: "dev.aixplayer.app/privacy",
      binaryMessenger: messenger
    )
    privChannel.setMethodCallHandler { [weak self] call, result in
      guard let self = self else {
        result(FlutterMethodNotImplemented)
        return
      }
      switch call.method {
      case "setSecureScreen":
        let args = call.arguments as? [String: Any]
        self.secureScreenEnabled = (args?["enabled"] as? Bool) ?? false
        if !self.secureScreenEnabled {
          DispatchQueue.main.async {
            self.removePrivacyOverlay()
          }
        }
        result(nil)
      default:
        result(FlutterMethodNotImplemented)
      }
    }
    self.privacyChannel = privChannel
  }

  private func handleRequestVideoPermission(result: @escaping FlutterResult) {
    let current = PHPhotoLibrary.authorizationStatus(for: .readWrite)
    if current == .authorized || current == .limited {
      result(true)
      return
    }
    if current == .denied || current == .restricted {
      result(false)
      return
    }
    PHPhotoLibrary.requestAuthorization(for: .readWrite) { status in
      DispatchQueue.main.async {
        result(status == .authorized || status == .limited)
      }
    }
  }

  private func queryPhotoLibraryVideos() -> [[String: Any]] {
    var items: [[String: Any]] = []
    if let root = privateMediaRootDirectory() {
      for name in ["私密相册", "私密下载"] {
        let folder = root.appendingPathComponent(name, isDirectory: true)
        let files = (try? FileManager.default.contentsOfDirectory(
          at: folder, includingPropertiesForKeys: [.fileSizeKey, .isRegularFileKey],
          options: [.skipsHiddenFiles])) ?? []
        for file in files {
          guard let values = try? file.resourceValues(forKeys: [.isRegularFileKey, .fileSizeKey, .isSymbolicLinkKey]),
                values.isRegularFile == true, values.isSymbolicLink != true else { continue }
          let identity = name == "私密相册" ? "相册" : name
          items.append(["uri": file.path, "relativePath": name + "/" + file.lastPathComponent,
                        "identityPath": identity + "/" + file.lastPathComponent,
                        "title": file.deletingPathExtension().lastPathComponent,
                        "sizeBytes": values.fileSize ?? 0])
        }
      }
    }
    // The app container prefix can change when an update is installed.
    let manifest = loadHiddenManifest()
    for entry in manifest {
      items.append(contentsOf: scanHiddenSandboxFolderVideos(folderPath: entry.privatePath, entries: manifest))
    }
    let status = PHPhotoLibrary.authorizationStatus(for: .readWrite)
    guard status == .authorized || status == .limited else {
      return items
    }
    let options = PHFetchOptions()
    options.sortDescriptors = [NSSortDescriptor(key: "creationDate", ascending: false)]
    let assets = PHAsset.fetchAssets(with: .video, options: options)
    items.reserveCapacity(items.count + assets.count)

    assets.enumerateObjects { asset, _, _ in
      let resources = PHAssetResource.assetResources(for: asset)
      let primary = resources.first(where: { $0.type == .video }) ?? resources.first
      let filename = primary?.originalFilename ?? "Video_\(asset.localIdentifier.prefix(8)).mp4"
      let title = (filename as NSString).deletingPathExtension
      let sizeBytes = (primary?.value(forKey: "fileSize") as? Int64) ?? 0
      let durationMs = Int(asset.duration * 1000.0)
      let date = asset.modificationDate ?? asset.creationDate ?? Date()
      let updatedAtMs = Int(date.timeIntervalSince1970 * 1000.0)

      items.append([
        "uri": "phasset://\(asset.localIdentifier)",
        "relativePath": "相册/" + filename,
        "title": title.isEmpty ? filename : title,
        "sizeBytes": sizeBytes,
        "durationMs": durationMs,
        "updatedAtMs": updatedAtMs,
      ])
    }
    return items
  }

  private func migrationError(_ text: String) -> NSError {
    NSError(domain: "AIxPlayer.Media", code: 1, userInfo: [NSLocalizedDescriptionKey: text])
  }

  // Run on migrationQueue. Stream even iCloud-only originals without buffering a whole video.
  private func writeVerified(_ resource: PHAssetResource, to file: URL) throws {
    let options = PHAssetResourceRequestOptions()
    options.isNetworkAccessAllowed = true
    let done = DispatchSemaphore(value: 0)
    var failure: Error?
    var hash = SHA256()
    guard FileManager.default.createFile(atPath: file.path, contents: nil) else {
      throw migrationError("无法创建私密文件")
    }
    let writer = try FileHandle(forWritingTo: file)
    PHAssetResourceManager.default().requestData(for: resource, options: options, dataReceivedHandler: { chunk in
      guard failure == nil else { return }
      do {
        try writer.write(contentsOf: chunk)
        hash.update(data: chunk)
      } catch { failure = error }
    }, completionHandler: { error in
      if let error = error { failure = error }
      done.signal()
    })
    done.wait()
    try writer.synchronize()
    try writer.close()
    if let error = failure { throw error }
    let reader = try FileHandle(forReadingFrom: file)
    defer { try? reader.close() }
    var check = SHA256()
    while let data = try reader.read(upToCount: 1024 * 1024), !data.isEmpty {
      check.update(data: data)
    }
    let video = AVURLAsset(url: file)
    guard hash.finalize() == check.finalize(), video.isPlayable,
          !video.tracks(withMediaType: .video).isEmpty else {
      throw migrationError("原片校验失败，未删除相册视频")
    }
  }

  private func movePrivateVideos(_ uris: [String], restore: Bool) throws -> [String: String] {
    let fm = FileManager.default
    guard !uris.isEmpty, Set(uris).count == uris.count,
          let root = privateMediaRootDirectory(), let docs = documentsDirectory() else {
      throw migrationError("无法确定视频位置")
    }
    let album = root.appendingPathComponent("私密相册", isDirectory: true)
    let downloads = root.appendingPathComponent("私密下载", isDirectory: true)
    func belongs(_ path: String, to dir: URL) -> Bool {
      let url = URL(fileURLWithPath: path)
      return url.deletingLastPathComponent().standardizedFileURL.path == dir.standardizedFileURL.path
        && (try? url.resourceValues(forKeys: [.isRegularFileKey, .isSymbolicLinkKey])).map {
          $0.isRegularFile == true && $0.isSymbolicLink != true
        } == true
    }
    var paths: [String: String] = [:]
    if restore && uris.allSatisfy({ belongs($0, to: downloads) }) {
      let target = docs.appendingPathComponent("私密下载", isDirectory: true)
      guard !fm.fileExists(atPath: target.path) else {
        throw migrationError("「文件」中已存在私密下载目录，请先将它改名")
      }
      let names = try fm.contentsOfDirectory(atPath: downloads.path)
      guard Set(names) == Set(uris.map { URL(fileURLWithPath: $0).lastPathComponent }) else {
        throw migrationError("有下载正在进行或列表不完整，请稍后刷新再试")
      }
      try fm.moveItem(at: downloads, to: target)
      for uri in uris {
        paths[uri] = target.appendingPathComponent(URL(fileURLWithPath: uri).lastPathComponent).path
      }
      return paths
    }
    let status = PHPhotoLibrary.authorizationStatus(for: .readWrite)
    guard status == .authorized || status == .limited else { throw migrationError("请先允许相册读写权限") }
    let library = PHPhotoLibrary.shared()
    if restore {
      guard uris.allSatisfy({ belongs($0, to: album) }) else {
        throw migrationError("存在非私密相册文件，请刷新后重试")
      }
      // A single Photos transaction creates all assets or none. Keep local copies until verified.
      let receipt = root.appendingPathComponent("restored.json")
      var restored: [String: String] = [:]
      if fm.fileExists(atPath: receipt.path) {
        restored = try JSONDecoder().decode([String: String].self, from: Data(contentsOf: receipt))
      }
      let pending = uris.filter { restored[URL(fileURLWithPath: $0).lastPathComponent] == nil }
      if !pending.isEmpty {
        try library.performChangesAndWait {
          for path in pending {
            let url = URL(fileURLWithPath: path)
            let request = PHAssetCreationRequest.forAsset()
            let opts = PHAssetResourceCreationOptions()
            opts.originalFilename = url.lastPathComponent
            request.addResource(with: .video, fileURL: url, options: opts)
            restored[url.lastPathComponent] = request.placeholderForCreatedAsset?.localIdentifier
          }
        }
        try JSONEncoder().encode(restored).write(to: receipt, options: .atomic)
      }
      for path in uris {
        let url = URL(fileURLWithPath: path)
        guard let id = restored[url.lastPathComponent],
              let asset = PHAsset.fetchAssets(withLocalIdentifiers: [id], options: nil).firstObject,
              let resource = PHAssetResource.assetResources(for: asset).first(where: { $0.type == .video }),
              resource.originalFilename == url.lastPathComponent else {
          throw migrationError("无法验证已恢复的相册视频，私密文件已保留")
        }
        let temp = fm.temporaryDirectory.appendingPathComponent(UUID().uuidString).appendingPathExtension(url.pathExtension)
        defer { try? fm.removeItem(at: temp) }
        try writeVerified(resource, to: temp)
        guard fm.contentsEqual(atPath: temp.path, andPath: path) else {
          throw migrationError("恢复后内容不一致，私密文件已保留")
        }
        paths[path] = "phasset://" + id
      }
      for path in uris {
        try fm.removeItem(atPath: path)
        restored.removeValue(forKey: URL(fileURLWithPath: path).lastPathComponent)
      }
      try JSONEncoder().encode(restored).write(to: receipt, options: .atomic)
      return paths
    }

    let prefix = "phasset://"
    guard uris.allSatisfy({ $0.hasPrefix(prefix) }) else { throw migrationError("只支持系统相册视频") }
    let ids = uris.map { String($0.dropFirst(prefix.count)) }
    let assets = PHAsset.fetchAssets(withLocalIdentifiers: ids, options: nil)
    guard assets.count == ids.count else { throw migrationError("部分原片不可访问，请检查相册权限") }
    try fm.createDirectory(at: album, withIntermediateDirectories: true)
    let stage = root.appendingPathComponent(UUID().uuidString, isDirectory: true)
    try fm.createDirectory(at: stage, withIntermediateDirectories: false)
    defer { try? fm.removeItem(at: stage) }
    var staged: [URL] = []
    for index in 0..<assets.count {
      let asset = assets.object(at: index)
      let resources = PHAssetResource.assetResources(for: asset)
      guard asset.mediaType == .video, asset.canPerform(.delete), resources.count == 1,
            let resource = resources.first, resource.type == .video else {
        throw migrationError("包含已编辑、多资源或不可删除的视频，请仅选择普通原片")
      }
      let name = resource.originalFilename
      let file = stage.appendingPathComponent(name)
      let target = album.appendingPathComponent(name)
      guard file.lastPathComponent == name, !name.hasPrefix("."),
            !fm.fileExists(atPath: file.path), !fm.fileExists(atPath: target.path) else {
        throw migrationError("文件名冲突，未删除任何原片")
      }
      try writeVerified(resource, to: file)
      staged.append(file)
      paths[prefix + asset.localIdentifier] = target.path
    }
    for index in 0..<assets.count {
      let old = assets.object(at: index)
      guard let current = PHAsset.fetchAssets(withLocalIdentifiers: [old.localIdentifier], options: nil).firstObject,
            current.modificationDate == old.modificationDate else {
        throw migrationError("原片已变化，已停止迁移")
      }
    }
    // Publish verified copies before requesting system deletion. A crash leaves them scannable.
    var published: [URL] = []
    do {
      for file in staged {
        let target = album.appendingPathComponent(file.lastPathComponent)
        try fm.moveItem(at: file, to: target)
        published.append(target)
      }
      try library.performChangesAndWait { PHAssetChangeRequest.deleteAssets(assets) }
    } catch {
      if PHAsset.fetchAssets(withLocalIdentifiers: ids, options: nil).count == ids.count {
        for file in published { try? fm.removeItem(at: file) }
      }
      throw error
    }
    return paths
  }

  private struct HiddenSandboxFolderEntry: Codable {
    let id: String
    let originalRelativeToDocs: String
    let originalPath: String
    let privatePath: String
  }

  private func documentsDirectory() -> URL? {
    FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first
  }

  private func privateMediaRootDirectory() -> URL? {
    guard let appSupport = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask).first else {
      return nil
    }
    let root = appSupport.appendingPathComponent("PrivateMedia", isDirectory: true)
    try? FileManager.default.createDirectory(at: root, withIntermediateDirectories: true)
    return root
  }

  private func privateManifestUrl() -> URL? {
    privateMediaRootDirectory()?.appendingPathComponent("manifest.json")
  }

  private func loadHiddenManifest() -> [HiddenSandboxFolderEntry] {
    guard let url = privateManifestUrl(),
          let data = try? Data(contentsOf: url),
          let decoded = try? JSONDecoder().decode([HiddenSandboxFolderEntry].self, from: data) else {
      return []
    }
    guard let root = privateMediaRootDirectory(), let docs = documentsDirectory() else { return decoded }
    return decoded.compactMap { entry in
      guard entry.id.count == 32, entry.id.allSatisfy({ $0.isHexDigit }),
            !entry.originalRelativeToDocs.split(separator: "/").contains("..") else { return nil }
      return HiddenSandboxFolderEntry(id: entry.id, originalRelativeToDocs: entry.originalRelativeToDocs,
        originalPath: docs.appendingPathComponent(entry.originalRelativeToDocs).path,
        privatePath: root.appendingPathComponent(entry.id).path)
    }
  }

  @discardableResult
  private func saveHiddenManifest(_ entries: [HiddenSandboxFolderEntry]) -> Bool {
    guard let url = privateManifestUrl() else { return false }
    do {
      try JSONEncoder().encode(entries).write(to: url, options: .atomic)
      return true
    } catch { return false }
  }

  private func normalizedPath(_ raw: String) -> String {
    var trimmed = raw.trimmingCharacters(in: .whitespacesAndNewlines)
    while trimmed.count > 1 && trimmed.hasSuffix("/") {
      trimmed.removeLast()
    }
    return trimmed
  }

  private func relativeToDocuments(path: String, docsPath: String) -> String? {
    let cleanPath = URL(fileURLWithPath: path).standardizedFileURL.resolvingSymlinksInPath().path
    let cleanDocs = URL(fileURLWithPath: docsPath).standardizedFileURL.resolvingSymlinksInPath().path
    if cleanPath == cleanDocs { return nil }
    let prefix = cleanDocs + "/"
    if cleanPath.hasPrefix(prefix) {
      return String(cleanPath.dropFirst(prefix.count))
    }
    // Handle /private/var vs /var symlink differences on iOS
    let resolvedPath = normalizedPath((cleanPath as NSString).resolvingSymlinksInPath)
    let resolvedDocs = normalizedPath((cleanDocs as NSString).resolvingSymlinksInPath)
    let resolvedPrefix = resolvedDocs + "/"
    if resolvedPath.hasPrefix(resolvedPrefix) {
      return String(resolvedPath.dropFirst(resolvedPrefix.count))
    }
    return nil
  }

  private func setSandboxFolderHidden(folderPath: String, hidden: Bool) -> [String: Any] {
    let fm = FileManager.default
    let targetPath = normalizedPath(folderPath)
    guard !targetPath.isEmpty else {
      return ["ok": false, "errorCode": "INVALID_PATH", "message": "无效的文件夹路径"]
    }
    if targetPath.hasPrefix("phasset-album://") {
      return [
        "ok": false,
        "errorCode": "IOS_GALLERY_LOCK_UNSUPPORTED",
        "message": "请从相册视频列表发起迁移",
      ]
    }
    guard let docsUrl = documentsDirectory(),
          let privateRoot = privateMediaRootDirectory() else {
      return ["ok": false, "errorCode": "STORAGE_UNAVAILABLE", "message": "无法访问应用沙盒目录"]
    }

    var manifest = loadHiddenManifest()

    if hidden {
      if let existing = manifest.first(where: {
        normalizedPath($0.privatePath) == targetPath ||
        normalizedPath($0.originalPath) == targetPath
      }), fm.fileExists(atPath: existing.privatePath) {
        guard targetPath == existing.privatePath else {
          return ["ok": false, "message": "已有同名隐藏目录，请先恢复或重命名"]
        }
        return [
          "ok": true,
          "resolvedPath": existing.privatePath,
          "message": "已锁定隐藏（仅本 App 可见）",
        ]
      }
      guard fm.fileExists(atPath: targetPath) else {
        return ["ok": false, "errorCode": "NOT_FOUND", "message": "未找到目录：\(targetPath)"]
      }
      guard let relToDocs = relativeToDocuments(path: targetPath, docsPath: docsUrl.path), !relToDocs.isEmpty else {
        return [
          "ok": false,
          "errorCode": "INVALID_SANDBOX_ROOT",
          "message": "仅支持隐藏「文件 App」Documents 内的子文件夹",
        ]
      }
      let folderId = UUID().uuidString.replacingOccurrences(of: "-", with: "").lowercased()
      let destUrl = privateRoot.appendingPathComponent(folderId, isDirectory: true)
      let entry = HiddenSandboxFolderEntry(
        id: folderId,
        originalRelativeToDocs: relToDocs,
        originalPath: targetPath,
        privatePath: destUrl.path
      )
      manifest.removeAll { normalizedPath($0.originalPath) == targetPath || $0.originalRelativeToDocs == relToDocs }
      manifest.append(entry)
      guard saveHiddenManifest(manifest) else {
        return ["ok": false, "message": "无法保存目录记录，未移动文件"]
      }
      do {
        try fm.moveItem(at: URL(fileURLWithPath: targetPath), to: destUrl)
      } catch {
        return [
          "ok": false,
          "errorCode": "MOVE_FAILED",
          "message": "移入私有隐藏目录失败：\(error.localizedDescription)",
        ]
      }
      return [
        "ok": true,
        "resolvedPath": destUrl.path,
        "message": "已移出「文件」App 并锁定隐藏（仅本 App 可见）",
      ]
    } else {
      guard let idx = manifest.firstIndex(where: {
        normalizedPath($0.privatePath) == targetPath ||
        normalizedPath($0.originalPath) == targetPath
      }) else {
        return [
          "ok": false,
          "message": "请在最初锁定的文件夹层级取消隐藏",
        ]
      }
      let entry = manifest[idx]
      let restoreUrl = docsUrl.appendingPathComponent(entry.originalRelativeToDocs, isDirectory: true)
      let srcUrl = URL(fileURLWithPath: entry.privatePath)
      guard fm.fileExists(atPath: entry.privatePath) else {
        manifest.remove(at: idx)
        saveHiddenManifest(manifest)
        return [
          "ok": true,
          "resolvedPath": restoreUrl.path,
          "message": "已清理失效隐藏记录",
        ]
      }
      do {
        try fm.createDirectory(at: restoreUrl.deletingLastPathComponent(), withIntermediateDirectories: true)
        guard !fm.fileExists(atPath: restoreUrl.path) else {
          throw migrationError("原位置已有同名目录，请先在「文件」中将它重命名")
        }
        try fm.moveItem(at: srcUrl, to: restoreUrl)
      } catch {
        return [
          "ok": false,
          "errorCode": "RESTORE_FAILED",
          "message": "恢复到「文件」App 目录失败：\(error.localizedDescription)",
        ]
      }
      manifest.remove(at: idx)
      saveHiddenManifest(manifest)
      return [
        "ok": true,
        "resolvedPath": restoreUrl.path,
        "message": "已取消隐藏并恢复到「文件」App",
      ]
    }
  }

  private func scanHiddenSandboxFolderVideos(folderPath: String, entries: [HiddenSandboxFolderEntry]? = nil) -> [[String: Any]] {
    let targetPath = normalizedPath(folderPath)
    let manifest = entries ?? loadHiddenManifest()
    guard let entry = manifest.first(where: {
      normalizedPath($0.privatePath) == targetPath ||
      normalizedPath($0.originalPath) == targetPath
    }) else {
      return []
    }
    let rootUrl = URL(fileURLWithPath: entry.privatePath)
    let fm = FileManager.default
    guard fm.fileExists(atPath: rootUrl.path),
          let enumerator = fm.enumerator(
            at: rootUrl,
            includingPropertiesForKeys: [.isRegularFileKey, .fileSizeKey, .contentModificationDateKey],
            options: [.skipsHiddenFiles]
          ) else {
      return []
    }
    let videoExts: Set<String> = ["mp4", "mov", "m4v", "mkv", "avi", "flv", "webm", "wmv", "ts", "mts", "m2ts", "3gp", "mpg", "mpeg"]
    var items: [[String: Any]] = []
    let rootClean = normalizedPath(rootUrl.path)

    for case let fileUrl as URL in enumerator {
      guard let vals = try? fileUrl.resourceValues(forKeys: [.isRegularFileKey, .fileSizeKey, .contentModificationDateKey]),
            vals.isRegularFile == true else {
        continue
      }
      let ext = fileUrl.pathExtension.lowercased()
      guard videoExts.contains(ext) else { continue }
      let fileClean = normalizedPath(fileUrl.path)
      let prefix = rootClean + "/"
      let subRel = fileClean.hasPrefix(prefix) ? String(fileClean.dropFirst(prefix.count)) : fileUrl.lastPathComponent
      let relPath = entry.originalRelativeToDocs.isEmpty ? subRel : "\(entry.originalRelativeToDocs)/\(subRel)"
      let title = fileUrl.deletingPathExtension().lastPathComponent
      let sizeBytes = Int64(vals.fileSize ?? 0)
      let updatedAtMs = Int((vals.contentModificationDate ?? Date()).timeIntervalSince1970 * 1000.0)

      items.append([
        "uri": fileUrl.path,
        "relativePath": relPath,
        "title": title.isEmpty ? fileUrl.lastPathComponent : title,
        "sizeBytes": sizeBytes,
        "durationMs": 0,
        "updatedAtMs": updatedAtMs,
      ])
    }
    return items
  }

  private func resolvePhotoAssetUrl(uri: String, result: @escaping FlutterResult) {
    let prefix = "phasset://"
    guard uri.hasPrefix(prefix) else {
      result(nil)
      return
    }
    let localId = String(uri.dropFirst(prefix.count))
    guard let asset = PHAsset.fetchAssets(withLocalIdentifiers: [localId], options: nil).firstObject else {
      result(nil)
      return
    }
    let options = PHVideoRequestOptions()
    options.isNetworkAccessAllowed = true
    options.deliveryMode = .highQualityFormat
    options.version = .current

    PHImageManager.default().requestAVAsset(forVideo: asset, options: options) { avAsset, _, _ in
      DispatchQueue.main.async {
        if let urlAsset = avAsset as? AVURLAsset {
          result(urlAsset.url.path)
        } else {
          result(nil)
        }
      }
    }
  }

  private func checkPhotoAssetStatus(uri: String) -> String {
    let prefix = "phasset://"
    guard uri.hasPrefix(prefix) else { return "unknown" }
    let status = PHPhotoLibrary.authorizationStatus(for: .readWrite)
    guard status == .authorized else {
      // Under .limited, .denied, or .notDetermined we cannot conclude deletion.
      return "unknown"
    }
    let localId = String(uri.dropFirst(prefix.count))
    let assets = PHAsset.fetchAssets(withLocalIdentifiers: [localId], options: nil)
    return assets.count > 0 ? "exists" : "missing"
  }

  private func saveVideoToPhotos(tempPath: String, fileName: String, result: @escaping FlutterResult) {
    guard !tempPath.isEmpty, FileManager.default.fileExists(atPath: tempPath) else {
      result([
        "saved": false,
        "readable": false,
        "error": "源文件不存在",
      ])
      return
    }
    let fileUrl = URL(fileURLWithPath: tempPath)

    func performSave(currentStatus: PHAuthorizationStatus) {
      guard currentStatus == .authorized || currentStatus == .limited else {
        DispatchQueue.main.async {
          result([
            "saved": false,
            "readable": false,
            "error": "未授权访问系统相册",
          ])
        }
        return
      }
      var placeholderId: String?
      PHPhotoLibrary.shared().performChanges({
        let request = PHAssetCreationRequest.forAsset()
        let options = PHAssetResourceCreationOptions()
        options.originalFilename = fileName.isEmpty ? fileUrl.lastPathComponent : fileName
        request.addResource(with: .video, fileURL: fileUrl, options: options)
        placeholderId = request.placeholderForCreatedAsset?.localIdentifier
      }) { success, error in
        guard success, let localId = placeholderId, !localId.isEmpty else {
          DispatchQueue.main.async {
            result([
              "saved": false,
              "readable": false,
              "error": error?.localizedDescription ?? "写入系统相册失败",
            ])
          }
          return
        }
        let fullStatus = PHPhotoLibrary.authorizationStatus(for: .readWrite)
        guard fullStatus == .authorized || fullStatus == .limited else {
          DispatchQueue.main.async {
            result([
              "saved": true,
              "readable": false,
              "uri": "phasset://\(localId)",
            ])
          }
          return
        }
        guard let asset = PHAsset.fetchAssets(withLocalIdentifiers: [localId], options: nil).firstObject else {
          DispatchQueue.main.async {
            result([
              "saved": true,
              "readable": false,
              "uri": "phasset://\(localId)",
            ])
          }
          return
        }
        let opts = PHVideoRequestOptions()
        opts.isNetworkAccessAllowed = false
        opts.deliveryMode = .fastFormat
        PHImageManager.default().requestAVAsset(forVideo: asset, options: opts) { avAsset, _, _ in
          let readable = (avAsset as? AVURLAsset) != nil
          DispatchQueue.main.async {
            result([
              "saved": true,
              "readable": readable,
              "uri": "phasset://\(localId)",
            ])
          }
        }
      }
    }

    let rwStatus = PHPhotoLibrary.authorizationStatus(for: .readWrite)
    if rwStatus == .notDetermined {
      PHPhotoLibrary.requestAuthorization(for: .readWrite) { newStatus in
        if newStatus == .authorized || newStatus == .limited {
          performSave(currentStatus: newStatus)
        } else {
          let addStatus = PHPhotoLibrary.authorizationStatus(for: .addOnly)
          performSave(currentStatus: addStatus)
        }
      }
      return
    }
    if rwStatus == .authorized || rwStatus == .limited {
      performSave(currentStatus: rwStatus)
      return
    }
    let addStatus = PHPhotoLibrary.authorizationStatus(for: .addOnly)
    if addStatus == .notDetermined {
      PHPhotoLibrary.requestAuthorization(for: .addOnly) { newAddStatus in
        performSave(currentStatus: newAddStatus)
      }
    } else {
      performSave(currentStatus: addStatus)
    }
  }

  private func extractThumbnail(videoPath: String, outputPath: String) -> Bool {
    guard !videoPath.isEmpty, !outputPath.isEmpty else { return false }
    let outUrl = URL(fileURLWithPath: outputPath)
    try? FileManager.default.createDirectory(
      at: outUrl.deletingLastPathComponent(),
      withIntermediateDirectories: true
    )

    let prefix = "phasset://"
    if videoPath.hasPrefix(prefix) {
      let localId = String(videoPath.dropFirst(prefix.count))
      guard let asset = PHAsset.fetchAssets(withLocalIdentifiers: [localId], options: nil).firstObject else {
        return false
      }
      let semaphore = DispatchSemaphore(value: 0)
      var imageResult: UIImage?
      let options = PHImageRequestOptions()
      options.isSynchronous = false
      options.isNetworkAccessAllowed = true
      options.deliveryMode = .highQualityFormat
      options.resizeMode = .fast

      PHImageManager.default().requestImage(
        for: asset,
        targetSize: CGSize(width: 480, height: 480),
        contentMode: .aspectFill,
        options: options
      ) { image, _ in
        imageResult = image
        semaphore.signal()
      }
      _ = semaphore.wait(timeout: .now() + 8)
      guard let image = imageResult, let data = image.jpegData(compressionQuality: 0.82) else {
        return false
      }
      do {
        try data.write(to: outUrl, options: .atomic)
        return true
      } catch {
        return false
      }
    }

    let videoUrl = videoPath.hasPrefix("file://")
      ? (URL(string: videoPath) ?? URL(fileURLWithPath: videoPath))
      : URL(fileURLWithPath: videoPath)
    let asset = AVURLAsset(url: videoUrl)
    let generator = AVAssetImageGenerator(asset: asset)
    generator.appliesPreferredTrackTransform = true
    generator.maximumSize = CGSize(width: 480, height: 480)
    let time = CMTime(seconds: 1.0, preferredTimescale: 600)
    do {
      let cgImage = try generator.copyCGImage(at: time, actualTime: nil)
      let uiImage = UIImage(cgImage: cgImage)
      guard let data = uiImage.jpegData(compressionQuality: 0.82) else { return false }
      try data.write(to: outUrl, options: .atomic)
      return true
    } catch {
      return false
    }
  }

  private func deletePhotoAssets(paths: [String], result: @escaping FlutterResult) {
    let prefix = "phasset://"
    let ids = paths
      .filter { $0.hasPrefix(prefix) }
      .map { String($0.dropFirst(prefix.count)) }
    if ids.isEmpty {
      result(nil)
      return
    }
    let status = PHPhotoLibrary.authorizationStatus(for: .readWrite)
    guard status == .authorized || status == .limited else {
      result(FlutterError(code: "PHOTO_PERMISSION", message: "相册访问受限，已停止清理", details: nil))
      return
    }
    let assets = PHAsset.fetchAssets(withLocalIdentifiers: ids, options: nil)
    guard assets.count == Set(ids).count, (0..<assets.count).allSatisfy({ index in
      let asset = assets.object(at: index)
      return asset.mediaType == .video && asset.canPerform(.delete)
    }) else {
      result(FlutterError(code: "PHOTO_UNAVAILABLE", message: "部分相册视频无法访问或删除，已停止清理", details: nil))
      return
    }
    PHPhotoLibrary.shared().performChanges({
      PHAssetChangeRequest.deleteAssets(assets)
    }) { success, error in
      DispatchQueue.main.async {
        if !success, let error = error as NSError?,
           !(error.domain == PHPhotosErrorDomain && error.code == PHPhotosError.Code.userCancelled.rawValue) {
          result(FlutterError(code: "PHOTO_DELETE", message: error.localizedDescription, details: nil))
          return
        }
        result(success)
      }
    }
  }

  @objc private func handleWillResignActive() {
    guard secureScreenEnabled else { return }
    DispatchQueue.main.async {
      self.showPrivacyOverlay()
    }
  }

  @objc private func handleDidBecomeActive() {
    DispatchQueue.main.async {
      self.removePrivacyOverlay()
    }
  }

  private func activeKeyWindow() -> UIWindow? {
    return UIApplication.shared.connectedScenes
      .compactMap { $0 as? UIWindowScene }
      .flatMap { $0.windows }
      .first { $0.isKeyWindow }
  }

  private func showPrivacyOverlay() {
    guard privacyOverlayView == nil, let window = activeKeyWindow() else { return }
    let blur = UIVisualEffectView(effect: UIBlurEffect(style: .systemMaterialDark))
    blur.frame = window.bounds
    blur.autoresizingMask = [.flexibleWidth, .flexibleHeight]
    window.addSubview(blur)
    privacyOverlayView = blur
  }

  private func removePrivacyOverlay() {
    privacyOverlayView?.removeFromSuperview()
    privacyOverlayView = nil
  }

  deinit {
    NotificationCenter.default.removeObserver(self)
  }
}
