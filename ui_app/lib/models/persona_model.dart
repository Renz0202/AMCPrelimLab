import 'package:flutter/material.dart';

class Persona {
  final String name;
  final String description;
  final String imageAsset;
  final String personaKey; // For Gemini AI
  final Color? themePrimary;
  final Color? themeSecondary;
  final Color? userBubbleColor;
  final Color? assistantBubbleColor;

  Persona({
    required this.name,
    required this.description,
    required this.imageAsset,
    required this.personaKey,
    this.themePrimary,
    this.themeSecondary,
    this.userBubbleColor,
    this.assistantBubbleColor,
  });
}

// Updated persona list with correct image file names
final List<Persona> personas = [
  Persona(
    name: 'Rizal History',
    description: 'Learn about Jose Rizal & Philippine history',
    imageAsset: 'assets/images/personas/rizal_history.png',
    personaKey: 'rizal_history',
    themePrimary: const Color(0xFF8D6E63),
    themeSecondary: const Color(0xFFD7CCC8),
    userBubbleColor: const Color(0xFF6D4C41),
    assistantBubbleColor: const Color(0xFFF5F5F5),
  ),
  Persona(
    name: 'Sports Expert',
    description: 'Get sports news and advice',
    imageAsset: 'assets/images/personas/sports_expert.png',
    personaKey: 'sports_expert',
    themePrimary: const Color(0xFF1E88E5),
    themeSecondary: const Color(0xFF43A047),
    userBubbleColor: const Color(0xFF1E88E5),
    assistantBubbleColor: const Color(0xFFE3F2FD),
  ),
  Persona(
    name: 'Writing Assistant',
    description: 'Improve your writing & grammar',
    imageAsset: 'assets/images/personas/writing_assistant.png',
    personaKey: 'writing_assistant',
    themePrimary: const Color(0xFF6A1B9A),
    themeSecondary: const Color(0xFFAB47BC),
    userBubbleColor: const Color(0xFF6A1B9A),
    assistantBubbleColor: const Color(0xFFF3E5F5),
  ),
  Persona(
    name: 'Tech Expert',
    description: 'Programming & tech guidance',
    imageAsset: 'assets/images/personas/tech_expert.png',
    personaKey: 'tech_expert',
    themePrimary: const Color(0xFF00ACC1),
    themeSecondary: const Color(0xFF4DD0E1),
    userBubbleColor: const Color(0xFF00838F),
    assistantBubbleColor: const Color(0xFFE0F7FA),
  ),
  Persona(
    name: 'General AI',
    description: 'Ask anything!',
    imageAsset: 'assets/images/personas/general_ai.png',
    personaKey: 'general_ai',
    themePrimary: const Color(0xFF546E7A),
    themeSecondary: const Color(0xFF90A4AE),
    userBubbleColor: const Color(0xFF546E7A),
    assistantBubbleColor: const Color(0xFFECEFF1),
  ),
];
