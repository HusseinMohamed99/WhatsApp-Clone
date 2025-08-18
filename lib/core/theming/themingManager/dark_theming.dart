import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:whatsapp_clone/core/theming/colorsManager/color_manager.dart';

/// Builds the dark theme for the app, customizing colors,
///  fonts, and UI overlays.
/// [textTheme] is the TextTheme to apply throughout
/// the app (supports dynamic theming).
ThemeData buildDarkTheming({required TextTheme textTheme}) {
  return ThemeData(

    // Set scaffold background to primary dark color.
    scaffoldBackgroundColor: ColorManager.mainBlack,

    // Configure the AppBar appearance and system overlays.
    appBarTheme: const AppBarTheme(
      backgroundColor: ColorManager.mainBlack,
      elevation: 0,
      centerTitle: true,
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarColor: ColorManager.textBlackColor,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.light,
        systemNavigationBarColor: ColorManager.mainBlack,
      ),
    ),

    // Generate a color scheme seeded by mainBlack for consistent colors.
    colorScheme: ColorScheme.fromSeed(
      seedColor: ColorManager.mainBlack,
      brightness: Brightness.dark,
    ),

    // Apply the passed TextTheme.
    textTheme: textTheme,

    // Customize bottom navigation bar appearance.
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: ColorManager.textBlackColor,
    ),
  );
}
