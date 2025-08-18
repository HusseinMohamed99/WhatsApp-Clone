import 'package:flutter/material.dart';
import 'package:whatsapp_clone/core/helpers/dimensions/dimensions.dart';
import 'package:whatsapp_clone/core/helpers/responsive/spacing.dart';

class DocumentBubble extends StatelessWidget {
  factory DocumentBubble.incoming({
    required String fileName,
    required String meta,
    required String time,
  }) {
    return DocumentBubble._(
      fileName: fileName,
      meta: meta,
      time: time,
      isIncoming: true,
    );
  }
  const DocumentBubble._({
    required this.fileName,
    required this.meta,
    required this.time,
    required this.isIncoming,
  });

  final String fileName;
  final String meta;
  final String time;
  final bool isIncoming;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final bubbleColor = theme.colorScheme.surfaceContainerHighest;
    final previewBg = theme.colorScheme.surface; // subtle block
    final timeColor = theme.textTheme.labelSmall?.color;

    return Align(
      alignment: Alignment.centerLeft,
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
          maxWidth: MediaQuery.sizeOf(context).width * .78,
        ),
        decoration: BoxDecoration(
          color: bubbleColor,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(12),
            topRight: Radius.circular(12),
            bottomLeft: Radius.circular(2),
            bottomRight: Radius.circular(12),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Fake document preview
            Container(
              height: 120,
              decoration: BoxDecoration(
                color: previewBg,
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            verticalSpacing(kSpacingSmall),
            Text(fileName, style: theme.textTheme.bodyMedium),
            verticalSpacing(2),
            Text(
              meta,
              style: theme.textTheme.labelSmall?.copyWith(color: timeColor),
            ),
            verticalSpacing(4),
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                time,
                style: theme.textTheme.labelSmall?.copyWith(color: timeColor),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
