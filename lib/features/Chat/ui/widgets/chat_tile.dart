import 'package:flutter/material.dart';
import 'package:whatsapp_clone/core/helpers/dimensions/dimensions.dart';
import 'package:whatsapp_clone/core/helpers/responsive/spacing.dart';
import 'package:whatsapp_clone/core/widgets/images/custom_smart_circle_avatar.dart';
import 'package:whatsapp_clone/features/Chat/data/model/chat_item.dart';

/// Single chat row that matches WhatsApp list item (UI-only)
class ChatTile extends StatelessWidget {
  const ChatTile({super.key, required this.item, required this.color});
  final ChatUiItem item;
final Color color;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: SmartCircleAvatar(image: item.avatarUrl!, radius: 24),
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
          Text(
            item.date,
            style:  TextStyle(fontSize: 12, color:color),
          ),
        ],
      ),
      subtitle: Text(
        item.subtitle,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: item.unread > 0
          ? Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: const Color(0xFF25D366),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                '${item.unread}',
                style:  TextStyle(
                  color:color,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            )
          : null,
      onTap: () {}, // UI-only
    );
  }
}
