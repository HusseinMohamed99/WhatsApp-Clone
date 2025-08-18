import 'package:flutter/material.dart';
import 'package:whatsapp_clone/core/widgets/navBar/bottom_nav.dart';
import 'package:whatsapp_clone/features/Chat/ui/chats_view.dart';
import 'package:whatsapp_clone/features/updates/ui/updates_view.dart';


/// Root layout with bottom navigation only (UI-only)
class HomeLayout extends StatefulWidget {
  const HomeLayout({super.key});

  @override
  State<HomeLayout> createState() => _HomeLayoutState();
}

class _HomeLayoutState extends State<HomeLayout> {
  int _index = 0;

  // Pages for each tab (UI-only)
  final _pages = const [
    ChatsPage(),
    UpdatesPage(),
    Center(child: Text('Communities (UI-only)')),
    Center(child: Text('Calls (UI-only)')),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Render current page
      body: _pages[_index],
      // WhatsApp-like bottom nav (static)
      bottomNavigationBar: BottomNav(
        currentIndex: _index,
        onChanged: (i) => setState(() => _index = i),
      ),
    );
  }
}
