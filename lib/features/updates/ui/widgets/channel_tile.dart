import 'package:flutter/material.dart';
import 'package:whatsapp_clone/core/widgets/images/custom_smart_circle_avatar.dart';
import 'package:whatsapp_clone/features/updates/ui/updates_view.dart';

/// Single channel row (UI-only, fully theme-driven)
class ChannelTile extends StatelessWidget {
  const ChannelTile({super.key, required this.data});
  final ChannelData data;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final text = theme.textTheme;

    // Styles derived from theme for automatic light/dark adaptation
    final titleStyle = text.titleMedium?.copyWith(
      // High emphasis for title on list tiles
      color: scheme.onSurface,
      fontWeight: FontWeight.w600,
    );

    final dateStyle = text.labelSmall?.copyWith(
      // Secondary/tertiary emphasis for meta (date)
      color: scheme.onSurfaceVariant,
    );

    final subtitleStyle = text.bodySmall?.copyWith(
      // Secondary emphasis for subtitle line
      color: scheme.onSurfaceVariant,
    );

    return ListTile(
      // Use themed padding for consistency across screens
      contentPadding: const EdgeInsets.symmetric(horizontal: 16.0),

      // Avatar (network image). You can add a placeholder if needed.
      leading: SmartCircleAvatar(image: data.avatarUrl, radius: 24),

      // Title row: channel title + right-aligned date
      title: Row(
        children: [
          Expanded(
            child: Text(
              data.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: titleStyle,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            data.date,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: dateStyle,
          ),
        ],
      ),

      // One-line subtitle (secondary color)
      subtitle: Text(
        data.subtitle,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: subtitleStyle,
      ),

      // Optional unread badge on the trailing side
      trailing: (data.badge == null)
          ? null
          : Container(
              // Use primary for brand/cta color; onPrimary for legible text
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: scheme.primary,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                '${data.badge}',
                style: text.labelSmall?.copyWith(
                  color: scheme.onPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

      // Tap behavior (placeholder)
      onTap: () {},
    );
  }
}
