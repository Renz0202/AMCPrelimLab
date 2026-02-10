import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ui_app/models/persona_model.dart';
import 'package:ui_app/services/gemini_service.dart'; // Remove ChatMessage export from this file if present
import 'package:ui_app/services/chat_history_service.dart';
import 'package:ui_app/widgets/chat_bubble.dart';
import 'package:ui_app/models/chat_message.dart';
import 'package:share_plus/share_plus.dart';
import 'package:ui_app/services/image_service.dart';
import 'package:file_picker/file_picker.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:ui_app/theme_provider.dart';

class ChatScreen extends StatefulWidget {
  final Persona persona;
  const ChatScreen({super.key, required this.persona});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  late stt.SpeechToText _speech;
  bool _isListening = false;
  String _lastRecognized = '';

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _speech = stt.SpeechToText();
  }

  Future<void> _startListening() async {
    bool available = await _speech.initialize();
    if (available) {
      setState(() => _isListening = true);
      _speech.listen(onResult: (result) {
        setState(() {
          _lastRecognized = result.recognizedWords;
          _controller.text = _lastRecognized;
        });
      });
    }
  }

  void _stopListening() {
    _speech.stop();
    setState(() => _isListening = false);
    // When stopping, paste final recognized text into input and add to history
    if (_lastRecognized.trim().isNotEmpty) {
      // Paste the final recognized text into the input so user can edit before sending
      setState(() {
        _controller.text = _lastRecognized;
      });
    }
  }

  final TextEditingController _controller = TextEditingController();
  final List<ChatMessage> messages = [];
  final ScrollController _listController = ScrollController();
  @override
  void initState() {
    super.initState();
    _loadHistory();
  }

  @override
  void dispose() {
    _controller.dispose();
    _listController.dispose();
    super.dispose();
  }

  Color _shiftLightness(Color color, double amount) {
    final hsl = HSLColor.fromColor(color);
    final lightness = (hsl.lightness + amount).clamp(0.0, 1.0).toDouble();
    return hsl.withLightness(lightness).toColor();
  }

  Future<void> _loadHistory() async {
    final history = await ChatHistoryService.loadHistory();
    final personaHistory = history[widget.persona.personaKey];
    if (personaHistory != null) {
      setState(() {
        messages.clear();
        messages.addAll(personaHistory
            .map((m) =>
                ChatMessage(role: m['role'] ?? '', text: m['text'] ?? ''))
            .toList());
      });
    }
  }

  bool isLoading = false;
  String? _pendingFileName;
  Uint8List? _pendingFileBytes;
  bool _pendingIsImage = false;
  bool _isAnalyzingImage = false;

  Future<void> _pickAttachment(bool isImage) async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: isImage ? FileType.image : FileType.any,
        withData: true,
      );
      if (result == null) return;
      final file = result.files.first;
      final name = file.name;

      setState(() {
        _pendingFileName = name;
        _pendingFileBytes = file.bytes;
        _pendingIsImage = isImage;
      });
    } catch (e) {
      // ignore errors for now
    }
  }

  void sendMessage() async {
    final text = _controller.text.trim();
    if (text.isEmpty && _pendingFileName == null) return;
    // capture pending file data before clearing
    final pendingBytes = _pendingFileBytes;
    final pendingName = _pendingFileName;
    final pendingIsImage = _pendingIsImage;

    setState(() {
      if (text.isNotEmpty) messages.add(ChatMessage(role: 'user', text: text));
      if (pendingName != null) {
        messages.add(ChatMessage(
            role: 'user',
            text: pendingIsImage
                ? '[Image] $pendingName'
                : '[File] $pendingName'));
        _pendingFileName = null;
        _pendingFileBytes = null;
        _pendingIsImage = false;
      }
      isLoading = true;
    });

    _controller.clear();

    String? extraSystemInstruction;
    if (pendingBytes != null) {
      setState(() => _isAnalyzingImage = true);
      final analysis = await ImageService.analyzeImage(pendingBytes);
      setState(() => _isAnalyzingImage = false);
      if (analysis != null && analysis.isNotEmpty) {
        extraSystemInstruction =
            '[ImageAnalysis] name:${pendingName ?? ''} summary:$analysis';
      }
    }

    final response = await GeminiService.sendMultiTurnMessage(
      conversationHistory: messages,
      personaKey: widget.persona.personaKey,
      extraSystemInstruction: extraSystemInstruction,
    );

    setState(() {
      messages.add(ChatMessage(role: 'assistant', text: response));
      isLoading = false;
    });

    // Save chat history after each message
    final history = await ChatHistoryService.loadHistory();
    history[widget.persona.personaKey] =
        messages.map((m) => {'role': m.role, 'text': m.text}).toList();
    await ChatHistoryService.saveHistory(history);
  }

  /// Add the current input and any pending attachment as a user message
  /// without sending it to the AI. This lets the user stage messages.
  Future<void> addAsMessage() async {
    final text = _controller.text.trim();
    if (text.isEmpty && _pendingFileName == null) return;

    setState(() {
      if (text.isNotEmpty) messages.add(ChatMessage(role: 'user', text: text));
      if (_pendingFileName != null) {
        messages.add(ChatMessage(
            role: 'user',
            text: _pendingIsImage
                ? '[Image] ${_pendingFileName!}'
                : '[File] ${_pendingFileName!}'));
        _pendingFileName = null;
        _pendingFileBytes = null;
        _pendingIsImage = false;
      }
    });

    // scroll to bottom so user sees the added message
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_listController.hasClients) {
        _listController.animateTo(
          _listController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });

    _controller.clear();

    // persist
    final history = await ChatHistoryService.loadHistory();
    history[widget.persona.personaKey] =
        messages.map((m) => {'role': m.role, 'text': m.text}).toList();
    await ChatHistoryService.saveHistory(history);
  }

  @override
  Widget build(BuildContext context) {
    context.watch<ThemeProvider>();
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final basePrimary =
        widget.persona.themePrimary ?? theme.colorScheme.primary;
    final baseSecondary =
        widget.persona.themeSecondary ?? theme.colorScheme.secondary;
    final personaPrimary = isDark
        ? _shiftLightness(basePrimary, -0.24)
        : _shiftLightness(basePrimary, 0.08);
    final personaSecondary = isDark
        ? _shiftLightness(baseSecondary, -0.2)
        : _shiftLightness(baseSecondary, 0.06);
    final appBarTextColor =
        ThemeData.estimateBrightnessForColor(personaPrimary) == Brightness.dark
            ? Colors.white
            : Colors.black;
    final baseUserBubble = widget.persona.userBubbleColor ?? basePrimary;
    final baseAssistantBubble = widget.persona.assistantBubbleColor ??
        theme.colorScheme.surfaceContainerHighest;
    final userBubbleColor = isDark
        ? _shiftLightness(baseUserBubble, -0.22)
        : _shiftLightness(baseUserBubble, 0.04);
    final assistantBubbleColor = isDark
        ? _shiftLightness(baseAssistantBubble, -0.38)
        : baseAssistantBubble;
    final backgroundStart = isDark
        ? _shiftLightness(personaPrimary, -0.18)
        : _shiftLightness(personaPrimary, 0.12);
    final backgroundEnd = isDark
        ? _shiftLightness(personaSecondary, -0.12)
        : _shiftLightness(personaSecondary, 0.08);
    final inputBarColor = isDark
        ? _shiftLightness(basePrimary, -0.34).withOpacity(0.7)
        : _shiftLightness(basePrimary, 0.28).withOpacity(0.22);
    final inputIconColor =
        ThemeData.estimateBrightnessForColor(inputBarColor) == Brightness.dark
            ? Colors.white
            : Colors.black;
    final inputHintColor = inputIconColor.withOpacity(0.65);
    final pendingBarColor = isDark
        ? theme.colorScheme.surfaceContainerHighest.withOpacity(0.95)
        : theme.colorScheme.surfaceContainerHighest;
    final pendingTextColor =
        ThemeData.estimateBrightnessForColor(pendingBarColor) == Brightness.dark
            ? Colors.white
            : Colors.black87;
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.persona.name),
        backgroundColor: personaPrimary,
        iconTheme: IconThemeData(color: appBarTextColor),
        titleTextStyle: TextStyle(color: appBarTextColor, fontSize: 20),
        actions: [
          IconButton(
            icon: const Icon(Icons.share),
            tooltip: 'Share Conversation',
            onPressed: () {
              final text =
                  messages.map((m) => "${m.role}: ${m.text}").join("\n");
              Share.share(text.isEmpty ? 'No conversation to share.' : text,
                  subject: 'Chat with ${widget.persona.name}');
            },
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              backgroundStart,
              backgroundEnd,
            ],
          ),
        ),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                controller: _listController,
                itemCount: messages.length,
                itemBuilder: (context, index) {
                  final msg = messages[index];
                  final isUser = msg.role == 'user';
                  return ChatBubble(
                    text: msg.text,
                    isUser: isUser,
                    userBubbleColor: userBubbleColor,
                    assistantBubbleColor: assistantBubbleColor,
                  );
                },
              ),
            ),
            if (isLoading) const LinearProgressIndicator(),
            if (_isAnalyzingImage)
              Container(
                width: double.infinity,
                color: Colors.orangeAccent,
                padding:
                    const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                child: const Text('Analyzing image…',
                    style: TextStyle(color: Colors.black)),
              ),
            if (_pendingFileName != null)
              Container(
                color: pendingBarColor,
                padding: const EdgeInsets.all(8),
                child: Row(
                  children: [
                    if (_pendingIsImage && _pendingFileBytes != null)
                      Container(
                        width: 64,
                        height: 64,
                        margin: const EdgeInsets.only(right: 8),
                        child:
                            Image.memory(_pendingFileBytes!, fit: BoxFit.cover),
                      )
                    else
                      Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: Icon(Icons.insert_drive_file,
                            color: pendingTextColor),
                      ),
                    Expanded(
                      child: Text(
                        _pendingFileName ?? '',
                        style: TextStyle(color: pendingTextColor),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.close, color: pendingTextColor),
                      onPressed: () {
                        setState(() {
                          _pendingFileName = null;
                          _pendingFileBytes = null;
                          _pendingIsImage = false;
                        });
                      },
                    )
                  ],
                ),
              ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              color: inputBarColor,
              child: Row(
                children: [
                  IconButton(
                    icon: Icon(Icons.add, color: inputIconColor),
                    tooltip: 'More options',
                    onPressed: () {
                      showModalBottomSheet<void>(
                        context: context,
                        builder: (BuildContext ctx) {
                          return SafeArea(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: <Widget>[
                                ListTile(
                                  leading: const Icon(Icons.image),
                                  title: const Text('Image'),
                                  onTap: () {
                                    Navigator.pop(ctx);
                                    _pickAttachment(true);
                                  },
                                ),
                                ListTile(
                                  leading: const Icon(Icons.attach_file),
                                  title: const Text('File'),
                                  onTap: () {
                                    Navigator.pop(ctx);
                                    _pickAttachment(false);
                                  },
                                ),
                              ],
                            ),
                          );
                        },
                      );
                    },
                  ),
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      autocorrect: true,
                      enableSuggestions: true,
                      spellCheckConfiguration: const SpellCheckConfiguration(),
                      style: TextStyle(color: inputIconColor),
                      decoration: InputDecoration(
                        hintText: 'Type a message...',
                        hintStyle: TextStyle(color: inputHintColor),
                        border: InputBorder.none,
                      ),
                      onSubmitted: (_) => sendMessage(),
                    ),
                  ),
                  IconButton(
                    icon: Icon(
                      _isListening ? Icons.mic : Icons.mic_none,
                      color: inputIconColor,
                    ),
                    tooltip: _isListening ? 'Stop Recording' : 'Voice Input',
                    onPressed: _isListening ? _stopListening : _startListening,
                  ),
                  IconButton(
                    icon: Icon(Icons.note_add, color: inputIconColor),
                    tooltip: 'Add as message',
                    onPressed: addAsMessage,
                  ),
                  IconButton(
                    icon: Icon(Icons.send, color: inputIconColor),
                    onPressed: sendMessage,
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
