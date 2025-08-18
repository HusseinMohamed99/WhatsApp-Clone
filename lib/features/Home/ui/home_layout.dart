import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:whatsapp_clone/core/di/dependency_injection.dart';
import 'package:whatsapp_clone/core/widgets/navBar/bottom_nav.dart';
import 'package:whatsapp_clone/features/Chat/ui/chats_view.dart';
import 'package:whatsapp_clone/features/Home/logic/navigation_cubit.dart';
import 'package:whatsapp_clone/features/updates/ui/updates_view.dart';

class HomeLayout extends StatelessWidget {
  const HomeLayout({super.key});

  static const List<Widget> _pages = <Widget>[
    ChatsPage(),
    UpdatesPage(),
    Center(child: Text('Communities (Comming Soon 🆕)')),
    Center(child: Text('Calls (Comming Soon 🆕)')),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      // Provide the DI-managed cubit instance to keep state across routes
      value: getIt<NavigationCubit>(),
      child: BlocBuilder<NavigationCubit, int>(
        builder: (context, currentIndex) {
          return Scaffold(
            body: IndexedStack(index: currentIndex, children: _pages),
            bottomNavigationBar: BottomNav(
              currentIndex: currentIndex,
              onChanged: (i) => context.read<NavigationCubit>().setTab(i),
            ),
          );
        },
      ),
    );
  }
}
