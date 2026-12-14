import 'dart:convert';
import 'dart:typed_data';

import 'package:http/http.dart' as http;

import '../models/tag_category.dart';
import '../storage/media_stats_repository.dart';

const String _kEnvLlmBaseUrl = String.fromEnvironment('DEV_LLM_BASE_URL');
const String _kEnvLlmModel = String.fromEnvironment('DEV_LLM_MODEL');
const String _kEnvLlmApiKey = String.fromEnvironment('DEV_LLM_API_KEY');

/// Configuration for a user-supplied (BYOK) local/LAN OpenAI-compatible LLM
/// server such as Ollama, LM Studio, or vLLM.
class LocalLlmConfig {
  const LocalLlmConfig({
    String? baseUrl,
    String? modelName,
    String? apiKey,
  })  : baseUrl = baseUrl ??
            (_kEnvLlmBaseUrl != ''
                ? _kEnvLlmBaseUrl
                : 'http://192.168.1.100:11434/v1'),
        modelName = modelName ??
            (_kEnvLlmModel != '' ? _kEnvLlmModel : 'qwen2.5-vl:7b'),
        apiKey = apiKey ?? _kEnvLlmApiKey;

  final String baseUrl;
  final String modelName;
  final String apiKey;

  LocalLlmConfig copyWith({
    String? baseUrl,
    String? modelName,
    String? apiKey,
  }) {
    return LocalLlmConfig(
      baseUrl: baseUrl ?? this.baseUrl,
      modelName: modelName ?? this.modelName,
      apiKey: apiKey ?? this.apiKey,
    );
  }
}

/// Structured auto-tagging result produced by a local multimodal model.
class AiTagResult {
  const AiTagResult({
    required this.summary,
    required this.tags,
  });

  final String summary;
  final List<String> tags;
}

/// Privacy-first OpenAI-compatible HTTP client for LAN-local LLM servers.
///
/// Batch operations enforce a configurable [batchDelay] (default 1 second)
/// between consecutive requests to avoid overloading local Ollama/vLLM engines.
class LocalLlmClient {
  LocalLlmClient({http.Client? httpClient})
      : _http = httpClient ?? http.Client();

  final http.Client _http;

  String _normalizedBase(String baseUrl) {
    final trimmed = baseUrl.trim();
    return trimmed.endsWith('/') ? trimmed.substring(0, trimmed.length - 1) : trimmed;
  }

  Map<String, String> _headers(String apiKey) {
    final headers = <String, String>{
      'Content-Type': 'application/json',
    };
    if (apiKey.trim().isNotEmpty) {
      headers['Authorization'] = 'Bearer ${apiKey.trim()}';
    }
    return headers;
  }

  /// Tests connectivity by querying `GET <baseUrl>/models`.
  Future<(bool ok, String message)> testConnection(LocalLlmConfig config) async {
    try {
      final uri = Uri.parse('${_normalizedBase(config.baseUrl)}/models');
      final response = await _http
          .get(uri, headers: _headers(config.apiKey))
          .timeout(const Duration(seconds: 8));
      if (response.statusCode >= 200 && response.statusCode < 300) {
        return (true, '连接成功 (HTTP ${response.statusCode})');
      }
      return (false, '服务返回异常状态码: HTTP ${response.statusCode}');
    } catch (e) {
      return (false, '连接失败: $e');
    }
  }

  /// Sends one or more extracted JPEG keyframes to a local multimodal model
  /// and parses structured `{summary, tags}` JSON output, respecting
  /// [classificationMode] and [allowedCategories].
  Future<AiTagResult> tagVideoKeyframes({
    required LocalLlmConfig config,
    required String title,
    required List<Uint8List> jpegFrames,
    AiClassificationMode classificationMode = AiClassificationMode.preferExisting,
    Map<String, List<String>> allowedCategories = const {},
  }) async {
    final uri = Uri.parse('${_normalizedBase(config.baseUrl)}/chat/completions');
    final promptText = buildTagPrompt(
      title: title,
      classificationMode: classificationMode,
      allowedCategories: allowedCategories,
    );
    final contentParts = <Map<String, dynamic>>[
      {
        'type': 'text',
        'text': promptText,
      },
      for (final frame in jpegFrames)
        {
          'type': 'image_url',
          'image_url': {
            'url': 'data:image/jpeg;base64,${base64Encode(frame)}',
          },
        },
    ];

    final response = await _http
        .post(
          uri,
          headers: _headers(config.apiKey),
          body: jsonEncode({
            'model': config.modelName,
            'temperature': 0.2,
            'messages': [
              {'role': 'user', 'content': contentParts},
            ],
          }),
        )
        .timeout(const Duration(seconds: 60));

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw http.ClientException(
        'Local LLM error HTTP ${response.statusCode}: ${response.body}',
        uri,
      );
    }

