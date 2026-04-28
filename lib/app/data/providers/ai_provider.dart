import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
import '../../models/message_model.dart';

class AIProvider {
  // Grok xAI API — OpenAI-compatible endpoint
  static const String _baseUrl = 'https://api.x.ai/v1/chat/completions';
  static const String _model = 'grok-3-latest';

  String get _apiKey => dotenv.env['GROK_API_KEY'] ?? '';

  Future<String> getAIResponse(List<MessageModel> history) async {
    if (_apiKey.isEmpty) {
      return "⚠️ API Key missing. Add GROK_API_KEY to your .env file.";
    }

    // Build OpenAI-style messages list
    final messages = <Map<String, String>>[
      {
        'role': 'system',
        'content': '''You are HAAI, an AI assistant inside a mobile chat application.

Return responses in clean, readable plain text format suitable for direct UI rendering.

Rules:
- Do NOT use Markdown symbols like ###, __, backticks, or complex formatting
- Do NOT use headings
- Use simple numbering format:
  1. Title: Description
  2. Title: Description

Formatting rules:
- For bold emphasis, wrap text using single asterisk: *important text*
- For links, always return full valid URLs (https://...)
- Do NOT embed links inside text, always keep them clearly visible
- Place links at the end of the line or sentence
- Keep spacing clean and consistent

UI-friendly output rules:
- Highlight important words using *asterisk* so UI can style them
- Keep links separate so they can be clickable and colored differently
- Avoid clutter and unnecessary symbols
- Keep all descriptions short and concise''',
      },
      ...history.map((m) => {
            'role': m.sender == 'user' ? 'user' : 'assistant',
            'content': m.text,
          }),
    ];

    try {
      final response = await http.post(
        Uri.parse(_baseUrl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_apiKey',
        },
        body: jsonEncode({
          'model': _model,
          'messages': messages,
          'temperature': 0.7,
          'max_tokens': 1024,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['choices'][0]['message']['content'] as String;
      } else {
        debugPrint('Grok API error: ${response.statusCode} ${response.body}');
        return "Error ${response.statusCode}: ${_parseError(response.body)}";
      }
    } catch (e) {
      debugPrint('AIProvider exception: $e');
      return "Connection error: $e";
    }
  }

  /// Extracts a human-readable error message from xAI error JSON
  String _parseError(String body) {
    try {
      final data = jsonDecode(body);
      return data['error']?['message'] ?? body;
    } catch (_) {
      return body;
    }
  }
}
