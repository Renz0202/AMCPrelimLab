import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/chat_history_service.dart';
import '../models/persona_model.dart';
import 'chat_screen.dart';
import '../theme_provider.dart';

class ChatHistoryScreen extends StatefulWidget {
  const ChatHistoryScreen({super.key});

  @override
  State<ChatHistoryScreen> createState() => _ChatHistoryScreenState();
}

class _ChatHistoryScreenState extends State<ChatHistoryScreen> {
  Map<String, List<Map<String, String>>> _history = {};
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadHistory();
  }

  Future<void> _loadHistory() async {
    final history = await ChatHistoryService.loadHistory();
    setState(() {
      _history = history;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    context.watch<ThemeProvider>();
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final appBarTextColor = colorScheme.onPrimary;
    if (_loading) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Chat History'),
          backgroundColor: colorScheme.primary,
          iconTheme: IconThemeData(color: appBarTextColor),
          titleTextStyle: TextStyle(color: appBarTextColor, fontSize: 20),
        ),
        body: const Center(child: CircularProgressIndicator()),
      );
    }
    if (_history.isEmpty) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Chat History'),
          backgroundColor: colorScheme.primary,
          iconTheme: IconThemeData(color: appBarTextColor),
          titleTextStyle: TextStyle(color: appBarTextColor, fontSize: 20),
        ),
        body: const Center(child: Text('No chat history found.')),
      );
    }
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : null;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chat History'),
        backgroundColor: colorScheme.primary,
        iconTheme: IconThemeData(color: appBarTextColor),
        titleTextStyle: TextStyle(color: appBarTextColor, fontSize: 20),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              children: _history.entries.expand((entry) {
                final personaKey = entry.key;
                final messages = entry.value;
                final persona = personas.firstWhere(
                  (p) => p.personaKey == personaKey,
                  orElse: () => Persona(
                    name: personaKey,
                    description: '',
                    imageAsset: '',
                    personaKey: personaKey,
                  ),
                );
                // Only show user questions
                final userQuestions = messages
                    .asMap()
                    .entries
                    .where((e) => e.value['role'] == 'user')
                    .toList();
                return userQuestions.map((e) {
                  final question = e.value['text'] ?? '';
                  return ListTile(
                    title: Text(question, style: TextStyle(color: textColor)),
                    subtitle: Text(persona.name,
                        style: TextStyle(color: textColor?.withOpacity(0.7))),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ChatScreen(persona: persona),
                        ),
                      );
                    },
                  );
                });
              }).toList(),
            ),
          ),
        ),
      ),
    );
  }
}
