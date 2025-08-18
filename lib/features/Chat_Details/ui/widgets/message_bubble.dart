import 'package:flutter/material.dart';
import 'package:whatsapp_clone/core/helpers/dimensions/dimensions.dart';
import 'package:whatsapp_clone/core/helpers/responsive/spacing.dart';

class MessageBubble extends StatelessWidget {

  /// Factory for outgoing bubble
  factory MessageBubble.outgoing(
    {
    required String text,
    required String time,
  }) {
    return MessageBubble._(text: text, time: time, isMe: true);
  }

  /// Factory for incoming bubble
  factory MessageBubble.incoming(
    {
    required String text,
    required String time,
    TextStyle? textStyleOverride,
  }) {
    return MessageBubble._(
      text: text,
      time: time,
      isMe: false,
      textStyleOverride: textStyleOverride,
    );
  }
  const MessageBubble._({
    required this.text,
    required this.time,
    required this.isMe,
    this.textStyleOverride,
  });

  final String text;
  final String time;
  final bool isMe;
  final TextStyle? textStyleOverride;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    // WhatsApp-like bubble colors (theme-aware):
    // incoming = surfaceVariant; outgoing = primaryContainer (light variant)
    final incomingColor = theme.colorScheme.surfaceContainerHighest;
    final outgoingColor = Color.alphaBlend(
      scheme.primary.withOpacity(.12),
      scheme.surface,
    );

    final bubbleColor = isMe ? outgoingColor : incomingColor;
    final timeColor = theme.textTheme.labelSmall?.color?.withOpacity(.7);

    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(
          horizontal: kSpacingSmall,
          vertical: kSpacingSmall,
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: kSpacingSmall + 4,
          vertical: kSpacingSmall + 2,
        ),
        constraints: BoxConstraints(
          // Max width ~ 78% of screen width
          maxWidth: MediaQuery.sizeOf(context).width * .78,
        ),
        decoration: BoxDecoration(
          color: bubbleColor,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(12),
            topRight: const Radius.circular(12),
            bottomLeft: Radius.circular(isMe ? 12 : 2),
            bottomRight: Radius.circular(isMe ? 2 : 12),
          ),
        ),
        child: Column(
          crossAxisAlignment: isMe
              ? CrossAxisAlignment.end
              : CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Message text (falls back to theme body text)
            Text(text, style: textStyleOverride ?? theme.textTheme.bodyMedium),
            verticalSpacing(4),
            // Time
            Text(
              time,
              style: theme.textTheme.labelSmall?.copyWith(color: timeColor),
            ),
          ],
        ),
      ),
    );
  }
}
