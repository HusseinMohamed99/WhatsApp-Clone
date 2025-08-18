import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:whatsapp_clone/core/theming/colorsManager/color_manager.dart';

/// Builds the light theme for the app, customizing colors,
///  fonts, and system UI overlays.
/// [textTheme] is the TextTheme to apply throughout
///  the app (supports dynamic theming).
ThemeData buildLightTheming({required TextTheme textTheme}) {
  return ThemeData(

    // Set scaffold background to pure white.
    scaffoldBackgroundColor: ColorManager.mainWhite,

    // Configure the AppBar appearance and system overlays.
    appBarTheme: const AppBarTheme(
      backgroundColor: ColorManager.mainWhite,
      elevation: 0,
      centerTitle: true,
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarColor: ColorManager.mainWhite,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
        systemNavigationBarColor: ColorManager.mainWhite,
      ),
    ),

    // Generate a color scheme seeded by primaryBlue for consistent colors.
    colorScheme: ColorScheme.fromSeed(seedColor: ColorManager.mainBlue),

    // Apply the passed TextTheme.
    textTheme: textTheme,

    // Customize bottom navigation bar appearance.
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: ColorManager.mainWhite,
    ),
  );
}
