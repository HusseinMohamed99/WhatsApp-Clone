import 'package:flutter/material.dart';
import 'package:whatsapp_clone/features/Chat/ui/widgets/chat_tile.dart';
import 'package:whatsapp_clone/features/Chat/ui/widgets/search_capsule.dart';

/// Chats screen layout (UI-only)
class ChatsPage extends StatelessWidget {
  const ChatsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final items = _mockChats; // static list for layout only

    return Scaffold(
      appBar: AppBar(
        // WhatsApp brand title
        title: const Text(
          'WhatsApp',
          style: TextStyle(
            fontWeight: FontWeight.w800,
            color: Color(0xFF128C7E),
          ),
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: .4,
        actions: const [
          Icon(Icons.camera_alt_outlined),
          SizedBox(width: 12),
          Icon(Icons.more_vert),
          SizedBox(width: 8),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        // Plus bubble (UI-only)
        backgroundColor: const Color(0xFF25D366),
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          const SearchCapsule(hint: 'Ask Meta AI or Search'),
          const Divider(height: 0),
          Expanded(
            // Chat list mimicking screenshot
            child: ListView.separated(
              itemCount: items.length,
              separatorBuilder: (_, _) => const Divider(height: 0),
              itemBuilder: (_, i) => ChatTile(item: items[i]),
            ),
          ),
        ],
      ),
    );
  }
}

/// Simple data holder for UI-only
class ChatUiItem {
  final String name, subtitle, date;
  final String? avatarUrl; // null -> letter avatar
  final String? letter;
  final Color? letterBg;
  final int unread;
  ChatUiItem({
    required this.name,
    required this.subtitle,
    required this.date,
    this.avatarUrl,
    this.letter,
    this.letterBg,
    this.unread = 0,
  });
}

// Matches your screenshot roughly
final _mockChats = <ChatUiItem>[
  ChatUiItem(
    name: '+20 12 76591773',
    subtitle: 'ان شاء الله',
    date: '14/08/2025',
    avatarUrl: 'https://i.pravatar.cc/100?img=68',
  ),
  ChatUiItem(
    name: 'WhatsApp',
    subtitle: '📹 New: Add multiple photos to a status with lay…',
    date: '14/08/2025',
    avatarUrl:
        'https://upload.wikimedia.org/wikipedia/commons/6/6b/WhatsApp.svg',
    unread: 6,
  ),
  ChatUiItem(
    name: 'Vodafone',
    subtitle: '📹 Video',
    date: '28/07/2025',
    avatarUrl: 'https://i.pravatar.cc/100?img=11',
  ),
  ChatUiItem(
    name: '+971 50 534 4683',
    subtitle: '✅ JSON file or CSV او هيكون',
    date: '20/07/2025',
    letter: 'N',
    letterBg: const Color(0xFFE8E2FF),
  ),
  ChatUiItem(
    name: '+20 12 72165108',
    subtitle: '+20 12 72165108 reacted 👍🏼 to "مفيش مشكلة هيتحدد مع…',
    date: '07/05/2025',
    avatarUrl: 'https://i.pravatar.cc/100?img=14',
  ),
  ChatUiItem(
    name: 'Nabo',
    subtitle: '✅  0:19',
    date: '28/04/2025',
    letter: 'N',
    letterBg: const Color(0xFFF1F1F1),
  ),
  ChatUiItem(
    name: '+20 10 97162054',
    subtitle: "Dear Hussein, I'm thrilled to inform you that you h…",
    date: '24/03/2025',
    letter: 'M',
    letterBg: const Color(0xFFD6F3EB),
  ),
  ChatUiItem(
    name: '+20 11 13693876',
    subtitle: '✅ جديد  ... هنتكلميني يوم الاتنين نحدد معاد',
    date: '27/02/2025',
    avatarUrl: 'https://i.pravatar.cc/100?img=22',
  ),
];
