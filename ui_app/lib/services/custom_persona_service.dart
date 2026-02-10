import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ui_app/models/persona_model.dart';
import 'package:flutter/material.dart';

class CustomPersonaService {
  static const String _storageKey = 'custom_personas';

  static Future<List<Persona>> getCustomPersonas() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_storageKey);
    if (jsonString == null) return [];

    final List<dynamic> jsonList = jsonDecode(jsonString);
    return jsonList
        .map((json) => _personaFromJson(json as Map<String, dynamic>))
        .toList();
  }

  static Future<void> saveCustomPersona(Persona persona) async {
    final prefs = await SharedPreferences.getInstance();
    final customPersonas = await getCustomPersonas();

    // Check if persona key already exists (update) or add new
    final index =
        customPersonas.indexWhere((p) => p.personaKey == persona.personaKey);
    if (index != -1) {
      customPersonas[index] = persona;
    } else {
      customPersonas.add(persona);
    }

    final jsonList = customPersonas.map((p) => _personaToJson(p)).toList();
    await prefs.setString(_storageKey, jsonEncode(jsonList));
  }

  static Future<void> deleteCustomPersona(String personaKey) async {
    final prefs = await SharedPreferences.getInstance();
    final customPersonas = await getCustomPersonas();
    customPersonas.removeWhere((p) => p.personaKey == personaKey);

    final jsonList = customPersonas.map((p) => _personaToJson(p)).toList();
    await prefs.setString(_storageKey, jsonEncode(jsonList));
  }

  static Map<String, dynamic> _personaToJson(Persona persona) {
    return {
      'name': persona.name,
      'description': persona.description,
      'imageAsset': persona.imageAsset,
      'personaKey': persona.personaKey,
      'themePrimary': persona.themePrimary?.value,
      'themeSecondary': persona.themeSecondary?.value,
      'userBubbleColor': persona.userBubbleColor?.value,
      'assistantBubbleColor': persona.assistantBubbleColor?.value,
    };
  }

  static Persona _personaFromJson(Map<String, dynamic> json) {
    return Persona(
      name: json['name'] as String,
      description: json['description'] as String,
      imageAsset: json['imageAsset'] as String? ??
          'assets/images/personas/general_ai.png',
      personaKey: json['personaKey'] as String,
      themePrimary: json['themePrimary'] != null
          ? Color(json['themePrimary'] as int)
          : null,
      themeSecondary: json['themeSecondary'] != null
          ? Color(json['themeSecondary'] as int)
          : null,
      userBubbleColor: json['userBubbleColor'] != null
          ? Color(json['userBubbleColor'] as int)
          : null,
      assistantBubbleColor: json['assistantBubbleColor'] != null
          ? Color(json['assistantBubbleColor'] as int)
          : null,
    );
  }
}
