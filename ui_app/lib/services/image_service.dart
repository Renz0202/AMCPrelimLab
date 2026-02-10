import 'dart:convert';
import 'dart:typed_data';
import 'package:http/http.dart' as http;
import 'package:ui_app/services/gemini_service.dart';
import 'local_image_analyzer.dart';

class ImageService {
  // Uses the same API key as GeminiService (reused as requested)
  static Future<String?> analyzeImage(Uint8List bytes) async {
    try {
      const key = GeminiService.apiKey;
      final encoded = base64Encode(bytes);
      final body = {
        'requests': [
          {
            'image': {'content': encoded},
            'features': [
              {'type': 'LABEL_DETECTION', 'maxResults': 5},
              {'type': 'DOCUMENT_TEXT_DETECTION', 'maxResults': 1}
            ]
          }
        ]
      };

      final resp = await http.post(
        Uri.parse('https://vision.googleapis.com/v1/images:annotate?key=$key'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(body),
      );

      if (resp.statusCode != 200) return null;
      final data = jsonDecode(resp.body) as Map<String, dynamic>;
      final responses = (data['responses'] as List<dynamic>? ) ?? [];
      if (responses.isEmpty) return null;
      final r = responses[0] as Map<String, dynamic>;
      final labels = (r['labelAnnotations'] as List<dynamic>?)?.map((e) => e['description'] as String).toList() ?? [];
      final ocr = (r['fullTextAnnotation'] != null) ? (r['fullTextAnnotation']['text'] as String? ?? '') : '';

      final parts = <String>[];
      if (labels.isNotEmpty) parts.add('labels: ${labels.join(', ')}');
      if (ocr.isNotEmpty) parts.add('ocr: ${ocr.replaceAll('\n', ' ')}');
      if (parts.isEmpty) return null;
      return parts.join('; ');
    } catch (_) {
      // try local analyzer fallback
      try {
        return await LocalImageAnalyzer.analyzeImage(bytes);
      } catch (_) {
        return null;
      }
    }
  }
}
