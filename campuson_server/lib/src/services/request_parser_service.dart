import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Parses natural-language student requests into structured fields.
/// Uses Gemini structured output when configured, with a deterministic
/// rule-based NLP fallback so CampusOn always works offline/without API keys.
class RequestParserService {
  RequestParserService._();

  static const _stopWords = <String>{
    'a', 'an', 'the', 'is', 'are', 'am', 'was', 'were', 'be', 'been',
    'i', 'me', 'my', 'we', 'our', 'you', 'your', 'need', 'want', 'looking',
    'for', 'to', 'in', 'on', 'at', 'near', 'by', 'within', 'next', 'can',
    'could', 'please', 'anyone', 'someone', 'have', 'has', 'had', 'get',
    'borrow', 'buy', 'find', 'return', 'it', 'this', 'that', 'around',
    'urgent', 'urgently', 'asap', 'today', 'minutes', 'minute', 'min',
    'mins', 'hour', 'hours', 'hr', 'hrs', 'pm', 'from', 'of', 'and',
    'or', 'with', 'any',
  };

  static Future<ParsedRequest> parse(
    Session session, {
    required String rawText,
    required List<String> campusLocations,
  }) async {
    final trimmed = rawText.trim();
    if (trimmed.isEmpty) {
      throw ArgumentError('Request description cannot be empty.');
    }

    final apiKey = _resolveGeminiApiKey(session);
    if (apiKey != null && apiKey.isNotEmpty) {
      try {
        final aiResult = await _parseWithGemini(
          session,
          apiKey: apiKey,
          rawText: trimmed,
          campusLocations: campusLocations,
        );
        if (aiResult != null) {
          return aiResult;
        }
      } catch (e, st) {
        session.log(
          'Gemini parsing failed, falling back to deterministic parser: $e',
          level: LogLevel.warning,
          stackTrace: st,
        );
      }
    }

    return parseDeterministically(
      rawText: trimmed,
      campusLocations: campusLocations,
    );
  }

  static String? _resolveGeminiApiKey(Session session) {
    final fromPasswords = session.passwords['geminiApiKey'];
    if (fromPasswords != null && fromPasswords.trim().isNotEmpty) {
      return fromPasswords.trim();
    }
    final fromEnv = Platform.environment['GEMINI_API_KEY'];
    if (fromEnv != null && fromEnv.trim().isNotEmpty) {
      return fromEnv.trim();
    }
    return null;
  }

  static Future<ParsedRequest?> _parseWithGemini(
    Session session, {
    required String apiKey,
    required String rawText,
    required List<String> campusLocations,
  }) async {
    final model = Platform.environment['GEMINI_MODEL'] ?? 'gemini-2.5-flash';
    final uri = Uri.parse(
      'https://generativelanguage.googleapis.com/v1beta/models/$model:generateContent?key=$apiKey',
    );

    final locationsHint = campusLocations.isEmpty
        ? 'No preset locations'
        : campusLocations.join(', ');

    final prompt = '''
Extract structured campus request details from the student's text below.
Known campus locations: $locationsHint.
Rules:
- Do NOT invent information that is not stated or strongly implied.
- Leave location null if not mentioned.
- Leave requiredInMinutes or returnInMinutes null if no timeframe is mentioned.
- Keep title concise (2-6 words) naming the core item or need.
- Student text: """$rawText"""
''';

    final body = jsonEncode({
      'contents': [
        {
          'parts': [
            {'text': prompt},
          ],
        },
      ],
      'generationConfig': {
        'temperature': 0.1,
        'responseMimeType': 'application/json',
        'responseSchema': {
          'type': 'OBJECT',
          'properties': {
            'title': {'type': 'STRING'},
            'category': {
              'type': 'STRING',
              'enum': [
                'booksAndNotes',
                'electronics',
                'academicEquipment',
                'hostelEssentials',
                'furniture',
                'sports',
                'lostFound',
                'assistance',
                'other',
              ],
            },
            'intent': {
              'type': 'STRING',
              'enum': [
                'borrow',
                'buy',
                'findResource',
                'lostItem',
                'assistance',
              ],
            },
            'itemKeywords': {
              'type': 'ARRAY',
              'items': {'type': 'STRING'},
            },
            'location': {'type': 'STRING', 'nullable': true},
            'urgency': {
              'type': 'STRING',
              'enum': ['low', 'medium', 'high', 'critical'],
            },
            'requiredInMinutes': {'type': 'INTEGER', 'nullable': true},
            'returnInMinutes': {'type': 'INTEGER', 'nullable': true},
          },
          'required': [
            'title',
            'category',
            'intent',
            'itemKeywords',
            'urgency',
          ],
        },
      },
    });

    final response = await http
        .post(
          uri,
          headers: {'Content-Type': 'application/json'},
          body: body,
        )
        .timeout(const Duration(seconds: 8));

    if (response.statusCode != 200) {
      session.log(
        'Gemini API returned ${response.statusCode}: ${response.body}',
        level: LogLevel.warning,
      );
      return null;
    }

    final decoded = jsonDecode(response.body) as Map<String, dynamic>;
    final candidates = decoded['candidates'] as List<dynamic>?;
    if (candidates == null || candidates.isEmpty) return null;

    final content = candidates.first['content'] as Map<String, dynamic>?;
    final parts = content?['parts'] as List<dynamic>?;
    if (parts == null || parts.isEmpty) return null;

    final textJson = parts.first['text'] as String?;
    if (textJson == null || textJson.isEmpty) return null;

    final parsed = jsonDecode(textJson) as Map<String, dynamic>;

    final title = (parsed['title'] as String?)?.trim();
    if (title == null || title.isEmpty) return null;

    final category = _parseCategory(parsed['category'] as String?);
    final intent = _parseIntent(parsed['intent'] as String?);
    final urgency = _parseUrgency(parsed['urgency'] as String?);

    final rawKeywords = (parsed['itemKeywords'] as List<dynamic>?)
            ?.map((e) => e.toString().trim().toLowerCase())
            .where((e) => e.isNotEmpty)
            .toSet()
            .toList() ??
        extractKeywords(title);

    final location = (parsed['location'] as String?)?.trim();
    final reqMins = (parsed['requiredInMinutes'] as num?)?.toInt();
    final retMins = (parsed['returnInMinutes'] as num?)?.toInt();

    return ParsedRequest(
      title: title,
      description: rawText,
      category: category,
      intent: intent,
      itemKeywords: rawKeywords.isEmpty ? extractKeywords(title) : rawKeywords,
      location: (location == null || location.isEmpty) ? null : location,
      urgency: urgency,
      requiredInMinutes: (reqMins != null && reqMins > 0) ? reqMins : null,
      returnInMinutes: (retMins != null && retMins > 0) ? retMins : null,
      usedAi: true,
      confidenceNote: 'Structured with Gemini AI — review before publishing.',
    );
  }

