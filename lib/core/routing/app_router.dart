import 'package:flutter/material.dart';
import 'package:whatsapp_clone/core/widgets/errors/custom_error_widget.dart';

class AppRouters {
  Route? generateRoute(RouteSettings settings) {
    // final arguments = settings.arguments;

    switch (settings.name) {
      // case Routes.usersView:
      //   return MaterialPageRoute(
      //     builder: (_) => BlocProvider(
      //       create: (_) => getIt<UsersCubit>()..loadUsersPage(2),
      //       child: const UsersView(),
      //     ),
      //   );
      // case Routes.singleUserDetailsView:
      //   final id = settings.arguments as int?;
      //   if (id == null) {
      //     return _errorRoute();
      //   }
      //   return MaterialPageRoute(
      //     builder: (_) => BlocProvider(
      //       create: (_) => getIt<UserDetailsCubit>()..load(id),
      //       child: UserDetailsPage(userId: id),
      //     ),
      //   );

      default:
        return null;
    }
  }

  Route<dynamic> _errorRoute() {
    return MaterialPageRoute(
      builder: (_) => const CustomErrorTextWidget(
        errorMessage: 'Page not found or invalid arguments',
      ),
    );
  }
}
