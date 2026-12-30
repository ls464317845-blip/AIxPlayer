import 'dart:convert';
import 'dart:typed_data';

import 'package:http/http.dart' as http;

import '../l10n/app_localizations.dart';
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
  LocalLlmClient({
    http.Client? httpClient,
    this.localeCodeProvider,
    this.outputLanguageProvider,
  }) : _http = httpClient ?? http.Client();

  final http.Client _http;
  final String Function()? localeCodeProvider;
  final String Function()? outputLanguageProvider;

  String _resolveOutputLanguage([String? override]) {
    if (override != null && override.trim().isNotEmpty) return override.trim();
    final provided = outputLanguageProvider?.call();
    if (provided != null && provided.trim().isNotEmpty) return provided.trim();
    final code = localeCodeProvider?.call();
    if (code != null && code.trim().isNotEmpty) {
      return llmOutputLanguageName(code);
    }
    return 'Simplified Chinese (简体中文)';
  }

  AppLocalizations _resolveL10n() {
    final code = localeCodeProvider?.call() ?? 'zh_CN';
    return AppLocalizations.fromLocaleCode(code);
  }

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
    final l10n = _resolveL10n();
    try {
      final uri = Uri.parse('${_normalizedBase(config.baseUrl)}/models');
      final response = await _http
          .get(uri, headers: _headers(config.apiKey))
          .timeout(const Duration(seconds: 8));
      if (response.statusCode >= 200 && response.statusCode < 300) {
        return (true, l10n.s.llmTestConnected('${response.statusCode}'));
      }
      return (false, l10n.s.llmTestBadStatus('${response.statusCode}'));
    } catch (e) {
      return (false, l10n.s.llmTestFailed('$e'));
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
    String? outputLanguage,
  }) async {
    final uri = Uri.parse('${_normalizedBase(config.baseUrl)}/chat/completions');
    final promptText = buildTagPrompt(
      title: title,
      classificationMode: classificationMode,
      allowedCategories: allowedCategories,
      outputLanguage: _resolveOutputLanguage(outputLanguage),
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
    String outputLanguage = 'Simplified Chinese (简体中文)',
  }) {
    final hasAllowed = allowedCategories.values.any((list) => list.isNotEmpty);
    final taxonomyBuffer = StringBuffer();
    if (hasAllowed) {
      for (final entry in allowedCategories.entries) {
        if (entry.value.isEmpty) continue;
        taxonomyBuffer.writeln('【${entry.key}】：${entry.value.join('、')}');
      }
    }
    final langRule =
        '\nOutput language requirement: write "summary" and any newly created tags in $outputLanguage.';

    return switch (classificationMode) {
      AiClassificationMode.strict => hasAllowed
          ? 'Analyze the video title "$title" and keyframes. Return strict JSON only: {"summary":"one-sentence summary","tags":["tag1","tag2"]}.\n'
              'STRICT RULE: You may only pick 1–3 matching tags from the preset list below. Never invent new tags. Return "tags":[] if none match.\n'
              'Allowed categories and tags:\n$taxonomyBuffer$langRule'
          : 'Analyze the video title "$title" and keyframes. Return strict JSON only: {"summary":"one-sentence summary","tags":[]}. Strict mode with no preset tags — do not generate any tags.$langRule',
      AiClassificationMode.preferExisting => hasAllowed
          ? 'Analyze the video title "$title" and keyframes. Return strict JSON only: {"summary":"one-sentence summary","tags":["tag1","tag2","tag3"]}.\n'
              'Rule: Prefer matching existing categories and tags below; add 1–2 short new tags only if core features are missing.\n'
              'Existing categories and tags:\n$taxonomyBuffer$langRule'
          : 'Analyze the video title "$title" and keyframes. Return strict JSON only: {"summary":"one-sentence summary","tags":["tag1","tag2","tag3"]}.$langRule',
      AiClassificationMode.free =>
        'Analyze the video title "$title" and keyframes. Return strict JSON only: {"summary":"one-sentence summary","tags":["tag1","tag2","tag3"]}.$langRule',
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
    final outLang = _resolveOutputLanguage();
    final prompt =
        'Design a clean two-level "category -> tags" taxonomy template for a video library.\n'
        '${contextParts.isEmpty ? 'Design a practical general-purpose video/short-clip taxonomy.' : contextParts.join('\n')}\n'
        'Requirements:\n'
        '1. Output 3–5 category groups, each with 4–8 short tags.\n'
        '2. Write all category names and tags in $outLang.\n'
        '3. Output strict JSON only, no extra commentary:\n'
        '{"categories":[{"name":"Genre","tags":["Action","Sci-Fi","Mystery"]}]}';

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

    final outLang = _resolveOutputLanguage();
    final prompt =
        'You are a local video library semantic search assistant. Parse the user query into structured filters and expand 2–6 relevant synonyms/scene keywords in $outLang.\n'
        'User query: "$query"\n'
        '${catBuffer.isNotEmpty ? 'Existing categories and tags:\n$catBuffer' : ''}'
        'Return strict JSON only:\n'
        '{"keywords":["keyword1","synonym2"],"tags":["matchedTag"],"favoritesOnly":null,"sourceType":null,"minDurationMinutes":null,"maxDurationMinutes":null,"recentDays":null,"sort":"relevance"}\n'
        'Note: favoritesOnly is true/false/null; sourceType is "local"/"network"/null; sort is "relevance"/"newest"/"mostPlayed"/"longest".';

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

    final outLang = _resolveOutputLanguage();
    final prompt =
        'User is looking for: "$query"\n'
        'Candidate videos:\n$listJson\n'
        'Select videos matching the query ordered by relevance, and write a concise reason (<= 15 words/chars) in $outLang.\n'
        'Return strict JSON only: {"matches":[{"id":"videoId","reason":"reason"}]}';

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

    final outLang = _resolveOutputLanguage();
    final prompt =
        'Preferred tags: ${topPreferredTags.isEmpty ? 'none yet, pick interesting videos' : topPreferredTags.take(10).join(', ')}\n'
        'Candidate pool: $compactCandidates\n'
        'Pick up to 15 best videos to recommend. Write each concise reason in $outLang. Return strict JSON only:\n'
        '{"picks":[{"id":"videoId","reason":"short reason"}]}';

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
