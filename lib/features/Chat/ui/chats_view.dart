import 'package:flutter/material.dart';
import 'package:whatsapp_clone/core/helpers/dimensions/dimensions.dart';
import 'package:whatsapp_clone/core/helpers/responsive/spacing.dart';
import 'package:whatsapp_clone/features/Chat/data/model/chat_item.dart';
import 'package:whatsapp_clone/features/Chat/ui/widgets/chat_tile.dart';
import 'package:whatsapp_clone/features/Chat/ui/widgets/search_capsule.dart';

/// Chats screen layout (UI-only, fully theme-driven)
class ChatsPage extends StatelessWidget {
  const ChatsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final items = mockChats;

    return Scaffold(
      appBar: AppBar(
        // Title & icon colors come from AppBarTheme / colorScheme by default
        title: Text(
          'WhatsApp',
          // Prefer themed text style; you can customize in AppBarTheme
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
            color: theme.appBarTheme.titleTextStyle?.color ?? scheme.primary,
          ),
        ),
        actions: [
          Icon(
            Icons.camera_alt_outlined,
            color: theme.appBarTheme.iconTheme?.color,
          ),
          horizontalSpacing(kSpacingMedium),
          Icon(Icons.more_vert, color: theme.appBarTheme.iconTheme?.color),
          horizontalSpacing(kSpacingSmall),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        heroTag: 'chat-fab',
        onPressed: () {},
        // Colors controlled by FloatingActionButtonTheme in ThemeData
        child: const Icon(Icons.add),
      ),

      body: Column(
        children: [
          // Themed search capsule
          const SearchCapsule(hint: 'Ask Meta AI or Search'),
          verticalSpacing(kSpacingMedium),

          Expanded(
            child: ListView.separated(
              itemCount: items.length,
              separatorBuilder: (_, _) => verticalSpacing(0),
              itemBuilder: (_, i) => ChatTile(
                item: items[i],
                // Pass only semantic colors from scheme/textTheme where needed
                color: scheme.onSurface, // Example: text/icon color that adapts
              ),
            ),
          ),
        ],
      ),
    );
  }
}
