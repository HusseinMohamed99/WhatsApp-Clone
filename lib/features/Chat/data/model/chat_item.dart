import 'package:flutter/material.dart';

/// Simple data holder for UI-only
class ChatUiItem {
  ChatUiItem({
    required this.name,
    required this.subtitle,
    required this.date,
    this.avatarUrl,
    this.letter,
    this.letterBg,
    this.unread = 0,
  });
  final String name, subtitle, date;
  final String? avatarUrl; // null -> letter avatar
  final String? letter;
  final Color? letterBg;
  final int unread;
}

// Matches your screenshot roughly
final mockChats = <ChatUiItem>[
  ChatUiItem(
    name: '+20 12 76331742',
    subtitle: 'ان شاء الله',
    date: '14/08/2025',
    avatarUrl: 'https://i.pravatar.cc/100?img=68',
  ),
  ChatUiItem(
    name: 'Vodafone',
    subtitle: '📹 Video',
    date: '28/07/2025',
    avatarUrl: 'https://i.pravatar.cc/100?img=11',
  ),
  ChatUiItem(
    name: '+971 50 534 4683',
    subtitle: 'JSON file or CSV او هيكون',
    date: '20/07/2025',
    avatarUrl: 'https://i.pravatar.cc/100?img=30',
  ),
  ChatUiItem(
    name: '+20 12 72165108',
    subtitle: '+20 12 72165108 reacted 👍🏼 to "مفيش مشكلة هيتحدد مع…',
    date: '07/05/2025',
    avatarUrl: 'https://i.pravatar.cc/100?img=14',
  ),
  ChatUiItem(
    name: 'Nabo',
    subtitle: '0:19',
    date: '28/04/2025',
    avatarUrl: 'https://i.pravatar.cc/100?img=45',
  ),
  ChatUiItem(
    name: '+20 10 97162054',
    subtitle: "Dear Hussein, I'm thrilled to inform you that you h…",
    date: '24/03/2025',
    avatarUrl: 'https://i.pravatar.cc/100?img=65',
  ),
  ChatUiItem(
    name: '+20 11 13693876',
    subtitle: 'جديد  ... هنتكلميني يوم الاتنين نحدد معاد',
    date: '27/02/2025',
    avatarUrl: 'https://i.pravatar.cc/100?img=22',
  ),
  ChatUiItem(
    name: 'Tech Support',
    subtitle: 'Please check the latest update...',
    date: '25/02/2025',
    avatarUrl: 'https://i.pravatar.cc/100?img=1',
  ),
  ChatUiItem(
    name: '+44 20 7123 4567',
    subtitle: 'Meeting scheduled for tomorrow at 10 AM',
    date: '24/02/2025',
    avatarUrl: 'https://i.pravatar.cc/100?img=33',
  ),
  ChatUiItem(
    name: 'Project Team',
    subtitle: '📎 Document shared',
    date: '23/02/2025',
    avatarUrl: 'https://i.pravatar.cc/100?img=63',
  ),
  ChatUiItem(
    name: '+1 555 0123',
    subtitle: 'Thanks for the information!',
    date: '22/02/2025',
    avatarUrl: 'https://i.pravatar.cc/100?img=41',
    unread: 1,
  ),
  ChatUiItem(
    name: 'Marketing Team',
    subtitle: '🎯 Campaign updates...',
    date: '21/02/2025',
    avatarUrl: 'https://i.pravatar.cc/100?img=3',
  ),
  ChatUiItem(
    name: '+81 3 1234 5678',
    subtitle: 'おはようございます',
    date: '20/02/2025',
    avatarUrl: 'https://i.pravatar.cc/100?img=55',
  ),
  ChatUiItem(
    name: 'HR Department',
    subtitle: 'Your leave request has been approved',
    date: '19/02/2025',
    avatarUrl: 'https://i.pravatar.cc/100?img=32',
  ),
  ChatUiItem(
    name: '+33 1 23 45 67 89',
    subtitle: 'Merci beaucoup!',
    date: '18/02/2025',
    avatarUrl: 'https://i.pravatar.cc/100?img=60',
  ),
  ChatUiItem(
    name: 'IT Support',
    subtitle: '🔧 System maintenance notification',
    date: '17/02/2025',
    avatarUrl: 'https://i.pravatar.cc/100?img=12',
  ),
  ChatUiItem(
    name: '+49 30 1234567',
    subtitle: 'Danke für die Informationen',
    date: '16/02/2025',
    avatarUrl: 'https://i.pravatar.cc/100?img=70',
    unread: 3,
  ),
];
