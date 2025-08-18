import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:whatsapp_clone/core/helpers/dimensions/dimensions.dart';
import 'package:whatsapp_clone/core/helpers/extensions/navigation_extension.dart';
import 'package:whatsapp_clone/core/helpers/responsive/spacing.dart';
import 'package:whatsapp_clone/core/routing/routes.dart';
import 'package:whatsapp_clone/core/widgets/images/custom_smart_circle_avatar.dart';
import 'package:whatsapp_clone/features/Chat/data/model/chat_item.dart';

class ChatTile extends StatefulWidget {
  const ChatTile({super.key, required this.item, required this.color});
  final ChatUiItem item;
  final Color color;
  @override
  State<ChatTile> createState() => _ChatTileState();
}

class _ChatTileState extends State<ChatTile> {
  bool _tapping = false;
  Future<void> _handleTap() async {
    if (_tapping) return;
    setState(() => _tapping = true);
    await Future.delayed(const Duration(milliseconds: 220));
    if (!mounted) return;
    await context.pushNamed(Routes.chatDetailsView);
    if (mounted) setState(() => _tapping = false);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final item = widget.item;
    final color = widget.color;
    final leading = Stack(
      alignment: Alignment.center,
      children: [
        Container(
              width: 48,
              height: 48,
              decoration: const BoxDecoration(shape: BoxShape.circle),
            )
            .animate(target: _tapping ? 1 : 0)
            .scale(
              begin: const Offset(0.6, 0.6),
              end: const Offset(1.4, 1.4),
              duration: 280.ms,
              curve: Curves.easeOut,
            )
            .fade(begin: .28, end: 0, duration: 280.ms),
        SmartCircleAvatar(image: item.avatarUrl!, radius: 24)
            .animate(target: _tapping ? 1 : 0)
            .scale(
              begin: const Offset(1, 1),
              end: const Offset(1.06, 1.06),
              duration: 120.ms,
              curve: Curves.easeOut,
            )
            .then()
            .scale(
              end: const Offset(1, 1),
              duration: 120.ms,
              curve: Curves.easeIn,
            ),
      ],
    );
    final trailing = item.unread > 0
        ? Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: const Color(0xFF25D366),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '${item.unread}',
                  style: TextStyle(
                    color: color,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              )
              .animate(target: _tapping ? 1 : 0)
              .scale(
                begin: const Offset(1, 1),
                end: const Offset(1.18, 1.18),
                duration: 120.ms,
              )
              .then()
              .scale(end: const Offset(1, 1), duration: 110.ms)
        : null;
    final dateText =
        Text(item.date, style: TextStyle(fontSize: 12, color: color))
            .animate(target: _tapping ? 1 : 0)
            .tint(color: theme.colorScheme.primary, end: .65, duration: 140.ms)
            .then()
            .tint(color: Colors.transparent, end: 0, duration: 1.ms);
    final tile = ListTile(
      onTap: _handleTap,
      leading: leading,
      title: Row(
        children: [
          Expanded(
            child: Text(
              item.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          horizontalSpacing(kSpacingSmall),
          dateText,
        ],
      ),
      subtitle: Text(
        item.subtitle,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: trailing,
    );
    return tile
        .animate(target: _tapping ? 1 : 0)
        .scale(
          begin: const Offset(1, 1),
          end: const Offset(0.975, 0.975),
          duration: 120.ms,
          curve: Curves.easeOut,
        )
        .rotate(begin: 0, end: -0.008, duration: 120.ms, curve: Curves.easeOut)
        .then()
        .scale(end: const Offset(1, 1), duration: 120.ms, curve: Curves.easeIn)
        .rotate(end: 0, duration: 120.ms, curve: Curves.easeIn);
  }
}
