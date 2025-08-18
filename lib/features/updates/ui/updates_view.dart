import 'package:flutter/material.dart';
import 'package:whatsapp_clone/core/di/dependency_injection.dart';
import 'package:whatsapp_clone/core/helpers/dimensions/dimensions.dart';
import 'package:whatsapp_clone/core/helpers/responsive/spacing.dart';
import 'package:whatsapp_clone/core/logic/theming/change_theming_cubit.dart';
import 'package:whatsapp_clone/core/theming/colorsManager/color_manager.dart';
import 'package:whatsapp_clone/features/updates/ui/widgets/channel_tile.dart';
import 'package:whatsapp_clone/features/updates/ui/widgets/status_stories_bar.dart';

/// Updates page: Status stories + Channels list (UI-only)
class UpdatesPage extends StatelessWidget {
  const UpdatesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final channels = _mockChannels;
    final isDarkMode = getIt<ChangeThemingCubit>().state.isDarkMode;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Updates',
          style: TextStyle(
            color: isDarkMode ? ColorManager.mainWhite : ColorManager.mainBlack,
          ),
        ),
        actions: [
          Icon(
            Icons.search,
            color: isDarkMode ? ColorManager.mainWhite : ColorManager.mainBlack,
          ),
          horizontalSpacing(kSpacingMedium),
          Icon(
            Icons.more_vert,
            color: isDarkMode ? ColorManager.mainWhite : ColorManager.mainBlack,
          ),
          horizontalSpacing(kSpacingSmall),
        ],
      ),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // small pencil bubble (UI-only)
          Container(
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: isDarkMode
                  ? ColorManager.darkGrayColor
                  : ColorManager.secondWhite,
              borderRadius: BorderRadius.circular(16),
            ),
            child: IconButton(
              color: isDarkMode
                  ? ColorManager.mainWhite
                  : ColorManager.mainBlack,

              icon: const Icon(Icons.edit),
              onPressed: () {},
            ),
          ),
          FloatingActionButton(
            onPressed: () {},
            backgroundColor: const Color(0xFF25D366),
            child: const Icon(Icons.camera_alt_outlined),
          ),
        ],
      ),
      body: ListView(
        children: [
          verticalSpacing(kSpacingMedium),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0),
            child: Text('Status', style: TextStyle(fontSize: 18)),
          ),
          verticalSpacing(kSpacingSmall),
          const StatusStoriesBar(), // horizontal stories
          verticalSpacing(kSpacingDefault),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0),
            child: Text('Channels', style: TextStyle(fontSize: 16)),
          ),
          verticalSpacing(kSpacingSmall),
          ...channels.map((c) => ChannelTile(data: c)),
          verticalSpacing(kSpacingDefault),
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
