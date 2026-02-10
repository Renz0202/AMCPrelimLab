import 'package:flutter/material.dart';
import 'package:ui_app/services/tts_service.dart';

class ChatBubble extends StatefulWidget {
  final String text;
  final bool isUser;
  final Color? userBubbleColor;
  final Color? assistantBubbleColor;
  final Color? userTextColor;
  final Color? assistantTextColor;

  const ChatBubble({
    super.key,
    required this.text,
    required this.isUser,
    this.userBubbleColor,
    this.assistantBubbleColor,
    this.userTextColor,
    this.assistantTextColor,
  });

  @override
  State<ChatBubble> createState() => _ChatBubbleState();
}

class _ChatBubbleState extends State<ChatBubble> {
  bool _isSpeaking = false;

  Color _resolveTextColor(Color background, Color fallback) {
    return ThemeData.estimateBrightnessForColor(background) == Brightness.dark
        ? Colors.white
        : fallback;
  }

  Future<void> _speak() async {
    setState(() => _isSpeaking = true);
    try {
      await TTSService.speak(widget.text);
    } catch (e) {
      print('Error speaking: $e');
    } finally {
      if (mounted) {
        setState(() => _isSpeaking = false);
      }
    }
  }

  Future<void> _stopSpeaking() async {
    await TTSService.stop();
    if (mounted) {
      setState(() => _isSpeaking = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final userColor =
        widget.userBubbleColor ?? (isDark ? Colors.blue[700] : Colors.blue)!;
    final assistantColor = widget.assistantBubbleColor ??
        (isDark ? Colors.grey[800] : Colors.grey[200])!;
    final backgroundColor = widget.isUser ? userColor : assistantColor;
    final resolvedUserTextColor = widget.userTextColor ??
        _resolveTextColor(backgroundColor, Colors.white);
    final resolvedAssistantTextColor = widget.assistantTextColor ??
        _resolveTextColor(
          backgroundColor,
          isDark ? Colors.white : Colors.black87,
        );
    return Row(
      mainAxisAlignment:
          widget.isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
      children: [
        Container(
          constraints: BoxConstraints(
              maxWidth: MediaQuery.of(context).size.width * 0.75),
          margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.only(
              topLeft: const Radius.circular(18),
              topRight: const Radius.circular(18),
              bottomLeft: Radius.circular(widget.isUser ? 18 : 4),
              bottomRight: Radius.circular(widget.isUser ? 4 : 18),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 2,
                offset: const Offset(0, 1),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: widget.isUser
                ? CrossAxisAlignment.end
                : CrossAxisAlignment.start,
            children: [
              Text(
                widget.text,
                style: TextStyle(
                  color: widget.isUser
                      ? resolvedUserTextColor
                      : resolvedAssistantTextColor,
                  fontSize: 16,
                ),
              ),
              if (!widget.isUser)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: GestureDetector(
                    onTap: _isSpeaking ? _stopSpeaking : _speak,
                    child: Icon(
                      _isSpeaking ? Icons.stop_circle : Icons.play_arrow,
                      size: 18,
                      color: widget.isUser
                          ? resolvedUserTextColor
                          : resolvedAssistantTextColor,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
