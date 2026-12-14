package dev.openswipe.swipe_nas_player

import android.Manifest
import android.content.ContentUris
import android.content.ContentValues
import android.content.Intent
import android.content.pm.PackageManager
import android.graphics.Bitmap
import android.media.MediaMetadataRetriever
import android.media.MediaScannerConnection
import android.media.ThumbnailUtils
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.os.Environment
import android.provider.MediaStore
import android.provider.Settings
import android.util.Size
import android.view.WindowManager
import androidx.core.app.ActivityCompat
import androidx.core.content.ContextCompat
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.File
import java.io.FileOutputStream

class MainActivity : FlutterFragmentActivity() {
    private val privacyChannel = "dev.openswipe.swipe_nas_player/privacy"
    private val localMediaChannel = "dev.openswipe.swipe_nas_player/local_media"
    private val downloadServiceChannel = "dev.openswipe.swipe_nas_player/download_service"
    private val videoPermissionRequestCode = 4102
    private val notificationPermissionRequestCode = 4104
    private val trashRequestCode = 4103

    private var pendingPermissionResult: MethodChannel.Result? = null
    private var pendingNotificationPermissionResult: MethodChannel.Result? = null
    private var pendingTrashResult: MethodChannel.Result? = null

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
                        val title = call.argument<String>("title") ?: "正在下载视频"
                        val progress = call.argument<Int>("progress") ?: -1
                        val activeCount = call.argument<Int>("activeCount") ?: 1
                        val intent = Intent(this, DownloadForegroundService::class.java).apply {
                            action = DownloadForegroundService.ACTION_START_OR_UPDATE
                            putExtra(DownloadForegroundService.EXTRA_TITLE, title)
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
                    "openCastSettings" -> {
                        val opened = openSystemCastSettings()
                        result.success(opened)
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
                    else -> result.notImplemented()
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
            MediaStore.Video.Media.DATE_MODIFIED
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
                        "updatedAtMs" to (modifiedSec * 1000L)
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
                    "${Environment.DIRECTORY_MOVIES}/SwipeNasPlayer"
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
            val targetDir = File(moviesDir, "SwipeNasPlayer")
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
}
