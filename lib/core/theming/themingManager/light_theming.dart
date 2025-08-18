import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:whatsapp_clone/core/theming/colorsManager/color_manager.dart';

ThemeData buildLightTheming({required TextTheme textTheme}) {
  return ThemeData(
    scaffoldBackgroundColor: ColorManager.mainWhite,

    appBarTheme: const AppBarTheme(
      backgroundColor: ColorManager.mainWhite,
      elevation: 0,
      centerTitle: false,
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarColor: ColorManager.mainWhite,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
        systemNavigationBarColor: ColorManager.mainWhite,
      ),
    ),

    colorScheme: ColorScheme.fromSeed(seedColor: ColorManager.mainBlue),

    textTheme: textTheme,

    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: ColorManager.mainWhite,
      selectedItemColor: ColorManager.waGreen,
      selectedIconTheme: IconThemeData(color: ColorManager.waGreen),
      unselectedItemColor: ColorManager.waGray,
      unselectedIconTheme: IconThemeData(color: ColorManager.waGray),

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
