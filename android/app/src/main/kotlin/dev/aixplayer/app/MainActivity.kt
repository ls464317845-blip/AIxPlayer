package dev.aixplayer.app

import android.Manifest
import android.content.ContentUris
import android.content.ContentValues
import android.content.Intent
import android.content.pm.PackageManager
import android.database.ContentObserver
import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.media.MediaCodec
import android.media.MediaExtractor
import android.media.MediaFormat
import android.media.MediaMetadataRetriever
import android.media.MediaMuxer
import android.media.MediaScannerConnection
import android.media.ThumbnailUtils
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.os.Environment
import android.os.FileObserver
import android.os.Handler
import android.os.Looper
import android.provider.MediaStore
import android.provider.Settings
import android.util.Size
import android.view.WindowManager
import androidx.core.app.ActivityCompat
import androidx.core.content.ContextCompat
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodChannel
import java.io.File
import java.io.FileOutputStream
import java.nio.ByteBuffer

class MainActivity : FlutterFragmentActivity() {
    private val privacyChannel = "dev.aixplayer.app/privacy"
    private val localMediaChannel = "dev.aixplayer.app/local_media"
    private val localMediaEventsChannel = "dev.aixplayer.app/local_media_events"
    private val downloadServiceChannel = "dev.aixplayer.app/download_service"
    private val videoPermissionRequestCode = 4102
    private val notificationPermissionRequestCode = 4104
    private val trashRequestCode = 4103
    private val allFilesAccessRequestCode = 4105

    private var pendingPermissionResult: MethodChannel.Result? = null
    private var pendingNotificationPermissionResult: MethodChannel.Result? = null
    private var pendingTrashResult: MethodChannel.Result? = null
    private var pendingAllFilesAccessResult: MethodChannel.Result? = null