  /// Deterministic rule-based parser used when Gemini is unavailable or unconfigured.
  static ParsedRequest parseDeterministically({
    required String rawText,
    required List<String> campusLocations,
  }) {
    final lower = rawText.toLowerCase();

    // 1. Intent detection
    final RequestIntent intent;
    if (RegExp(r'\b(lost|missing|misplaced|dropped)\b').hasMatch(lower)) {
      intent = RequestIntent.lostItem;
    } else if (RegExp(r'\b(buy|purchase|second[- ]?hand|looking to buy)\b')
        .hasMatch(lower)) {
      intent = RequestIntent.buy;
    } else if (RegExp(r'\b(borrow|lend|return|for a few hours|for an hour)\b')
        .hasMatch(lower)) {
      intent = RequestIntent.borrow;
    } else if (RegExp(r'\b(help|tutor|notes|ride|partner|team|assist)\b')
        .hasMatch(lower)) {
      intent = RequestIntent.assistance;
    } else {
      intent = RequestIntent.findResource;
    }

    // 2. Category detection
    final RequestCategory category = _inferCategory(lower, intent);

    // 3. Location matching against known campus locations or common patterns
    String? detectedLocation;
    for (final loc in campusLocations) {
      if (lower.contains(loc.toLowerCase())) {
        detectedLocation = loc;
        break;
      }
    }
    if (detectedLocation == null) {
      final nearMatch = RegExp(
        r'\b(?:near|at|in|outside|around)\s+([a-z0-9][a-z0-9\s]{2,28}?)(?=\s+(?:in|within|by|for|before|today|tomorrow|asap)\b|[.,;!?]|$)',
        caseSensitive: false,
      ).firstMatch(rawText);
      if (nearMatch != null) {
        final candidate = nearMatch.group(1)?.trim();
        if (candidate != null && candidate.length >= 3) {
          detectedLocation = _titleCase(candidate);
        }
      }
    }

    // 4. Timeframe extraction
    int? requiredInMinutes;
    final minMatch = RegExp(r'\b(?:in|within|next)\s+(\d{1,3})\s*(?:min|mins|minutes?)\b')
        .firstMatch(lower);
    if (minMatch != null) {
      requiredInMinutes = int.tryParse(minMatch.group(1)!);
    } else {
      final hrMatch = RegExp(r'\b(?:in|within|next)\s+(\d{1,2})\s*(?:hr|hrs|hours?)\b')
          .firstMatch(lower);
      if (hrMatch != null) {
        final hrs = int.tryParse(hrMatch.group(1)!);
        if (hrs != null) requiredInMinutes = hrs * 60;
      } else if (lower.contains('today')) {
        requiredInMinutes = 360;
      }
    }

    int? returnInMinutes;
    final returnHourMatch =
        RegExp(r'\breturn(?:\s+it)?\s+by\s+(\d{1,2})(?::(\d{2}))?\s*(am|pm)?\b')
            .firstMatch(lower);
    if (returnHourMatch != null) {
      var hour = int.tryParse(returnHourMatch.group(1)!) ?? 0;
      final minute = int.tryParse(returnHourMatch.group(2) ?? '0') ?? 0;
      final meridiem = returnHourMatch.group(3);
      if (meridiem == 'pm' && hour < 12) hour += 12;
      if (meridiem == 'am' && hour == 12) hour = 0;
      final now = DateTime.now();
      var target = DateTime(now.year, now.month, now.day, hour, minute);
      if (target.isBefore(now)) {
        target = target.add(const Duration(days: 1));
      }
      returnInMinutes = target.difference(now).inMinutes.clamp(15, 1440);
    }

    // 5. Urgency
    final UrgencyLevel urgency;
    if ((requiredInMinutes != null && requiredInMinutes <= 45) ||
        lower.contains('urgent') ||
        lower.contains('asap') ||
        lower.contains('exam')) {
      urgency = UrgencyLevel.critical;
    } else if (requiredInMinutes != null && requiredInMinutes <= 120) {
      urgency = UrgencyLevel.high;
    } else if (requiredInMinutes != null && requiredInMinutes <= 360) {
      urgency = UrgencyLevel.medium;
    } else {
      urgency = UrgencyLevel.low;
    }

    // 6. Keywords & concise title
    final keywords = extractKeywords(rawText);
    final title = _buildTitle(rawText, keywords);

    return ParsedRequest(
      title: title,
      description: rawText,
      category: category,
      intent: intent,
      itemKeywords: keywords,
      location: detectedLocation,
      urgency: urgency,
      requiredInMinutes: requiredInMinutes,
      returnInMinutes: returnInMinutes,
      usedAi: false,
      confidenceNote:
          'Parsed with deterministic campus NLP — review details before publishing.',
    );
  }

