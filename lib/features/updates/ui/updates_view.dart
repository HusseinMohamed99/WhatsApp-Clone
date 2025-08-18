import 'package:flutter/material.dart';
import 'package:whatsapp_clone/core/helpers/dimensions/dimensions.dart';
import 'package:whatsapp_clone/core/helpers/responsive/spacing.dart';
import 'package:whatsapp_clone/features/updates/ui/widgets/channel_tile.dart';
import 'package:whatsapp_clone/features/updates/ui/widgets/status_stories_bar.dart';

/// Updates page: Status stories + Channels list (UI-only, fully theme-driven)
class UpdatesPage extends StatelessWidget {
  const UpdatesPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Pull theme & color scheme to avoid manual dark/light branching
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final textTheme = theme.textTheme;

    final channels = _mockChannels;

    return Scaffold(
      appBar: AppBar(
        // Title color comes from AppBarTheme/foregroundColor by default
        title: Text(
          'Updates',
          // Prefer themed text style; color resolves via AppBarTheme
          style:
              theme.appBarTheme.titleTextStyle ??
              textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
        ),
        actions: [
          // Icons respect AppBarTheme.iconTheme; fallback to onSurface for safety
          Icon(
            Icons.search,
            color: theme.appBarTheme.iconTheme?.color ?? scheme.onSurface,
          ),
          horizontalSpacing(kSpacingMedium),
          Icon(
            Icons.more_vert,
            color: theme.appBarTheme.iconTheme?.color ?? scheme.onSurface,
          ),
          horizontalSpacing(kSpacingSmall),
        ],
      ),

      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Small pencil bubble above the FAB (UI-only)
          Container(
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              // Use surfaceVariant for subtle container that adapts to theme
              color: scheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(16),
            ),
            child: IconButton(
              // Icon color uses onSurfaceVariant for proper contrast
              color: scheme.onSurfaceVariant,
              icon: const Icon(Icons.edit),
              onPressed: () {},
              tooltip: 'New Status',
            ),
          ),

          // Main camera FAB; colors controlled via FloatingActionButtonTheme in ThemeData
          FloatingActionButton(
            onPressed: () {},
            child: const Icon(Icons.camera_alt_outlined),
          ),
        ],
      ),

      body: ListView(
        children: [
          verticalSpacing(kSpacingMedium),

          // Section title "Status" using themed text (adapts to dark/light)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Text(
              'Status',
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          verticalSpacing(kSpacingSmall),
          const StatusStoriesBar(), // horizontal stories
          verticalSpacing(kSpacingDefault),

          // Section title "Channels"
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Text(
              'Channels',
              style: textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          verticalSpacing(kSpacingSmall),

          // Channels list — each tile should read colors from Theme internally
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