    private val mediaWatchHandler = Handler(Looper.getMainLooper())
    private var mediaEventSink: EventChannel.EventSink? = null
    private var mediaStoreObserver: ContentObserver? = null
    private val folderFileObservers = mutableListOf<FileObserver>()
    private var watchedFolderPaths: List<String> = emptyList()
    private var pendingMediaChangeReason: String = "mediastore"
    private val emitMediaChangeRunnable = Runnable {
        val sink = mediaEventSink ?: return@Runnable
        try {
            sink.success(
                mapOf(
                    "reason" to pendingMediaChangeReason,
                    "timestampMs" to System.currentTimeMillis()
                )
            )
        } catch (_: Exception) {
            // Ignore transient sink errors when engine detaches.
        }
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
            window.attributes = window.attributes.apply {
                layoutInDisplayCutoutMode =
                    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
                        WindowManager.LayoutParams.LAYOUT_IN_DISPLAY_CUTOUT_MODE_ALWAYS
                    } else {
                        WindowManager.LayoutParams.LAYOUT_IN_DISPLAY_CUTOUT_MODE_SHORT_EDGES
                    }
            }
        }
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, privacyChannel)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "setSecureScreen" -> {
                        val enabled = call.argument<Boolean>("enabled") ?: false
                        runOnUiThread {
                            if (enabled) {
                                window.addFlags(WindowManager.LayoutParams.FLAG_SECURE)
                            } else {
                                window.clearFlags(WindowManager.LayoutParams.FLAG_SECURE)
                            }
                        }
                        result.success(null)
                    }
                    else -> result.notImplemented()
                }
            }

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, downloadServiceChannel)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "ensureNotificationPermission" -> {
                        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.TIRAMISU) {
                            result.success(true)
                        } else {
                            val granted = ContextCompat.checkSelfPermission(
                                this,
                                Manifest.permission.POST_NOTIFICATIONS
                            ) == PackageManager.PERMISSION_GRANTED
                            if (granted) {
                                result.success(true)
                            } else {
                                pendingNotificationPermissionResult?.success(false)
                                pendingNotificationPermissionResult = result
                                ActivityCompat.requestPermissions(
                                    this,
                                    arrayOf(Manifest.permission.POST_NOTIFICATIONS),
                                    notificationPermissionRequestCode
                                )
                            }
                        }
                    }
                    "startOrUpdate" -> {
                        val progress = call.argument<Int>("progress") ?: -1
                        val activeCount = call.argument<Int>("activeCount") ?: 1
                        val intent = Intent(this, DownloadForegroundService::class.java).apply {
                            action = DownloadForegroundService.ACTION_START_OR_UPDATE
                            putExtra(DownloadForegroundService.EXTRA_PROGRESS, progress)
                            putExtra(DownloadForegroundService.EXTRA_ACTIVE_COUNT, activeCount)
                        }
                        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                            startForegroundService(intent)
                        } else {
                            startService(intent)
                        }
                        result.success(null)
                    }
                    "stop" -> {
                        val intent = Intent(this, DownloadForegroundService::class.java).apply {
                            action = DownloadForegroundService.ACTION_STOP
                        }
                        startService(intent)
                        result.success(null)
                    }
                    else -> result.notImplemented()
                }
            }

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, localMediaChannel)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "requestVideoPermission" -> handleRequestVideoPermission(result)
                    "queryMediaStoreVideos" -> {
                        val folderPath = call.argument<String>("folderPath")
                        Thread {
                            try {
                                val items = queryMediaStoreVideos(folderPath)
                                runOnUiThread { result.success(items) }
                            } catch (e: Exception) {
                                runOnUiThread {
                                    result.error("mediastore_error", e.message, null)
                                }
                            }
                        }.start()
                    }
                    "extractLocalThumbnail" -> {
                        val videoPath = call.argument<String>("videoPath") ?: ""
                        val outputPath = call.argument<String>("outputPath") ?: ""
                        Thread {
                            val ok = extractLocalThumbnail(videoPath, outputPath)
                            runOnUiThread { result.success(ok) }
                        }.start()
                    }
                    "resizeImageToJpeg" -> {
                        val bytes = call.argument<ByteArray>("bytes")
                        val outputPath = call.argument<String>("outputPath") ?: ""
                        val maxDim = call.argument<Int>("maxDim") ?: 480
                        val quality = call.argument<Int>("quality") ?: 82
                        if (bytes == null || bytes.isEmpty() || outputPath.isEmpty()) {
                            result.success(false)
                        } else {
                            Thread {
                                val ok = resizeImageToJpeg(bytes, outputPath, maxDim, quality)
                                runOnUiThread { result.success(ok) }
                            }.start()
                        }
                    }
                    "getAppVersion" -> {
                        try {
                            val pkgInfo = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
                                packageManager.getPackageInfo(
                                    packageName,
                                    PackageManager.PackageInfoFlags.of(0),
                                )
                            } else {
                                @Suppress("DEPRECATION")
                                packageManager.getPackageInfo(packageName, 0)
                            }
                            val versionName = pkgInfo.versionName ?: ""
                            val buildNumber = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
                                pkgInfo.longVersionCode.toString()
                            } else {
                                @Suppress("DEPRECATION")
                                pkgInfo.versionCode.toString()
                            }
                            result.success(
                                mapOf(
                                    "version" to versionName,
                                    "buildNumber" to buildNumber,
                                    "osVersion" to "Android ${Build.VERSION.RELEASE} (API ${Build.VERSION.SDK_INT})",
                                    "deviceModel" to "${Build.MANUFACTURER} ${Build.MODEL}".trim(),
                                    "abis" to Build.SUPPORTED_ABIS.joinToString(","),
                                ),
                            )
                        } catch (e: Exception) {
                            result.error("version_error", e.message, null)
                        }
                    }
                    "openCastSettings" -> {
                        val opened = openSystemCastSettings()
                        result.success(opened)
                    }
                    "openAppSettings" -> {
                        val opened = openAppDetailsSettings()
                        result.success(opened)
                    }
                    "openExternalUrl" -> {
                        val url = call.argument<String>("url")?.trim().orEmpty()
                        result.success(openExternalUrl(url))
                    }
                    "installApk" -> {
                        val path = call.argument<String>("path")?.trim().orEmpty()
                        result.success(installApkFile(path))
                    }
                    "hasAllFilesAccess" -> {
                        result.success(hasAllFilesAccessPermission())
                    }
                    "requestAllFilesAccess" -> {
                        handleRequestAllFilesAccess(result)
                    }
                    "getScreenBrightness" -> {
                        runOnUiThread {
                            try {
                                val current = window.attributes.screenBrightness
                                val brightness = if (current >= 0f) {
                                    current.toDouble().coerceIn(0.0, 1.0)
                                } else {
                                    val sys = Settings.System.getInt(
                                        contentResolver,
                                        Settings.System.SCREEN_BRIGHTNESS,
                                        128
                                    )
                                    (sys.toDouble() / 255.0).coerceIn(0.0, 1.0)
                                }
                                result.success(brightness)
                            } catch (_: Exception) {
                                result.success(0.5)
                            }
                        }
                    }
                    "setScreenBrightness" -> {
                        val brightness = (call.argument<Any>("brightness") as? Number)?.toDouble()
                        if (brightness == null) {
                            result.error("invalid_args", "brightness is required", null)
                        } else {
                            runOnUiThread {
                                try {
                                    val lp = window.attributes
                                    lp.screenBrightness = if (brightness < 0.0) {
                                        WindowManager.LayoutParams.BRIGHTNESS_OVERRIDE_NONE
                                    } else {
                                        brightness.coerceIn(0.01, 1.0).toFloat()
                                    }
                                    window.attributes = lp
                                    result.success(true)
                                } catch (e: Exception) {
                                    result.error("brightness_error", e.message, null)
                                }
                            }
                        }
                    }
                    "setFolderHiddenFromGallery" -> {
                        val folderPath = call.argument<String>("folderPath") ?: ""
                        val hidden = call.argument<Boolean>("hidden") ?: true
                        Thread {
                            val response = setFolderHiddenFromGallery(folderPath, hidden)
                            runOnUiThread { result.success(response) }
                        }.start()
                    }
                    "scanHiddenFolderVideos" -> {
                        val folderPath = call.argument<String>("folderPath") ?: ""
                        Thread {
                            try {
                                val items = scanHiddenFolderVideos(folderPath)
                                runOnUiThread { result.success(items) }
                            } catch (e: Exception) {
                                runOnUiThread {
                                    result.error("scan_hidden_folder_error", e.message, null)
                                }
                            }
                        }.start()
                    }
                    "moveLocalVideo" -> {
                        val sourcePath = call.argument<String>("sourcePath") ?: ""
                        val targetDir = call.argument<String>("targetDir") ?: ""
                        val fileName = call.argument<String>("fileName") ?: ""
                        val overwrite = call.argument<Boolean>("overwrite") ?: false
                        Thread {
                            val response = moveLocalVideoFile(sourcePath, targetDir, fileName, overwrite)
                            runOnUiThread { result.success(response) }
                        }.start()
                    }
                    "trashMediaItems" -> {
                        val paths = call.argument<List<String>>("paths") ?: emptyList()
                        val trash = call.argument<Boolean>("trash") ?: true
                        handleMediaStoreRequest(paths, isDelete = false, trash = trash, result = result)
                    }
                    "deleteMediaItems" -> {
                        val paths = call.argument<List<String>>("paths") ?: emptyList()
                        handleMediaStoreRequest(paths, isDelete = true, trash = false, result = result)
                    }
                    "saveVideoToMovies" -> {
                        val tempPath = call.argument<String>("tempPath") ?: ""
                        val displayName = call.argument<String>("displayName") ?: "video.mp4"
                        val mimeType = call.argument<String>("mimeType") ?: "video/mp4"
                        Thread {
                            try {
                                val savedPath = saveVideoToPublicMovies(tempPath, displayName, mimeType)
                                runOnUiThread { result.success(savedPath) }
                            } catch (e: Exception) {
                                runOnUiThread { result.error("save_video_error", e.message, null) }
                            }
                        }.start()
                    }
                    "remuxTsToMp4" -> {
                        val inputPath = call.argument<String>("inputPath") ?: ""
                        val outputPath = call.argument<String>("outputPath") ?: ""
                        Thread {
                            val ok = remuxTsToMp4(inputPath, outputPath)
                            runOnUiThread { result.success(ok) }
                        }.start()
                    }
                    "updateWatchedFolders" -> {
                        val paths = call.argument<List<String>>("paths") ?: emptyList()
                        runOnUiThread {
                            watchedFolderPaths = paths
                            if (mediaEventSink != null) {
                                restartFolderObservers()
                            }
                            result.success(true)
                        }
                    }
                    else -> result.notImplemented()
                }
            }

        EventChannel(flutterEngine.dartExecutor.binaryMessenger, localMediaEventsChannel)
            .setStreamHandler(object : EventChannel.StreamHandler {
                override fun onListen(arguments: Any?, events: EventChannel.EventSink?) {
                    mediaEventSink = events
                    startMediaWatchers()
                }

                override fun onCancel(arguments: Any?) {
                    stopMediaWatchers()
                    mediaEventSink = null
                }
            })
    }

    override fun onDestroy() {
        stopMediaWatchers()
        mediaEventSink = null
        super.onDestroy()
    }

    private fun scheduleMediaChangeEvent(reason: String) {
        mediaWatchHandler.post {
            pendingMediaChangeReason = reason
            mediaWatchHandler.removeCallbacks(emitMediaChangeRunnable)
            mediaWatchHandler.postDelayed(emitMediaChangeRunnable, 1500L)
        }
    }

    private fun startMediaWatchers() {
        stopMediaWatchers()
        try {
            val observer = object : ContentObserver(mediaWatchHandler) {
                override fun onChange(selfChange: Boolean) {
                    scheduleMediaChangeEvent("mediastore")
                }

                override fun onChange(selfChange: Boolean, uri: Uri?) {
                    scheduleMediaChangeEvent("mediastore")
                }
            }
            contentResolver.registerContentObserver(
                MediaStore.Video.Media.EXTERNAL_CONTENT_URI,
                true,
                observer
            )
            mediaStoreObserver = observer
        } catch (_: Exception) {
            // Ignore if MediaStore observer cannot be registered.
        }
        restartFolderObservers()
    }

    private fun stopMediaWatchers() {
        mediaWatchHandler.removeCallbacks(emitMediaChangeRunnable)
        mediaStoreObserver?.let { observer ->
            try {
                contentResolver.unregisterContentObserver(observer)
            } catch (_: Exception) {}
        }
        mediaStoreObserver = null
        stopFolderObservers()
    }

    private fun stopFolderObservers() {
        for (observer in folderFileObservers) {
            try {
                observer.stopWatching()
            } catch (_: Exception) {}
        }
        folderFileObservers.clear()
    }

    private fun restartFolderObservers() {
        stopFolderObservers()
        val externalRoot = Environment.getExternalStorageDirectory().absolutePath.trimEnd('/')
        val candidateDirs = LinkedHashSet<String>()
        // Always include well-known Telegram download/video directories if present so
        // new downloads appear immediately even before MediaStore indexes them.
        val defaultTelegramDirs = listOf(
            "$externalRoot/Movies/Telegram",
            "$externalRoot/Download/Telegram",
            "$externalRoot/Downloads/Telegram",
            "$externalRoot/Telegram/Telegram Video",
            "$externalRoot/Documents/Telegram"
        )
        for (path in defaultTelegramDirs) {
            val dir = File(path)
            if (dir.exists() && dir.isDirectory) {
                candidateDirs.add(dir.absolutePath)
            }
        }
        for (raw in watchedFolderPaths) {
            val resolved = resolveLocalFolderPath(raw) ?: continue
            val dir = File(resolved)
            if (dir.exists() && dir.isDirectory) {
                candidateDirs.add(dir.absolutePath)
            }
        }
        val mask = FileObserver.CLOSE_WRITE or
            FileObserver.MOVED_TO or
            FileObserver.CREATE or
            FileObserver.DELETE or
            FileObserver.MOVED_FROM
        for (dirPath in candidateDirs) {
            try {
                val dirFile = File(dirPath)
                fun handleFolderEvent(event: Int, path: String?) {
                    if (path == null || path == ".nomedia") return
                    val cleanEvent = event and FileObserver.ALL_EVENTS
                    if ((cleanEvent and (FileObserver.CLOSE_WRITE or FileObserver.MOVED_TO)) != 0 &&
                        !File(dirFile, ".nomedia").exists()
                    ) {
                        val target = File(dirFile, path)
                        if (target.isFile) {
                            try {
                                MediaScannerConnection.scanFile(
                                    this@MainActivity,
                                    arrayOf(target.absolutePath),
                                    null,
                                    null
                                )
                            } catch (_: Exception) {}
                        }
                    }
                    scheduleMediaChangeEvent("folder")
                }
                val observer = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
                    object : FileObserver(dirFile, mask) {
                        override fun onEvent(event: Int, path: String?) {
                            handleFolderEvent(event, path)
                        }
                    }
                } else {
                    @Suppress("DEPRECATION")
                    object : FileObserver(dirPath, mask) {
                        override fun onEvent(event: Int, path: String?) {
                            handleFolderEvent(event, path)
                        }
                    }
                }
                observer.startWatching()
                folderFileObservers.add(observer)
            } catch (_: Exception) {
                // Skip unreadable directories without breaking other watchers.
            }
        }
    }

    /**
     * Moves media files into/out of the system recycle bin (`createTrashRequest`)
     * or permanently deletes them (`createDeleteRequest`) on Android 11+.
     *
     * Resolves `true` if user confirmed, `false` if user cancelled, and `null`
     * when OS < Android 11 or no MediaStore rows match (so callers can fall back).
     */
    private fun handleMediaStoreRequest(
        paths: List<String>,
        isDelete: Boolean,
        trash: Boolean,
        result: MethodChannel.Result
    ) {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.R || paths.isEmpty()) {
            result.success(null)
            return
        }
        if (pendingTrashResult != null) {
            result.error("busy", "Another MediaStore request is in progress", null)
            return
        }
        Thread {
            try {
                val includeTrashed = isDelete || !trash
                val uris = resolveMediaStoreUris(paths, includeTrashed = includeTrashed)
                runOnUiThread {
                    if (uris.isEmpty()) {
                        result.success(null)
                        return@runOnUiThread
                    }
                    try {
                        val pending = if (isDelete) {
                            MediaStore.createDeleteRequest(contentResolver, uris)
                        } else {
                            MediaStore.createTrashRequest(contentResolver, uris, trash)
                        }
                        pendingTrashResult = result
                        startIntentSenderForResult(
                            pending.intentSender,
                            trashRequestCode,
                            null, 0, 0, 0
                        )
                    } catch (e: Exception) {
                        pendingTrashResult = null
                        result.error("mediastore_request_error", e.message, null)
                    }
                }
            } catch (e: Exception) {
                runOnUiThread { result.error("mediastore_request_error", e.message, null) }
            }
        }.start()
    }

    private fun resolveMediaStoreUris(paths: List<String>, includeTrashed: Boolean): List<Uri> {
        val uris = ArrayList<Uri>()
        val collection = MediaStore.Video.Media.EXTERNAL_CONTENT_URI
        for (path in paths) {
            if (path.startsWith("content://")) {
                uris.add(Uri.parse(path))
                continue
            }
            var matched: Uri? = null
            val args = Bundle().apply {
                putString(
                    android.content.ContentResolver.QUERY_ARG_SQL_SELECTION,
                    "${MediaStore.Video.Media.DATA} = ?"
                )
                putStringArray(
                    android.content.ContentResolver.QUERY_ARG_SQL_SELECTION_ARGS,
                    arrayOf(path)
                )
                if (includeTrashed && Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
                    putInt(MediaStore.QUERY_ARG_MATCH_TRASHED, MediaStore.MATCH_INCLUDE)
                }
            }
            contentResolver.query(
                collection,
                arrayOf(MediaStore.Video.Media._ID),
                args,
                null
            )?.use { cursor ->
                if (cursor.moveToFirst()) {
                    matched = ContentUris.withAppendedId(collection, cursor.getLong(0))
                }
            }
            // Trashed MediaStore items are renamed on disk to `.trashed-<ts>-<name>`,
            // so fall back to matching IS_TRASHED=1 by filename when restoring/deleting.
            if (matched == null && includeTrashed && Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
                val baseName = File(path).name
                if (baseName.isNotEmpty()) {
                    val trashedArgs = Bundle().apply {
                        putString(
                            android.content.ContentResolver.QUERY_ARG_SQL_SELECTION,
                            "${MediaStore.MediaColumns.IS_TRASHED} = 1 AND ${MediaStore.Video.Media.DISPLAY_NAME} LIKE ?"
                        )
                        putStringArray(
                            android.content.ContentResolver.QUERY_ARG_SQL_SELECTION_ARGS,
                            arrayOf("%$baseName")
                        )
                        putInt(MediaStore.QUERY_ARG_MATCH_TRASHED, MediaStore.MATCH_INCLUDE)
                    }
                    contentResolver.query(
                        collection,
                        arrayOf(MediaStore.Video.Media._ID),
                        trashedArgs,
                        null
                    )?.use { cursor ->
                        if (cursor.moveToFirst()) {
                            matched = ContentUris.withAppendedId(collection, cursor.getLong(0))
                        }
                    }
                }
            }
            if (matched != null) {
                uris.add(matched!!)
            }
        }
        return uris
    }

    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        super.onActivityResult(requestCode, resultCode, data)
        if (requestCode == trashRequestCode) {
            val pending = pendingTrashResult
            pendingTrashResult = null
            pending?.success(resultCode == android.app.Activity.RESULT_OK)
        } else if (requestCode == allFilesAccessRequestCode) {
            val pending = pendingAllFilesAccessResult
            pendingAllFilesAccessResult = null
            pending?.success(hasAllFilesAccessPermission())
        }
    }

    private fun hasAllFilesAccessPermission(): Boolean {
        return if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
            Environment.isExternalStorageManager()
        } else {
            true
        }
    }

    private fun handleRequestAllFilesAccess(result: MethodChannel.Result) {
        if (hasAllFilesAccessPermission()) {
            result.success(true)
            return
        }
        if (pendingAllFilesAccessResult != null) {
            result.success(false)
            return
        }
        pendingAllFilesAccessResult = result
        try {
            val intent = Intent(
                Settings.ACTION_MANAGE_APP_ALL_FILES_ACCESS_PERMISSION,
                Uri.parse("package:$packageName")
            )
            @Suppress("DEPRECATION")
            startActivityForResult(intent, allFilesAccessRequestCode)
        } catch (_: Exception) {
            try {
                val fallback = Intent(Settings.ACTION_MANAGE_ALL_FILES_ACCESS_PERMISSION)
                @Suppress("DEPRECATION")
                startActivityForResult(fallback, allFilesAccessRequestCode)
            } catch (_: Exception) {
                pendingAllFilesAccessResult = null
                result.success(false)
            }
        }
    }

    private fun openSystemCastSettings(): Boolean {
        val intents = listOf(
            Intent(Settings.ACTION_CAST_SETTINGS),
            Intent("android.settings.WIFI_DISPLAY_SETTINGS"),
            Intent(Settings.ACTION_SETTINGS)
        )
        for (intent in intents) {
            try {
                intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                startActivity(intent)
                return true
            } catch (_: Exception) {
                // Try next fallback settings screen.
            }
        }
        return false
    }

    private fun openAppDetailsSettings(): Boolean {
        return try {
            val intent = Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS).apply {
                data = Uri.fromParts("package", packageName, null)
                addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
            }
            startActivity(intent)
            true
        } catch (_: Exception) {
            false
        }
    }

    private fun openExternalUrl(rawUrl: String): Boolean {
        if (!rawUrl.startsWith("https://") && !rawUrl.startsWith("http://")) {
            return false
        }
        return try {
            val intent = Intent(Intent.ACTION_VIEW, Uri.parse(rawUrl)).apply {
                addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
            }
            startActivity(intent)
            true
        } catch (_: Exception) {
            false
        }
    }

    private fun installApkFile(path: String): String {
        if (path.isEmpty()) return "missing_file"
        val file = File(path)
        if (!file.exists() || file.length() <= 0L) return "missing_file"

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O &&
            !packageManager.canRequestPackageInstalls()
        ) {
            return try {
                val settingsIntent = Intent(
                    Settings.ACTION_MANAGE_UNKNOWN_APP_SOURCES,
                    Uri.parse("package:$packageName"),
                ).apply {
                    addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                }
                startActivity(settingsIntent)
                "permission_required"
            } catch (_: Exception) {
                "failed"
            }
        }

        return try {
            val uri = androidx.core.content.FileProvider.getUriForFile(
                this,
                "$packageName.update_file_provider",
                file,
            )
            val intent = Intent(Intent.ACTION_VIEW).apply {
                setDataAndType(uri, "application/vnd.android.package-archive")
                addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
                addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
            }
            startActivity(intent)
            "launched"
        } catch (_: Exception) {
            "failed"
        }
    }

    private val supportedVideoExtensions = setOf(
        "mp4", "mkv", "mov", "webm", "avi", "m4v", "flv", "ts", "wmv", "3gp", "mpg", "mpeg"
    )

    private fun resolveLocalFolderPath(raw: String?): String? {
        val externalRoot = Environment.getExternalStorageDirectory().absolutePath.trimEnd('/')
        val normalized = normalizeFolderFilter(raw, externalRoot) ?: return null
        if (normalized.startsWith("/")) return normalized
        return "$externalRoot/${normalized.trimStart('/')}"
    }

    private fun collectVideoFiles(dir: File, out: MutableList<File>, limit: Int = 2000) {
        if (out.size >= limit) return
        val children = try {
            dir.listFiles()
        } catch (_: Exception) {
            null
        } ?: return

        for (child in children) {
            if (out.size >= limit) break
            val name = child.name
            if (name.startsWith(".")) continue
            if (child.isDirectory) {
                if (name == ".swipe_trash") continue
                collectVideoFiles(child, out, limit)
            } else if (child.isFile) {
                val ext = name.substringAfterLast('.', "").lowercase()
                if (ext in supportedVideoExtensions) {
                    out.add(child)
                }
            }
        }
    }

    private fun setFolderHiddenFromGallery(folderPath: String, hidden: Boolean): Map<String, Any> {
        val resolved = resolveLocalFolderPath(folderPath)
            ?: return mapOf(
                "ok" to false,
                "errorCode" to "INVALID_PATH",
                "needsPermission" to false,
                "resolvedPath" to folderPath,
                "message" to "无效的本地文件夹路径"
            )
        val dir = File(resolved)
        if (!dir.exists() || !dir.isDirectory) {
            return mapOf(
                "ok" to false,
                "errorCode" to "NOT_FOUND",
                "needsPermission" to false,
                "resolvedPath" to resolved,
                "message" to "未找到本地文件夹：$resolved"
            )
        }

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R && !Environment.isExternalStorageManager()) {
            return mapOf(
                "ok" to false,
                "errorCode" to "NEED_ALL_FILES_ACCESS",
                "needsPermission" to true,
                "resolvedPath" to dir.absolutePath,
                "message" to "首次隐藏文件夹需要开启「所有文件访问权限」，仅需开启一次，之后即可一键自动隐藏/恢复任意文件夹。"
            )
        }

        val nomedia = File(dir, ".nomedia")
        return if (hidden) {
            try {
                if (!nomedia.exists()) {
                    val created = nomedia.createNewFile()
                    if (!created && !nomedia.exists()) {
                        return mapOf(
                            "ok" to false,
                            "errorCode" to "NEED_ALL_FILES_ACCESS",
                            "needsPermission" to true,
                            "resolvedPath" to dir.absolutePath,
                            "message" to "无法在该目录写入 .nomedia，请确认已开启「所有文件访问权限」。"
                        )
                    }
                }
            } catch (e: Exception) {
                return mapOf(
                    "ok" to false,
                    "errorCode" to "NEED_ALL_FILES_ACCESS",
                    "needsPermission" to true,
                    "resolvedPath" to dir.absolutePath,
                    "message" to "无法写入 .nomedia（${e.message ?: "权限不足"}），请确认已开启「所有文件访问权限」。"
                )
            }

            // Never call contentResolver.delete() on MediaStore.Video.Media — on Android 11+
            // with MANAGE_EXTERNAL_STORAGE that deletes the physical video files on disk!
            // Scanning .nomedia + the directory tells ModernMediaScanner to hide MediaStore
            // entries (demote to MEDIA_TYPE_NONE) while keeping every physical file intact.
            val videos = ArrayList<File>()
            collectVideoFiles(dir, videos, limit = 5000)
            val toScan = ArrayList<String>(videos.size + 2)
            toScan.add(nomedia.absolutePath)
            toScan.add(dir.absolutePath)
            for (v in videos) {
                toScan.add(v.absolutePath)
            }
            try {
                MediaScannerConnection.scanFile(this, toScan.toTypedArray(), null, null)
            } catch (_: Exception) {
                // Ignore scanner broadcast errors.
            }

            mapOf(
                "ok" to true,
                "errorCode" to "",
                "needsPermission" to false,
                "resolvedPath" to dir.absolutePath,
                "message" to "已锁定隐藏：该文件夹将仅在 AIxPlayer 内可见"
            )
        } else {
            if (nomedia.exists()) {
                try {
                    val deleted = nomedia.delete()
                    if (!deleted && nomedia.exists()) {
                        return mapOf(
                            "ok" to false,
                            "errorCode" to "NEED_ALL_FILES_ACCESS",
                            "needsPermission" to true,
                            "resolvedPath" to dir.absolutePath,
                            "message" to "无法删除该目录下的 .nomedia，请确认已开启「所有文件访问权限」。"
                        )
                    }
                } catch (e: Exception) {
                    return mapOf(
                        "ok" to false,
                        "errorCode" to "NEED_ALL_FILES_ACCESS",
                        "needsPermission" to true,
                        "resolvedPath" to dir.absolutePath,
                        "message" to "无法删除 .nomedia（${e.message ?: "权限不足"}），请确认已开启「所有文件访问权限」。"
                    )
                }
            }

            val videos = ArrayList<File>()
            collectVideoFiles(dir, videos, limit = 5000)
            val toScan = ArrayList<String>(videos.size + 1)
            toScan.add(dir.absolutePath)
            for (v in videos) {
                toScan.add(v.absolutePath)
            }
            try {
                MediaScannerConnection.scanFile(this, toScan.toTypedArray(), null, null)
            } catch (_: Exception) {
                // Ignore scanner broadcast errors.
            }

            mapOf(
                "ok" to true,
                "errorCode" to "",
                "needsPermission" to false,
                "resolvedPath" to dir.absolutePath,
                "message" to "已取消隐藏并通知系统相册重新扫描"
            )
        }
    }

    private fun scanHiddenFolderVideos(folderPath: String): List<Map<String, Any>> {
        val resolved = resolveLocalFolderPath(folderPath) ?: return emptyList()
        val dir = File(resolved)
        if (!dir.exists() || !dir.isDirectory) return emptyList()

        val externalRoot = Environment.getExternalStorageDirectory().absolutePath.trimEnd('/')
        val files = ArrayList<File>()
        collectVideoFiles(dir, files, limit = 5000)

        val items = ArrayList<Map<String, Any>>(files.size)
        for (file in files) {
            val absPath = file.absolutePath
            val displayName = file.name
            val relativePath = when {
                absPath.startsWith("$externalRoot/") -> absPath.substring(externalRoot.length + 1)
                absPath.startsWith("${dir.absolutePath}/") ->
                    "${dir.name}/${absPath.substring(dir.absolutePath.length + 1)}"
                else -> displayName
            }
            val stem = displayName.substringBeforeLast('.', displayName)
            items.add(
                mapOf(
                    "title" to stem,
                    "uri" to absPath,
                    "relativePath" to relativePath.replace('\\', '/'),
                    "sizeBytes" to file.length(),
                    "durationMs" to 0L,
                    "updatedAtMs" to file.lastModified()
                )
            )
        }
        return items
    }

    private fun extractLocalThumbnail(videoPath: String, outputPath: String): Boolean {
        if (videoPath.isEmpty() || outputPath.isEmpty()) return false
        var effectivePath = videoPath
        if (!videoPath.startsWith("content://") && !File(videoPath).exists()) {
            effectivePath = resolveMediaStoreUris(listOf(videoPath), includeTrashed = true)
                .firstOrNull()?.toString() ?: videoPath
        }
        var bitmap: Bitmap? = null
        try {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q && !effectivePath.startsWith("content://")) {
                val file = File(effectivePath)
                if (file.exists()) {
                    try {
                        bitmap = ThumbnailUtils.createVideoThumbnail(file, Size(400, 560), null)
                    } catch (_: Exception) {
                        bitmap = null
                    }
                }
            }

            if (bitmap == null) {
                val retriever = MediaMetadataRetriever()
                try {
                    if (effectivePath.startsWith("content://")) {
                        retriever.setDataSource(this, Uri.parse(effectivePath))
                    } else {
                        retriever.setDataSource(effectivePath)
                    }
                    bitmap = retriever.getFrameAtTime(
                        1_000_000L,
                        MediaMetadataRetriever.OPTION_CLOSEST_SYNC
                    ) ?: retriever.getFrameAtTime(0L)
                } finally {
                    retriever.release()
                }
            }

            val rawBitmap = bitmap ?: return false
            val maxDim = 480
            val scaled = if (rawBitmap.width > maxDim || rawBitmap.height > maxDim) {
                val ratio = minOf(
                    maxDim.toFloat() / rawBitmap.width,
                    maxDim.toFloat() / rawBitmap.height
                )
                val targetW = maxOf(1, (rawBitmap.width * ratio).toInt())
                val targetH = maxOf(1, (rawBitmap.height * ratio).toInt())
                Bitmap.createScaledBitmap(rawBitmap, targetW, targetH, true)
            } else {
                rawBitmap
            }

            val outFile = File(outputPath)
            outFile.parentFile?.mkdirs()
            FileOutputStream(outFile).use { fos ->
                scaled.compress(Bitmap.CompressFormat.JPEG, 82, fos)
            }
            if (scaled !== rawBitmap) scaled.recycle()
            rawBitmap.recycle()
            return outFile.exists() && outFile.length() > 0
        } catch (_: Exception) {
            return false
        }
    }

    private fun resizeImageToJpeg(
        bytes: ByteArray,
        outputPath: String,
        maxDim: Int,
        quality: Int,
    ): Boolean {
        return try {
            val bounds = BitmapFactory.Options().apply { inJustDecodeBounds = true }
            BitmapFactory.decodeByteArray(bytes, 0, bytes.size, bounds)
            val srcW = bounds.outWidth
            val srcH = bounds.outHeight
            if (srcW <= 0 || srcH <= 0) return false

            var sampleSize = 1
            val targetMax = maxOf(64, maxDim)
            while ((srcW / (sampleSize * 2)) >= targetMax ||
                (srcH / (sampleSize * 2)) >= targetMax
            ) {
                sampleSize *= 2
            }

            val opts = BitmapFactory.Options().apply {
                inSampleSize = sampleSize
                inPreferredConfig = Bitmap.Config.RGB_565
            }
            val decoded = BitmapFactory.decodeByteArray(bytes, 0, bytes.size, opts)
                ?: return false
            val scaled = if (decoded.width > targetMax || decoded.height > targetMax) {
                val ratio = minOf(
                    targetMax.toFloat() / decoded.width,
                    targetMax.toFloat() / decoded.height,
                )
                val targetW = maxOf(1, (decoded.width * ratio).toInt())
                val targetH = maxOf(1, (decoded.height * ratio).toInt())
                Bitmap.createScaledBitmap(decoded, targetW, targetH, true)
            } else {
                decoded
            }

            val outFile = File(outputPath)
            outFile.parentFile?.mkdirs()
            FileOutputStream(outFile).use { fos ->
                scaled.compress(Bitmap.CompressFormat.JPEG, quality.coerceIn(50, 95), fos)
            }
            if (scaled !== decoded) scaled.recycle()
            decoded.recycle()
            outFile.exists() && outFile.length() > 0
        } catch (_: Exception) {
            false
        }
    }

    private fun hasVideoPermission(): Boolean {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            val fullGranted = ContextCompat.checkSelfPermission(
                this,
                Manifest.permission.READ_MEDIA_VIDEO
            ) == PackageManager.PERMISSION_GRANTED
            if (fullGranted) return true

            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.UPSIDE_DOWN_CAKE) {
                val partialGranted = ContextCompat.checkSelfPermission(
                    this,
                    Manifest.permission.READ_MEDIA_VISUAL_USER_SELECTED
                ) == PackageManager.PERMISSION_GRANTED
                if (partialGranted) return true
            }
            return false
        }
        return ContextCompat.checkSelfPermission(
            this,
            Manifest.permission.READ_EXTERNAL_STORAGE
        ) == PackageManager.PERMISSION_GRANTED
    }

    private fun handleRequestVideoPermission(result: MethodChannel.Result) {
        if (hasVideoPermission()) {
            result.success(true)
            return
        }
        if (pendingPermissionResult != null) {
            result.success(false)
            return
        }
        pendingPermissionResult = result
        val permissions = when {
            Build.VERSION.SDK_INT >= Build.VERSION_CODES.UPSIDE_DOWN_CAKE -> arrayOf(
                Manifest.permission.READ_MEDIA_VIDEO,
                Manifest.permission.READ_MEDIA_VISUAL_USER_SELECTED
            )
            Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU -> arrayOf(
                Manifest.permission.READ_MEDIA_VIDEO
            )
            else -> arrayOf(Manifest.permission.READ_EXTERNAL_STORAGE)
        }
        ActivityCompat.requestPermissions(this, permissions, videoPermissionRequestCode)
    }

    override fun onRequestPermissionsResult(
        requestCode: Int,
        permissions: Array<out String>,
        grantResults: IntArray
    ) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
        if (requestCode == videoPermissionRequestCode) {
            val pending = pendingPermissionResult
            pendingPermissionResult = null
            pending?.success(hasVideoPermission())
        } else if (requestCode == notificationPermissionRequestCode) {
            val pending = pendingNotificationPermissionResult
            pendingNotificationPermissionResult = null
            val granted = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
                ContextCompat.checkSelfPermission(
                    this,
                    Manifest.permission.POST_NOTIFICATIONS
                ) == PackageManager.PERMISSION_GRANTED
            } else {
                true
            }
            pending?.success(granted)
        }
    }

    private fun queryMediaStoreVideos(rawFolderPath: String?): List<Map<String, Any>> {
        if (!hasVideoPermission()) return emptyList()

        val externalRoot = Environment.getExternalStorageDirectory().absolutePath.trimEnd('/')
        val normalizedFilter = normalizeFolderFilter(rawFolderPath, externalRoot)

        val projection = mutableListOf(
            MediaStore.Video.Media._ID,
            MediaStore.Video.Media.DISPLAY_NAME,
            MediaStore.Video.Media.DATA,
            MediaStore.Video.Media.SIZE,
            MediaStore.Video.Media.DURATION,
            MediaStore.Video.Media.DATE_MODIFIED,
            MediaStore.Video.Media.DATE_ADDED
        )
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            projection.add(MediaStore.Video.Media.RELATIVE_PATH)
        }

        val items = ArrayList<Map<String, Any>>()
        val sortOrder = "${MediaStore.Video.Media.DATE_MODIFIED} DESC"

        contentResolver.query(
            MediaStore.Video.Media.EXTERNAL_CONTENT_URI,
            projection.toTypedArray(),
            null,
            null,
            sortOrder
        )?.use { cursor ->
            val idIdx = cursor.getColumnIndexOrThrow(MediaStore.Video.Media._ID)
            val nameIdx = cursor.getColumnIndexOrThrow(MediaStore.Video.Media.DISPLAY_NAME)
            val dataIdx = cursor.getColumnIndex(MediaStore.Video.Media.DATA)
            val sizeIdx = cursor.getColumnIndex(MediaStore.Video.Media.SIZE)
            val durIdx = cursor.getColumnIndex(MediaStore.Video.Media.DURATION)
            val modIdx = cursor.getColumnIndex(MediaStore.Video.Media.DATE_MODIFIED)
            val addedIdx = cursor.getColumnIndex(MediaStore.Video.Media.DATE_ADDED)
            val relIdx = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
                cursor.getColumnIndex(MediaStore.Video.Media.RELATIVE_PATH)
            } else {
                -1
            }

            while (cursor.moveToNext()) {
                val id = cursor.getLong(idIdx)
                val displayName = cursor.getString(nameIdx) ?: "video_$id.mp4"
                val filePath = if (dataIdx >= 0) cursor.getString(dataIdx) ?: "" else ""
                val relDir = if (relIdx >= 0) cursor.getString(relIdx) ?: "" else ""

                if (filePath.contains("/.swipe_trash/") ||
                    relDir.contains(".swipe_trash") ||
                    displayName.startsWith(".")
                ) {
                    continue
                }

                if (normalizedFilter != null) {
                    val matchesPath = filePath.startsWith("$normalizedFilter/", ignoreCase = true) ||
                        filePath.equals(normalizedFilter, ignoreCase = true)
                    if (!matchesPath) continue
                }

                val sizeBytes = if (sizeIdx >= 0) cursor.getLong(sizeIdx) else 0L
                val durationMs = if (durIdx >= 0) cursor.getLong(durIdx) else 0L
                val modifiedSec = if (modIdx >= 0) cursor.getLong(modIdx) else 0L
                val addedSec = if (addedIdx >= 0) cursor.getLong(addedIdx) else 0L
                val effectiveSec = if (modifiedSec > 0L) modifiedSec else addedSec
                val contentUri = "${MediaStore.Video.Media.EXTERNAL_CONTENT_URI}/$id"
                val playableUri = if (filePath.isNotEmpty()) filePath else contentUri

                val relativePath = when {
                    normalizedFilter != null && filePath.length > normalizedFilter.length + 1 ->
                        filePath.substring(normalizedFilter.length + 1)
                    filePath.startsWith("$externalRoot/") ->
                        filePath.substring(externalRoot.length + 1)
                    relDir.isNotEmpty() -> "$relDir$displayName"
                    else -> displayName
                }

                val stem = displayName.substringBeforeLast('.', displayName)
                items.add(
                    mapOf(
                        "title" to stem,
                        "uri" to playableUri,
                        "relativePath" to relativePath.replace('\\', '/'),
                        "sizeBytes" to sizeBytes,
                        "durationMs" to durationMs,
                        "updatedAtMs" to (effectiveSec * 1000L)
                    )
                )
            }
        }
        return items
    }

    private fun normalizeFolderFilter(raw: String?, externalRoot: String): String? {
        var trimmed = raw?.trim()?.trimEnd('/') ?: return null
        if (trimmed.isEmpty() || trimmed == "mediastore://all") return null
        if (trimmed.startsWith("content://") && trimmed.contains("/tree/")) {
            val decoded = Uri.decode(trimmed)
            val docId = decoded.substringAfter("/tree/")
            val volume = docId.substringBefore(":")
            val sub = docId.substringAfter(":", "").trim('/')
            trimmed = if (volume.equals("primary", ignoreCase = true)) {
                if (sub.isEmpty()) externalRoot else "$externalRoot/$sub"
            } else {
                if (sub.isEmpty()) "/storage/$volume" else "/storage/$volume/$sub"
            }
        }
        if (trimmed == "/sdcard") return externalRoot
        if (trimmed.startsWith("/sdcard/")) {
            return "$externalRoot/${trimmed.removePrefix("/sdcard/")}"
        }
        return trimmed
    }

    private fun saveVideoToPublicMovies(
        tempPath: String,
        displayName: String,
        mimeType: String
    ): String {
        val srcFile = File(tempPath)
        if (!srcFile.exists() || srcFile.length() == 0L) {
            throw IllegalStateException("临时下载文件不存在或为空")
        }
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            val values = ContentValues().apply {
                put(MediaStore.Video.Media.DISPLAY_NAME, displayName)
                put(MediaStore.Video.Media.MIME_TYPE, mimeType)
                put(
                    MediaStore.Video.Media.RELATIVE_PATH,
                    "${Environment.DIRECTORY_MOVIES}/AIxPlayer"
                )
                put(MediaStore.Video.Media.IS_PENDING, 1)
            }
            val collection = MediaStore.Video.Media.getContentUri(MediaStore.VOLUME_EXTERNAL_PRIMARY)
            val uri = contentResolver.insert(collection, values)
                ?: throw IllegalStateException("无法创建系统媒体库条目")
            try {
                contentResolver.openOutputStream(uri)?.use { out ->
                    srcFile.inputStream().use { input ->
                        input.copyTo(out, bufferSize = 65536)
                    }
                } ?: throw IllegalStateException("无法打开媒体库写入流")
                values.clear()
                values.put(MediaStore.Video.Media.IS_PENDING, 0)
                contentResolver.update(uri, values, null, null)
            } catch (e: Exception) {
                contentResolver.delete(uri, null, null)
                throw e
            }
            var resolvedPath: String? = null
            contentResolver.query(
                uri,
                arrayOf(MediaStore.Video.Media.DATA),
                null,
                null,
                null
            )?.use { cursor ->
                if (cursor.moveToFirst()) {
                    val idx = cursor.getColumnIndex(MediaStore.Video.Media.DATA)
                    if (idx >= 0) resolvedPath = cursor.getString(idx)
                }
            }
            return resolvedPath?.takeIf { it.isNotEmpty() } ?: uri.toString()
        } else {
            @Suppress("DEPRECATION")
            val moviesDir = Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_MOVIES)
            val targetDir = File(moviesDir, "AIxPlayer")
            if (!targetDir.exists()) targetDir.mkdirs()
            val destFile = File(targetDir, displayName)
            srcFile.inputStream().use { input ->
                destFile.outputStream().use { out ->
                    input.copyTo(out, bufferSize = 65536)
                }
            }
            MediaScannerConnection.scanFile(
                this,
                arrayOf(destFile.absolutePath),
                arrayOf(mimeType),
                null
            )
            return destFile.absolutePath
        }
    }

    /**
     * Losslessly remuxes an MPEG-TS file (typically H.264/HEVC + AAC) into an
     * MP4 container with a complete seek index (`moov`) using Android's
     * built-in MediaExtractor and MediaMuxer. Returns false if the input
     * cannot be remuxed cleanly, allowing the caller to fall back to `.ts`.
     */
    private fun remuxTsToMp4(inputPath: String, outputPath: String): Boolean {
        val srcFile = File(inputPath)
        val outFile = File(outputPath)
        if (!srcFile.exists() || srcFile.length() == 0L) return false
        if (outFile.exists()) outFile.delete()

        var extractor: MediaExtractor? = null
        var muxer: MediaMuxer? = null
        var muxerStarted = false

        try {
            extractor = MediaExtractor().apply { setDataSource(srcFile.absolutePath) }
            muxer = MediaMuxer(outFile.absolutePath, MediaMuxer.OutputFormat.MUXER_OUTPUT_MPEG_4)

            val trackMap = HashMap<Int, Int>()
            var hasVideoTrack = false
            var maxBufferSize = 1024 * 1024 // 1 MB initial buffer

            for (i in 0 until extractor.trackCount) {
                val format = extractor.getTrackFormat(i)
                val mime = format.getString(MediaFormat.KEY_MIME) ?: continue
                val isVideo = mime.startsWith("video/")
                val isAudio = mime.startsWith("audio/")
                if (!isVideo && !isAudio) continue

                try {
                    val outTrack = muxer.addTrack(format)
                    trackMap[i] = outTrack
                    extractor.selectTrack(i)
                    if (isVideo) hasVideoTrack = true
                    if (format.containsKey(MediaFormat.KEY_MAX_INPUT_SIZE)) {
                        val trackMax = format.getInteger(MediaFormat.KEY_MAX_INPUT_SIZE)
                        if (trackMax > maxBufferSize) maxBufferSize = trackMax
                    }
                } catch (_: Exception) {
                    // Skip tracks not supported by MediaMuxer MP4 format.
                }
            }

            if (!hasVideoTrack || trackMap.isEmpty()) {
                return false
            }

            muxer.start()
            muxerStarted = true

            var buffer = ByteBuffer.allocateDirect(maxBufferSize)
            val bufferInfo = MediaCodec.BufferInfo()
            val lastTrackTimeUs = HashMap<Int, Long>()
            var samplesWritten = 0

            while (true) {
                val sampleTrack = extractor.sampleTrackIndex
                if (sampleTrack < 0) break

                val outTrack = trackMap[sampleTrack]
                if (outTrack == null) {
                    extractor.advance()
                    continue
                }

                val sampleSize = extractor.sampleSize
                if (sampleSize > buffer.capacity()) {
                    val newCap = maxOf(sampleSize.toInt(), buffer.capacity() * 2)
                    buffer = ByteBuffer.allocateDirect(newCap)
                }

                buffer.clear()
                val readSize = extractor.readSampleData(buffer, 0)
                if (readSize < 0) break

                val rawTimeUs = extractor.sampleTime
                val prevTimeUs = lastTrackTimeUs[outTrack]
                val safeTimeUs = when {
                    rawTimeUs < 0L -> prevTimeUs ?: 0L
                    prevTimeUs != null && rawTimeUs < prevTimeUs -> prevTimeUs
                    else -> rawTimeUs
                }
                lastTrackTimeUs[outTrack] = safeTimeUs

                bufferInfo.offset = 0
                bufferInfo.size = readSize
                bufferInfo.presentationTimeUs = safeTimeUs
                val flags = extractor.sampleFlags
                bufferInfo.flags = if ((flags and MediaExtractor.SAMPLE_FLAG_SYNC) != 0) {
                    MediaCodec.BUFFER_FLAG_KEY_FRAME
                } else {
                    0
                }

                muxer.writeSampleData(outTrack, buffer, bufferInfo)
                samplesWritten++
                extractor.advance()
            }

            if (samplesWritten == 0) return false
            muxer.stop()
            muxerStarted = false
            return outFile.exists() && outFile.length() > 0L
        } catch (_: Exception) {
            if (outFile.exists()) outFile.delete()
            return false
        } finally {
            try {
                if (muxerStarted) muxer?.stop()
            } catch (_: Exception) {}
            try {
                muxer?.release()
            } catch (_: Exception) {}
            try {
                extractor?.release()
            } catch (_: Exception) {}
            if (!muxerStarted && (!outFile.exists() || outFile.length() == 0L)) {
                outFile.delete()
            }
        }
    }

    private fun resolvePhysicalVideoPath(rawPath: String): String? {
        val trimmed = rawPath.trim()
        if (trimmed.isEmpty()) return null
        if (trimmed.startsWith("file://")) {
            return Uri.parse(trimmed).path
        }
        if (!trimmed.startsWith("content://")) {
            return trimmed
        }
        return try {
            val projection = arrayOf(MediaStore.Video.Media.DATA)
            contentResolver.query(Uri.parse(trimmed), projection, null, null, null)?.use { cursor ->
                if (cursor.moveToFirst()) {
                    val idx = cursor.getColumnIndex(MediaStore.Video.Media.DATA)
                    if (idx >= 0) cursor.getString(idx) else null
                } else {
                    null
                }
            }
        } catch (_: Exception) {
            null
        }
    }

    private fun moveLocalVideoFile(
        rawSourcePath: String,
        rawTargetDir: String,
        rawFileName: String,
        overwrite: Boolean,
    ): Map<String, Any> {
        if (!hasAllFilesAccessPermission()) {
            return mapOf(
                "ok" to false,
                "needsPermission" to true,
                "errorCode" to "NEED_ALL_FILES_ACCESS",
                "message" to "All files access permission is required to move local videos.",
            )
        }
        val srcResolved = resolvePhysicalVideoPath(rawSourcePath)
        if (srcResolved.isNullOrBlank()) {
            return mapOf(
                "ok" to false,
                "errorCode" to "INVALID_SOURCE",
                "message" to "Unable to resolve source video path.",
            )
        }
        val srcFile = File(srcResolved)
        if (!srcFile.exists() || !srcFile.isFile) {
            return mapOf(
                "ok" to false,
                "errorCode" to "SOURCE_NOT_FOUND",
                "message" to "Source file does not exist: $srcResolved",
            )
        }
        val targetDir = File(rawTargetDir.trim())
        if (!targetDir.exists() && !targetDir.mkdirs()) {
            return mapOf(
                "ok" to false,
                "errorCode" to "MKDIR_FAILED",
                "message" to "Failed to create target directory: ${targetDir.absolutePath}",
            )
        }
        val finalName = rawFileName.trim().ifEmpty { srcFile.name }
        val dstFile = File(targetDir, finalName)
        if (srcFile.absolutePath == dstFile.absolutePath) {
            return mapOf(
                "ok" to true,
                "skipped" to true,
                "destPath" to dstFile.absolutePath,
                "finalFileName" to finalName,
            )
        }
        if (dstFile.exists() && !overwrite) {
            return mapOf(
                "ok" to false,
                "errorCode" to "DEST_EXISTS",
                "message" to "Destination file already exists.",
            )
        }
        if (dstFile.exists() && overwrite) {
            dstFile.delete()
        }

        val moved = try {
            if (srcFile.renameTo(dstFile)) {
                true
            } else {
                srcFile.inputStream().use { input ->
                    FileOutputStream(dstFile).use { output ->
                        input.copyTo(output)
                        output.fd.sync()
                    }
                }
                if (dstFile.exists() && dstFile.length() == srcFile.length()) {
                    srcFile.delete()
                } else {
                    dstFile.delete()
                    false
                }
            }
        } catch (e: Exception) {
            return mapOf(
                "ok" to false,
                "errorCode" to "MOVE_FAILED",
                "message" to (e.message ?: "Failed to move file."),
            )
        }

        if (!moved) {
            return mapOf(
                "ok" to false,
                "errorCode" to "MOVE_FAILED",
                "message" to "Unable to move file to destination.",
            )
        }

        MediaScannerConnection.scanFile(
            this,
            arrayOf(srcFile.absolutePath, dstFile.absolutePath),
            null,
            null,
        )
        return mapOf(
            "ok" to true,
            "skipped" to false,
            "destPath" to dstFile.absolutePath,
            "finalFileName" to dstFile.name,
        )
    }
}
