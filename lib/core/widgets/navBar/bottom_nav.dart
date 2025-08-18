import 'package:flutter/material.dart';

/// WhatsApp-like bottom navigation (UI-only)
class BottomNav extends StatelessWidget {
  const BottomNav({
    super.key,
    required this.currentIndex,
    required this.onChanged,
  });
  final int currentIndex;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: currentIndex,
      onDestinationSelected: onChanged,
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.chat_bubble_outline),
          label: 'Chats',
        ),
        NavigationDestination(
          icon: Icon(Icons.motion_photos_pause_outlined),
          label: 'Updates',
        ),
        NavigationDestination(
          icon: Icon(Icons.groups_2_outlined),
          label: 'Communities',
        ),
        NavigationDestination(icon: Icon(Icons.call_outlined), label: 'Calls'),
      ],
    );
  }
}
