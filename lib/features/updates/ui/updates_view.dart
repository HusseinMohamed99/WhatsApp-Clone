import 'package:flutter/material.dart';
import 'package:whatsapp_clone/features/updates/ui/widgets/channel_tile.dart';
import 'package:whatsapp_clone/features/updates/ui/widgets/status_stories_bar.dart';

/// Updates page: Status stories + Channels list (UI-only)
class UpdatesPage extends StatelessWidget {
  const UpdatesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final channels = _mockChannels;

    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: const Text('Updates'),
        elevation: .4,
        actions: const [
          Icon(Icons.search),
          SizedBox(width: 12),
          Icon(Icons.more_vert),
          SizedBox(width: 8),
        ],
      ),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // small pencil bubble (UI-only)
          Container(
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(.1), blurRadius: 8),
              ],
            ),
            child: IconButton(icon: const Icon(Icons.edit), onPressed: () {}),
          ),
          FloatingActionButton(
            onPressed: () {},
            backgroundColor: const Color(0xFF25D366),
            child: const Icon(Icons.photo_camera),
          ),
        ],
      ),
      body: ListView(
        children: [
          const SizedBox(height: 12),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0),
            child: Text(
              'Status',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
            ),
          ),
          const SizedBox(height: 8),
          const StatusStoriesBar(), // horizontal stories
          const SizedBox(height: 16),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0),
            child: Text(
              'Channels',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
            ),
          ),
          const SizedBox(height: 8),
          ...channels.map((c) => ChannelTile(data: c)),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

/// Channel data holder (UI-only)
class ChannelData {
  ChannelData({
    required this.title,
    required this.subtitle,
    required this.date,
    required this.avatarUrl,
    this.badge,
  });
  final String title, subtitle, date, avatarUrl;
  final int? badge;
}

final _mockChannels = <ChannelData>[
  ChannelData(
    title: 'Job Hunters 🚀🔥',
    subtitle: 'https://www.linkedin.com/posts/dr-mohamed-ezzat…',
    date: 'Yesterday',
    avatarUrl: 'https://i.pravatar.cc/100?img=21',
  ),
  ChannelData(
    title: 'Jobs in Egypt "حاسبات"',
    subtitle: 'إحنا بندور على مدربين ب…',
    date: '16/08/2025',
    avatarUrl: 'https://i.pravatar.cc/100?img=24',
  ),
  ChannelData(
    title: 'Al Ahly SC',
    subtitle: 'إمام عاشور يشارك في التدريبات الجماعية…',
    date: '16/08/2025',
    avatarUrl: 'https://i.pravatar.cc/100?img=7',
    badge: 69,
  ),
  ChannelData(
    title: 'El Qalaa El Hamraa',
    subtitle: 'فرع القلعة الحمراء في ديبلو…',
    date: '12/08/2025',
    avatarUrl: 'https://i.pravatar.cc/100?img=6',
  ),
  ChannelData(
    title: 'Route 💙',
    subtitle: 'https://www.facebook.com/share/…',
    date: '2025',
    avatarUrl: 'https://i.pravatar.cc/100?img=3',
  ),
];
