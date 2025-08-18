import 'package:get_it/get_it.dart';
import 'package:whatsapp_clone/core/logic/theming/change_theming_cubit.dart';
import 'package:whatsapp_clone/core/theming/styleManager/text_style.dart';
import 'package:whatsapp_clone/core/theming/themingManager/dark_theming.dart';
import 'package:whatsapp_clone/core/theming/themingManager/light_theming.dart';
import 'package:whatsapp_clone/features/Home/logic/navigation_cubit.dart';
final getIt = GetIt.instance;

/// Entry point to initialize all dependencies in the app
void setupGetIt({required bool isDarkMode}) {
  _registerThemingModule(isDarkMode); // theming module
  _registerNavigationModule(); // NEW: navigation module
}

/// Registers theming logic and configuration
void _registerThemingModule(bool isDarkMode) {
  // Use default context-independent TextThemes
  final lightTextTheme = AppTextStyleManager.lightTextTheme();
  final darkTextTheme = AppTextStyleManager.darkTextTheme();

  final theme = isDarkMode
      ? buildDarkTheming(textTheme: darkTextTheme)
      : buildLightTheming(textTheme: lightTextTheme);

  if (!getIt.isRegistered<ChangeThemingCubit>()) {
    getIt.registerSingleton<ChangeThemingCubit>(
      ChangeThemingCubit(
        initialTheme: theme,
        lightTextTheme: lightTextTheme,
        darkTextTheme: darkTextTheme,
        isDarkMode: isDarkMode,
      ),
    );
  }
}

/// Registers bottom navigation state management (Cubit)
void _registerNavigationModule() {
  if (!getIt.isRegistered<NavigationCubit>()) {
    getIt.registerLazySingleton<NavigationCubit>(NavigationCubit.new);
  }
}
