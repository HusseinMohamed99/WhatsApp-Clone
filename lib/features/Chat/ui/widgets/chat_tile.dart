import 'package:flutter/material.dart';
import 'package:whatsapp_clone/features/Chat/ui/chats_view.dart';

/// Single chat row that matches WhatsApp list item (UI-only)
class ChatTile extends StatelessWidget {
  const ChatTile({super.key, required this.item});
  final ChatUiItem item;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: _avatar(),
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
          const SizedBox(width: 8),
          Text(
            item.date,
            style: const TextStyle(fontSize: 12, color: Colors.black54),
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
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            )
          : null,
      onTap: () {}, // UI-only
    );
  }

  Widget _avatar() {
    // If avatarUrl exists use it, else show letter avatar
    if (item.avatarUrl != null && item.avatarUrl!.isNotEmpty) {
      return CircleAvatar(
        radius: 24,
        backgroundImage: NetworkImage(item.avatarUrl!),
      );
    }
    return CircleAvatar(
      radius: 24,
      backgroundColor: item.letterBg ?? const Color(0xFFEFEFEF),
      child: Text(
        item.letter ?? '?',
        style: const TextStyle(
          fontWeight: FontWeight.w700,
          color: Colors.black87,
        ),
      ),
    );
  }
}