    final decoded =
        jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
    final choices = decoded['choices'] as List<dynamic>? ?? const [];
    final rawText = choices.isNotEmpty
        ? ((choices.first as Map<String, dynamic>)['message']
                as Map<String, dynamic>)['content']
            .toString()
        : '';

    final parsed = _parseTagResponse(rawText);
    return AiTagResult(
      summary: parsed.summary,
      tags: applyClassificationPolicy(
        rawTags: parsed.tags,
        mode: classificationMode,
        allowedCategories: allowedCategories,
      ),
    );
  }

  /// Builds the prompt sent to the multimodal LLM according to
  /// [classificationMode] and [allowedCategories].
  static String buildTagPrompt({
    required String title,
    required AiClassificationMode classificationMode,
    required Map<String, List<String>> allowedCategories,
  }) {
    final hasAllowed = allowedCategories.values.any((list) => list.isNotEmpty);
    final taxonomyBuffer = StringBuffer();
    if (hasAllowed) {
      for (final entry in allowedCategories.entries) {
        if (entry.value.isEmpty) continue;
        taxonomyBuffer.writeln('【${entry.key}】：${entry.value.join('、')}');
      }
    }

    return switch (classificationMode) {
      AiClassificationMode.strict => hasAllowed
          ? '请根据视频标题“$title”和抽帧画面，输出严格 JSON 格式：{"summary":"一句话中文简介","tags":["标签1","标签2"]}，不要输出多余说明。\n'
              '重要规则：你必须严格只能从以下预设分类与标签中选择 1~3 个最匹配的标签，绝对禁止创造列表之外的新标签；若均不匹配请返回 "tags":[]。\n'
              '可选分类与标签：\n$taxonomyBuffer'
          : '请根据视频标题“$title”和抽帧画面，输出严格 JSON 格式：{"summary":"一句话中文简介","tags":[]}，不要输出多余说明。当前为严格限定模式且暂无预设标签，请勿生成任何标签。',
      AiClassificationMode.preferExisting => hasAllowed
          ? '请根据视频标题“$title”和抽帧画面，输出严格 JSON 格式：{"summary":"一句话中文简介","tags":["标签1","标签2","标签3"]}，不要输出多余说明。\n'
              '归类规则：请优先从以下已有分类与标签中选择匹配的标签；仅当现有标签明显无法覆盖核心特征时，才可额外补充 1~2 个简短中文新标签。\n'
              '已有分类与标签：\n$taxonomyBuffer'
          : '请根据视频标题“$title”和抽帧画面，输出严格 JSON 格式：{"summary":"一句话中文简介","tags":["标签1","标签2","标签3"]}，不要输出多余说明。',
      AiClassificationMode.free =>
        '请根据视频标题“$title”和抽帧画面，输出严格 JSON 格式：{"summary":"一句话中文简介","tags":["标签1","标签2","标签3"]}，不要输出多余说明。',
    };
  }

  /// Enforces [mode] on parsed model output tags:
  /// - [AiClassificationMode.strict]: drops any tag not in [allowedCategories],
  ///   preserving canonical casing.
  /// - [AiClassificationMode.preferExisting]: normalizes casing for existing
  ///   tags while retaining new suggestions.
  /// - [AiClassificationMode.free]: sanitizes and deduplicates as-is.
  static List<String> applyClassificationPolicy({
    required List<String> rawTags,
    required AiClassificationMode mode,
    required Map<String, List<String>> allowedCategories,
  }) {
    final sanitized = sanitizeMediaTags(rawTags);
    final canonicalByLower = <String, String>{};
    for (final list in allowedCategories.values) {
      for (final tag in sanitizeMediaTags(list)) {
        canonicalByLower.putIfAbsent(tag.toLowerCase(), () => tag);
      }
    }

    if (mode == AiClassificationMode.strict) {
      if (canonicalByLower.isEmpty) return const [];
      final filtered = <String>[];
      for (final tag in sanitized) {
        final match = canonicalByLower[tag.toLowerCase()];
        if (match != null) {
          filtered.add(match);
        }
      }
      return sanitizeMediaTags(filtered);
    }

    if (mode == AiClassificationMode.preferExisting &&
        canonicalByLower.isNotEmpty) {
      final normalized = sanitized
          .map((t) => canonicalByLower[t.toLowerCase()] ?? t)
          .toList(growable: false);
      return sanitizeMediaTags(normalized);
    }

    return sanitized;
  }

  /// Runs batch tagging sequentially with a mandatory [batchDelay] between
  /// calls to protect local inference servers from overload.
  Future<Map<String, AiTagResult>> batchTag({
    required LocalLlmConfig config,
    required List<({String itemId, String title, List<Uint8List> frames})> jobs,
    Duration batchDelay = const Duration(seconds: 1),
  }) async {
    final results = <String, AiTagResult>{};
    for (var i = 0; i < jobs.length; i++) {
      final job = jobs[i];
      results[job.itemId] = await tagVideoKeyframes(
        config: config,
        title: job.title,
        jpegFrames: job.frames,
      );
      if (i + 1 < jobs.length) {
        await Future<void>.delayed(batchDelay);
      }
    }
    return results;
  }

  AiTagResult _parseTagResponse(String raw) {
    final start = raw.indexOf('{');
    final end = raw.lastIndexOf('}');
    if (start != -1 && end > start) {
      try {
        final obj = jsonDecode(raw.substring(start, end + 1)) as Map<String, dynamic>;
        final summary = (obj['summary'] ?? '').toString().trim();
        final rawTags = obj['tags'];
        final tags = rawTags is List
            ? rawTags
                .map((e) => e.toString().trim())
                .where((e) => e.isNotEmpty)
                .toList(growable: false)
            : const <String>[];
        return AiTagResult(summary: summary, tags: tags);
      } catch (_) {}
    }
    return AiTagResult(summary: raw.trim(), tags: const []);
  }

  /// Uses the configured LLM to design a two-tier category -> tags template
  /// tailored to [libraryDescription] and optional [sampleTitles]/[sampleTags].
  Future<List<TagCategory>> generateTaxonomyTemplate({
    required LocalLlmConfig config,
    required String libraryDescription,
    List<String> sampleTags = const [],
    List<String> sampleTitles = const [],
  }) async {
    final uri = Uri.parse('${_normalizedBase(config.baseUrl)}/chat/completions');
    final contextParts = <String>[];
    if (libraryDescription.trim().isNotEmpty) {
      contextParts.add('用户库描述：${libraryDescription.trim()}');
    }
    if (sampleTags.isNotEmpty) {
      contextParts.add('现有参考标签：${sampleTags.take(25).join('、')}');
    }
    if (sampleTitles.isNotEmpty) {
      contextParts.add('部分视频标题：${sampleTitles.take(15).join('；')}');
    }
    final prompt =
        '请为视频媒体库设计一套清晰的“分类组 → 标签”两级管理模板。\n'
        '${contextParts.isEmpty ? '请设计通用且实用的影视/短视频分类方案。' : contextParts.join('\n')}\n'
        '要求：\n'
        '1. 输出 3~5 个常用分类组，每组包含 4~8 个简短中文标签。\n'
        '2. 必须严格输出合法 JSON，格式如下，不要输出任何额外说明：\n'
        '{"categories":[{"name":"题材","tags":["动作","科幻","悬疑"]}]}';

    final response = await _http
        .post(
          uri,
          headers: _headers(config.apiKey),
          body: jsonEncode({
            'model': config.modelName,
            'temperature': 0.3,
            'messages': [
              {'role': 'user', 'content': prompt},
            ],
          }),
        )
        .timeout(const Duration(seconds: 60));

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw http.ClientException(
        'LLM error HTTP ${response.statusCode}: ${response.body}',
        uri,
      );
    }

    final decoded =
        jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
    final choices = decoded['choices'] as List<dynamic>? ?? const [];
    final rawText = choices.isNotEmpty
        ? ((choices.first as Map<String, dynamic>)['message']
                as Map<String, dynamic>)['content']
            .toString()
        : '';

    return parseGeneratedCategories(rawText);
  }

  /// Parses `{"categories":[{"name":"...","tags":[...]}]}` into [TagCategory]s.
  static List<TagCategory> parseGeneratedCategories(String raw) {
    final start = raw.indexOf('{');
    final end = raw.lastIndexOf('}');
    if (start == -1 || end <= start) return const [];
    try {
      final obj =
          jsonDecode(raw.substring(start, end + 1)) as Map<String, dynamic>;
      final rawCats = obj['categories'];
      if (rawCats is! List) return const [];
      final result = <TagCategory>[];
      final seenNames = <String>{};
      for (var i = 0; i < rawCats.length; i++) {
        final item = rawCats[i];
        if (item is! Map) continue;
        final name = (item['name'] ?? '').toString().trim();
        if (name.isEmpty ||
            name == TagTaxonomy.ungroupedName ||
            !seenNames.add(name.toLowerCase())) {
          continue;
        }
        final rawTags = item['tags'];
        final tags = rawTags is List
            ? sanitizeMediaTags(rawTags.map((e) => e.toString()))
            : const <String>[];
        final color = TagTaxonomy
            .paletteColors[result.length % TagTaxonomy.paletteColors.length];
        result.add(
          TagCategory(
            id: 'cat_ai_${DateTime.now().microsecondsSinceEpoch}_$i',
            name: name,
            colorValue: color,
            aiEnabled: true,
            tags: tags,
          ),
        );
      }
      return List<TagCategory>.unmodifiable(result);
    } catch (_) {
      return const [];
    }
  }

  /// Parses a natural-language video search query into structured filter &
  /// semantic expansion JSON using the configured LLM.
  Future<Map<String, dynamic>> parseSearchIntent({
    required LocalLlmConfig config,
    required String query,
    Map<String, List<String>> availableCategories = const {},
  }) async {
    final uri = Uri.parse('${_normalizedBase(config.baseUrl)}/chat/completions');
    final catBuffer = StringBuffer();
    for (final entry in availableCategories.entries) {
      if (entry.value.isEmpty) continue;
      catBuffer.writeln('【${entry.key}】：${entry.value.join('、')}');
    }

    final prompt =
        '你是一个本地视频库语义搜片助手。请将用户的自然语言搜片需求解析为结构化检索条件，并扩展 2~6 个相关近义词/场景词。\n'
        '用户需求：“$query”\n'
        '${catBuffer.isNotEmpty ? '现有分类与标签：\n$catBuffer' : ''}'
        '请严格输出合法 JSON，不要输出多余说明：\n'
        '{"keywords":["关键词1","近义词2"],"tags":["匹配的标签"],"favoritesOnly":null,"sourceType":null,"minDurationMinutes":null,"maxDurationMinutes":null,"recentDays":null,"sort":"relevance"}\n'
        '说明：favoritesOnly 为 true/false/null；sourceType 为 "local"/"network"/null；sort 可选 "relevance"/"newest"/"mostPlayed"/"longest"。';

    final response = await _http
        .post(
          uri,
          headers: _headers(config.apiKey),
          body: jsonEncode({
            'model': config.modelName,
            'temperature': 0.1,
            'messages': [
              {'role': 'user', 'content': prompt},
            ],
          }),
        )
        .timeout(const Duration(seconds: 20));

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw http.ClientException(
        'LLM search intent error HTTP ${response.statusCode}',
        uri,
      );
    }

    final decoded =
        jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
    final choices = decoded['choices'] as List<dynamic>? ?? const [];
    final rawText = choices.isNotEmpty
        ? ((choices.first as Map<String, dynamic>)['message']
                as Map<String, dynamic>)['content']
            .toString()
        : '';
    return _extractJsonObject(rawText);
  }

  /// Uses the configured LLM to semantically rerank candidate videos and
  /// explain why each matches [query].
  Future<List<({String id, String reason})>> rerankSearchCandidates({
    required LocalLlmConfig config,
    required String query,
    required List<({String id, String title, String summary, List<String> tags})>
        candidates,
  }) async {
    if (candidates.isEmpty) return const [];
    final uri = Uri.parse('${_normalizedBase(config.baseUrl)}/chat/completions');
    final listJson = jsonEncode([
      for (final c in candidates.take(25))
        {
          'id': c.id,
          'title': c.title,
          if (c.summary.isNotEmpty) 'summary': c.summary,
          if (c.tags.isNotEmpty) 'tags': c.tags,
        },
    ]);

    final prompt =
        '用户想找：“$query”\n'
        '以下是候选视频元数据列表：\n$listJson\n'
        '请挑选真正符合用户描述的视频，按匹配度从高到低排序，并为每个视频写一句简短中文命中理由（15字以内）。\n'
        '严格输出合法 JSON：{"matches":[{"id":"视频id","reason":"命中理由"}]}，不要输出多余说明。';

    final response = await _http
        .post(
          uri,
          headers: _headers(config.apiKey),
          body: jsonEncode({
            'model': config.modelName,
            'temperature': 0.1,
            'messages': [
              {'role': 'user', 'content': prompt},
            ],
          }),
        )
        .timeout(const Duration(seconds: 25));

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw http.ClientException(
        'LLM rerank error HTTP ${response.statusCode}',
        uri,
      );
    }

    final decoded =
        jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
    final choices = decoded['choices'] as List<dynamic>? ?? const [];
    final rawText = choices.isNotEmpty
        ? ((choices.first as Map<String, dynamic>)['message']
                as Map<String, dynamic>)['content']
            .toString()
        : '';

    final obj = _extractJsonObject(rawText);
    final rawMatches = obj['matches'];
    if (rawMatches is! List) return const [];
    final results = <({String id, String reason})>[];
    for (final m in rawMatches) {
      if (m is! Map) continue;
      final id = (m['id'] ?? '').toString().trim();
      final reason = (m['reason'] ?? '').toString().trim();
      if (id.isNotEmpty) {
        results.add((id: id, reason: reason));
      }
    }
    return results;
  }

  /// Picks up to 15 recommended video IDs with concise reasons from a compact
  /// candidate pool based on [topPreferredTags]. Designed to use minimal tokens
  /// and pair with a 24h local cache.
  Future<List<({String id, String reason})>> recommendFromCandidates({
    required LocalLlmConfig config,
    required List<String> topPreferredTags,
    required List<({String id, String title, String summary, List<String> tags})>
        candidates,
  }) async {
    if (candidates.isEmpty) return const [];
    final uri = Uri.parse('${_normalizedBase(config.baseUrl)}/chat/completions');
    final compactCandidates = jsonEncode([
      for (final c in candidates.take(40))
        {
          'id': c.id,
          't': c.title,
          if (c.tags.isNotEmpty) 'g': c.tags.take(4).toList(),
          if (c.summary.isNotEmpty)
            's': c.summary.length > 36
                ? c.summary.substring(0, 36)
                : c.summary,
        },
    ]);

    final prompt =
        '用户偏好标签：${topPreferredTags.isEmpty ? '暂无明显偏好，选精彩有趣的' : topPreferredTags.take(10).join('、')}\n'
        '候选池：$compactCandidates\n'
        '请挑选最多 15 部最值得推荐的视频，返回严格 JSON（reason 控制在 12 字内）：\n'
        '{"picks":[{"id":"视频id","reason":"推荐理由"}]}';

    final response = await _http
        .post(
          uri,
          headers: _headers(config.apiKey),
          body: jsonEncode({
            'model': config.modelName,
            'temperature': 0.3,
            'messages': [
              {'role': 'user', 'content': prompt},
            ],
          }),
        )
        .timeout(const Duration(seconds: 25));

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw http.ClientException(
        'LLM recommend error HTTP ${response.statusCode}',
        uri,
      );
    }

    final decoded =
        jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
    final choices = decoded['choices'] as List<dynamic>? ?? const [];
    final rawText = choices.isNotEmpty
        ? ((choices.first as Map<String, dynamic>)['message']
                as Map<String, dynamic>)['content']
            .toString()
        : '';

    final obj = _extractJsonObject(rawText);
    final rawPicks = obj['picks'];
    if (rawPicks is! List) return const [];
    final results = <({String id, String reason})>[];
    for (final p in rawPicks) {
      if (p is! Map) continue;
      final id = (p['id'] ?? '').toString().trim();
      final reason = (p['reason'] ?? '').toString().trim();
      if (id.isNotEmpty) {
        results.add((id: id, reason: reason));
      }
    }
    return results;
  }

  /// Strips noisy `<style>`, `<script>`, `<svg>`, and comments from [rawHtml]
  /// so page samples fit comfortably inside local LLM context windows.
  static String compactPageSample(String rawHtml, {int maxLength = 6000}) {
    var cleaned = rawHtml
        .replaceAll(RegExp(r'<script\b[^>]*>[\s\S]*?</script>', caseSensitive: false), ' ')
        .replaceAll(RegExp(r'<style\b[^>]*>[\s\S]*?</style>', caseSensitive: false), ' ')
        .replaceAll(RegExp(r'<svg\b[^>]*>[\s\S]*?</svg>', caseSensitive: false), ' ')
        .replaceAll(RegExp(r'<!--[\s\S]*?-->'), ' ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
    if (cleaned.length > maxLength) {
      cleaned = cleaned.substring(0, maxLength);
    }
    return cleaned;
  }

  /// Generates or repairs a `ScriptMediaSource` JS plugin or `RemoteFeedSource`
  /// configuration from a target URL and fetched page/API sample.
  Future<({
    String mode,
    String scriptCode,
    String format,
    Map<String, String> headers,
    String explanation,
  })> generateOrRepairSourceScript({
    required LocalLlmConfig config,
    required String targetUrl,
    required String samplePayload,
    String existingScript = '',
    String lastError = '',
  }) async {
    final uri = Uri.parse('${_normalizedBase(config.baseUrl)}/chat/completions');
    final compactSample = compactPageSample(samplePayload);

    final buffer = StringBuffer()
      ..writeln('你是跨平台视频播放器扩展脚本专家。请根据目标网址与页面/接口样本，生成或修复扩展脚本。')
      ..writeln('目标网址：$targetUrl')
      ..writeln('页面/接口样本：$compactSample');
    if (existingScript.trim().isNotEmpty) {
      buffer.writeln('已有旧脚本（请在此基础上修复）：\n$existingScript');
    }
    if (lastError.trim().isNotEmpty) {
      buffer.writeln('上次沙箱试跑报错（请针对性修正）：\n$lastError');
    }
    buffer.writeln('''
若目标网址本身已是标准 M3U 或 JSON/苹果CMS 接口，可返回 mode="remoteFeed"；若需要网页抓取/正则提取，请返回 mode="script"，并严格遵循以下 JS 契约：
- 仅可调用全局异步函数 `httpGet(url, headers)` 与 `httpPost(url, body, headers)`（返回 `{status, headers, body}`）。
- 必须导出 `async function fetchFeed(page, category)`，返回数组 `[{ id, title, posterUrl, playUrl, headers, tags }]`。
- 可选导出 `async function search(keyword, page)` 与 `async function resolvePlayUrl(item)`。
请仅返回严格 JSON（不要 markdown 代码块）：
{"mode":"script","scriptCode":"JS源码","format":"auto","headers":{},"explanation":"简短中文说明"}''');

    final response = await _http
        .post(
          uri,
          headers: _headers(config.apiKey),
          body: jsonEncode({
            'model': config.modelName,
            'temperature': 0.2,
            'messages': [
              {'role': 'user', 'content': buffer.toString()},
            ],
          }),
        )
        .timeout(const Duration(seconds: 40));

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw http.ClientException(
        'LLM script generation error HTTP ${response.statusCode}',
        uri,
      );
    }

    final decoded =
        jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
    final choices = decoded['choices'] as List<dynamic>? ?? const [];
    final rawText = choices.isNotEmpty
        ? ((choices.first as Map<String, dynamic>)['message']
                as Map<String, dynamic>)['content']
            .toString()
        : '';

    final obj = _extractJsonObject(rawText);
    final mode = (obj['mode'] ?? 'script').toString().trim();
    final scriptCode = (obj['scriptCode'] ?? '').toString();
    final format = (obj['format'] ?? 'auto').toString().trim();
    final explanation = (obj['explanation'] ?? '').toString().trim();
    final headers = <String, String>{};
    if (obj['headers'] is Map) {
      (obj['headers'] as Map).forEach((k, v) {
        final key = k.toString().trim();
        final val = v?.toString().trim() ?? '';
        if (key.isNotEmpty && val.isNotEmpty) headers[key] = val;
      });
    }
    return (
      mode: mode == 'remoteFeed' ? 'remoteFeed' : 'script',
      scriptCode: scriptCode,
      format: format,
      headers: headers,
      explanation: explanation,
    );
  }

  static Map<String, dynamic> _extractJsonObject(String raw) {
    final start = raw.indexOf('{');
    final end = raw.lastIndexOf('}');
    if (start == -1 || end <= start) return const {};
    try {
      final decoded = jsonDecode(raw.substring(start, end + 1));
      if (decoded is Map<String, dynamic>) return decoded;
    } catch (_) {}
    return const {};
  }
}
