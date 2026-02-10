import 'package:flutter/material.dart';
import 'package:ui_app/widgets/chat_bubble.dart';
import 'package:ui_app/models/chat_message.dart';

class AnimatedChatMessage extends StatefulWidget {
  final ChatMessage message;
  final Color userBubbleColor;
  final Color assistantBubbleColor;
  final int index;

  const AnimatedChatMessage({
    super.key,
    required this.message,
    required this.userBubbleColor,
    required this.assistantBubbleColor,
    required this.index,
  });

  @override
  State<AnimatedChatMessage> createState() => _AnimatedChatMessageState();
}

class _AnimatedChatMessageState extends State<AnimatedChatMessage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(milliseconds: 400 + (widget.index * 50)),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeIn,
      ),
    );

    final isUser = widget.message.role == 'user';
    _slideAnimation = Tween<Offset>(
      begin: Offset(isUser ? 0.3 : -0.3, 0.0),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOut,
      ),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(
        position: _slideAnimation,
        child: ChatBubble(
          text: widget.message.text,
          isUser: widget.message.role == 'user',
          userBubbleColor: widget.userBubbleColor,
          assistantBubbleColor: widget.assistantBubbleColor,
        ),
      ),
    );
  }
}
