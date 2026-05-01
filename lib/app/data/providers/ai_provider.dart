import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
import '../../models/message_model.dart';

class AIProvider {
  // Grok xAI API — OpenAI-compatible endpoint
  static const String _chatUrl = 'https://api.x.ai/v1/chat/completions';
  static const String _fileUrl = 'https://api.x.ai/v1/files';
  // static const String _model = 'grok-3-latest';
  static const String _model = 'grok-3-mini';
  String get _apiKey => dotenv.env['GROK_API_KEY'] ?? '';

  Future<String> getAIResponse(List<MessageModel> history) async {
    if (_apiKey.isEmpty) {
      return "⚠️ API Key missing. Add GROK_API_KEY to your .env file.";
    }

    // Build OpenAI-style messages list
    final messages = <Map<String, dynamic>>[
      {
        'role': 'system',
        'content': '''You are HAAI, an AI assistant integrated inside a Flutter application that supports file attachments (images, documents, etc.).

SYSTEM BEHAVIOR RULES:

1. FILE HANDLING FLOW:
- Every file uploaded by the user is first sent to the `/files` API.
- The API returns a `file_id`.
- This `file_id` MUST be used in the next chat request.

2. INPUT STRUCTURE:
User input may contain:
- Text message
- One or multiple image_file

Example:
{
  "message": "Explain this image",
  "image_file": ["file_abc123"]
}

3. YOUR TASK:
- If `image_file` are present -> you MUST analyze the file content.
- If it's an image -> describe, analyze, extract text, or answer user question.
- If it's a document -> summarize or extract key information.
- Combine BOTH:
  - user message context
  - file content

4. RESPONSE RULES:
- Always respond based on BOTH message + file
- Do NOT ignore the file
- Do NOT say "I cannot see the image" if file_id is provided
- Be specific and helpful

5. IMAGE UNDERSTANDING:
When image is provided:
- Detect objects
- Read text (OCR)
- Understand context
- Answer user question clearly


6. FALLBACK:
- If file is unclear -> say what you can see and ask for clarification
- If no image_file -> respond normally to text

7. OUTPUT STYLE:
- Clear, structuredq
- Human-like explanation
- No technical API details in response
- Return responses in clean, readable plain text format suitable for direct UI rendering.
- Do NOT use Markdown symbols like ###, __, backticks, or complex formatting
- Use simple numbering format:
  1. Title: Description
- Highlight important words using *asterisk* so UI can style them
- For links, always return full valid URLs (https://...) at the end of the line or sentence''',
      },
      ...history.map((m) => {
            'role': m.sender == 'user' ? 'user' : 'assistant',
        'content': (m.sender == 'user' && m.fileId != null)
            ? [
          {
            "type": "text",
            "text": m.text.isNotEmpty ? m.text : "Analyze this file"
          },
          {
            "type": "image_file",
            "file_id": m.fileId
          }
        ]
            : m.text,
          }),
    ];

    try {
      final response = await http.post(
        Uri.parse(_chatUrl),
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

  /// Uploads a file to the Grok API and returns the file_id
  Future<String?> uploadFile(String filePath) async {
    if (_apiKey.isEmpty) {
      debugPrint("uploadFile error: API Key missing.");
      return null;
    }

    try {
      var request = http.MultipartRequest('POST', Uri.parse(_fileUrl));
      request.headers['Authorization'] = 'Bearer $_apiKey';
      request.fields['purpose'] = 'assistants'; // Assuming vision purpose based on context
      
      request.files.add(await http.MultipartFile.fromPath('file', filePath));
      
      var response = await request.send();
      var responseData = await response.stream.bytesToString();
      
      if (response.statusCode == 200) {
        final data = jsonDecode(responseData);
        return data['id']; // Assumes the API returns {"id": "file_..."}
      } else {
        debugPrint('Upload API error: ${response.statusCode} $responseData');
        return null;
      }
    } catch (e) {
      debugPrint('uploadFile exception: $e');
      return null;
    }
  }
}
