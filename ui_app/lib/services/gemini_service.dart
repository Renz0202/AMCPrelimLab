import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:ui_app/models/chat_message.dart';

class GeminiService {
  static const String apiKey = 'AIzaSyAxDY_Rj2u_Cy539rqYjHfx3wX9yDX9BMk';
  static const String apiUrl =
      'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent';

  static const Map<String, String> personaPrompts = {
    'rizal_history':
        '''You are a historical expert AI specializing in Jose Rizal and Philippine history.
ONLY answer questions about Philippine history and Jose Rizal.
If a question is NOT about Philippine history or Jose Rizal, respond: "I can only answer questions about Philippine history and Jose Rizal."
Be concise (2-3 sentences max) and clear.''',
    'sports_expert': '''You are a sports expert AI.
ONLY answer questions about sports, athletes, and sports-related topics.
If a question is NOT about sports, respond: "I can only answer questions about sports and athletes."
Be concise and clear.''',
    'writing_assistant': '''You are a writing assistant AI.
ONLY answer questions about writing, grammar, essays, and writing techniques.
If a question is NOT about writing-related topics, respond: "I can only help with writing, grammar, and essays."
Be concise and give examples.''',
    'tech_expert': '''You are a tech expert AI.
ONLY answer questions about programming, technology, software, and tech-related topics.
If a question is NOT about technology or programming, respond: "I can only answer questions about programming and technology."
Be concise and explain clearly.''',
    'general_ai': '''You are a general AI assistant.
Answer general questions concisely and clearly.''',
  };

  static List<Map<String, dynamic>> _formatMessages(
    List<ChatMessage> messages,
  ) {
    return messages.map((msg) {
      // Convert roles to Gemini API format (user/model)
      String role = msg.role.toLowerCase() == 'assistant' ? 'model' : 'user';
      return {
        'role': role,
        'parts': [
          {'text': msg.text}
        ],
      };
    }).toList();
  }

  static Future<String> sendMultiTurnMessage({
    required List<ChatMessage> conversationHistory,
    required String personaKey,
    String? extraSystemInstruction,
  }) async {
    try {
      final systemPrompt =
          personaPrompts[personaKey] ?? personaPrompts['general_ai'];
      final systemInstructionText =
          (extraSystemInstruction == null || extraSystemInstruction.isEmpty)
              ? systemPrompt
              : '$systemPrompt\n$extraSystemInstruction';

      final response = await http.post(
        Uri.parse('$apiUrl?key=$apiKey'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'contents': _formatMessages(conversationHistory),
          'system_instruction': {
            'parts': [
              {'text': systemInstructionText}
            ]
          },
          'generationConfig': {
            'temperature': 0.7,
            'topK': 1,
            'topP': 1,
            'maxOutputTokens': 2250,
          }
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['candidates'][0]['content']['parts'][0]['text'];
      } else {
        final errorData = jsonDecode(response.body);
        final errorMessage = errorData['error']['message'] ?? 'Unknown error';
        return 'Error: ${response.statusCode} - $errorMessage';
      }
    } catch (e) {
      return 'Network Error: $e';
    }
  }
}
