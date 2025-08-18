import 'package:flutter/material.dart';
import 'package:whatsapp_clone/core/routing/routes.dart';
import 'package:whatsapp_clone/features/Chat_Details/ui/chat_details_view.dart';
import 'package:whatsapp_clone/features/Home/ui/home_layout.dart';

class AppRouters {
  Route? generateRoute(RouteSettings settings) {
    // final arguments = settings.arguments;

    switch (settings.name) {
      case Routes.homeLayout:
        return MaterialPageRoute(builder: (_) => const HomeLayout());

      case Routes.chatDetailsView:
        return MaterialPageRoute(builder: (_) => const ChatDetailsView());

      default:
        return null;
    }
  }
}