  static List<String> extractKeywords(String text) {
    final cleaned = text
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9\s]'), ' ')
        .split(RegExp(r'\s+'))
        .where((w) => w.length >= 2 && !_stopWords.contains(w))
        .toSet()
        .toList();
    return cleaned.take(10).toList();
  }

  static String _buildTitle(String rawText, List<String> keywords) {
    final needMatch = RegExp(
      r'(?:need|want|looking for|lost|borrow|buy)\s+(?:a|an|the)?\s*([a-z0-9\s-]{2,36}?)(?=\s+(?:near|at|in|within|by|for|before|today|tomorrow|asap)\b|[.,;!?]|$)',
      caseSensitive: false,
    ).firstMatch(rawText);
    if (needMatch != null) {
      final candidate = needMatch.group(1)?.trim();
      if (candidate != null && candidate.length >= 2) {
        return _titleCase(candidate);
      }
    }
    if (keywords.isNotEmpty) {
      return _titleCase(keywords.take(3).join(' '));
    }
    return rawText.length > 42 ? '${rawText.substring(0, 42)}...' : rawText;
  }

  static RequestCategory _inferCategory(String lower, RequestIntent intent) {
    if (intent == RequestIntent.lostItem) return RequestCategory.lostFound;
    if (RegExp(r'\b(calculator|lab|coat|drafter|scale|compass|multimeter|oscilloscope|instrument)\b')
        .hasMatch(lower)) {
      return RequestCategory.academicEquipment;
    }
    if (RegExp(r'\b(book|textbook|notes|pdf|manual|notebook|guide|paper)\b')
        .hasMatch(lower)) {
      return RequestCategory.booksAndNotes;
    }
    if (RegExp(r'\b(laptop|charger|cable|adapter|mouse|keyboard|hdmi|usb|powerbank|earphones|headphones|phone)\b')
        .hasMatch(lower)) {
      return RequestCategory.electronics;
    }
    if (RegExp(r'\b(chair|table|desk|lamp|mattress|shelf|almirah|bed)\b')
        .hasMatch(lower)) {
      return RequestCategory.furniture;
    }
    if (RegExp(r'\b(kettle|iron|bucket|extension|heater|fan|towel|hostel)\b')
        .hasMatch(lower)) {
      return RequestCategory.hostelEssentials;
    }
    if (RegExp(r'\b(badminton|racket|cricket|bat|football|basketball|tennis|jersey|shoes)\b')
        .hasMatch(lower)) {
      return RequestCategory.sports;
    }
    if (intent == RequestIntent.assistance) return RequestCategory.assistance;
    return RequestCategory.other;
  }

  static RequestCategory _parseCategory(String? value) {
    return RequestCategory.values.firstWhere(
      (e) => e.name == value,
      orElse: () => RequestCategory.other,
    );
  }

  static RequestIntent _parseIntent(String? value) {
    return RequestIntent.values.firstWhere(
      (e) => e.name == value,
      orElse: () => RequestIntent.findResource,
    );
  }

  static UrgencyLevel _parseUrgency(String? value) {
    return UrgencyLevel.values.firstWhere(
      (e) => e.name == value,
      orElse: () => UrgencyLevel.medium,
    );
  }

  static String _titleCase(String input) {
    return input
        .split(RegExp(r'\s+'))
        .where((w) => w.isNotEmpty)
        .map((w) => '${w[0].toUpperCase()}${w.substring(1)}')
        .join(' ');
  }
}
