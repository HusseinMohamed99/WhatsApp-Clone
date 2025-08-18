import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:whatsapp_clone/core/theming/colorsManager/color_manager.dart';

ThemeData buildDarkTheming({required TextTheme textTheme}) {
  return ThemeData(
    scaffoldBackgroundColor: ColorManager.scafolldColorDark,

    appBarTheme: const AppBarTheme(
      backgroundColor: ColorManager.scafolldColorDark,
      elevation: 0,
      centerTitle: false,
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarColor: ColorManager.scafolldColorDark,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.light,
        systemNavigationBarColor: ColorManager.scafolldColorDark,
      ),
    ),

    colorScheme: ColorScheme.fromSeed(
      seedColor: ColorManager.scafolldColorDark,
      brightness: Brightness.dark,
    ),

    textTheme: textTheme,

    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: ColorManager.scafolldColorDark,
      selectedItemColor: ColorManager.mainWhite,
      selectedIconTheme: IconThemeData(color: ColorManager.mainWhite),
      unselectedItemColor: ColorManager.mainWhite,
      unselectedIconTheme: IconThemeData(color: ColorManager.mainWhite),

      // ✅ بدل selected/unselectedFontSize
      selectedLabelStyle: TextStyle(fontSize: 12),
      unselectedLabelStyle: TextStyle(fontSize: 12),

      showSelectedLabels: true,
      showUnselectedLabels: true,
      elevation: 0,
      type: BottomNavigationBarType.fixed,
    ),
  );
}
