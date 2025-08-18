import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:whatsapp_clone/core/theming/colorsManager/color_manager.dart';

ThemeData buildDarkTheming({required TextTheme textTheme}) {
  // Build a dark ColorScheme derived from your brand seed,
  // then map brand colors to semantic roles for consistency.
  final ColorScheme scheme =
      ColorScheme.fromSeed(
        seedColor: ColorManager.scafolldColorDark, // dark seed base
        brightness: Brightness.dark,
      ).copyWith(
        // Brand mappings for dark mode
        primary: ColorManager.waGreen, // brand CTA color
        onPrimary: ColorManager.mainWhite, // text/icons over primary
        surface: ColorManager.scafolldColorDark, // main app surfaces
        onSurface: ColorManager.mainWhite, // high-contrast text/icons
        surfaceContainerHighest: ColorManager.darkGrayColor, // cards/inputs bg
        onSurfaceVariant: ColorManager.lightGrayColor, // secondary text/icons
        // Add secondary/tertiary if your design uses them
      );

  // System UI overlay for dark surfaces (status/navigation bars)
  const SystemUiOverlayStyle overlayForDarkAppBar = SystemUiOverlayStyle(
    statusBarColor: Colors.transparent, // edge-to-edge
    statusBarIconBrightness: Brightness.light,
    statusBarBrightness: Brightness.dark, // iOS counterpart
    systemNavigationBarColor: Colors.black,
    systemNavigationBarIconBrightness: Brightness.light,
  );

  return ThemeData(
    useMaterial3: true, // Opt in to Material 3
    colorScheme: scheme,

    // Keep scaffold background aligned with scheme.surface
    scaffoldBackgroundColor: scheme.surface,

    // Typography with proper contrast on dark surfaces
    textTheme: textTheme.apply(
      bodyColor: scheme.onSurface,
      displayColor: scheme.onSurface,
    ),

    // AppBar pulls colors from the scheme (no hard-coded colors)
    appBarTheme: AppBarTheme(
      backgroundColor: scheme.surface,
      foregroundColor: scheme.onSurface, // title & icons
      elevation: 0,
      centerTitle: false,
      systemOverlayStyle: overlayForDarkAppBar,
      iconTheme: IconThemeData(color: scheme.onSurface),
      titleTextStyle: textTheme.titleLarge?.copyWith(
        color: scheme.onSurface,
        fontWeight: FontWeight.w700,
      ),
    ),

    // Inputs (used by SearchCapsule) themed for dark mode
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: scheme.surfaceContainerHighest, // subtle dark bg
      hintStyle: TextStyle(color: scheme.onSurfaceVariant),
      prefixIconColor: scheme.onSurfaceVariant,
      contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30),
        borderSide: BorderSide.none,
      ),
    ),

    // Default icon color for dark
    iconTheme: IconThemeData(color: scheme.onSurface),

    // FAB uses brand primary with correct onPrimary contrast
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: scheme.primary,
      foregroundColor: scheme.onPrimary,
      elevation: 3,
    ),

    // Bottom navigation bound to scheme (no direct ColorManager usage)
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: scheme.surface,
      selectedItemColor: scheme.primary, // brand highlight
      unselectedItemColor: scheme.onSurfaceVariant, // muted text/icons
      selectedIconTheme: IconThemeData(color: scheme.primary),
      unselectedIconTheme: IconThemeData(color: scheme.onSurfaceVariant),
      selectedLabelStyle: const TextStyle(fontSize: 12),
      unselectedLabelStyle: const TextStyle(fontSize: 12),
      showSelectedLabels: true,
      showUnselectedLabels: true,
      elevation: 0,
      type: BottomNavigationBarType.fixed,
    ),

    // Dividers consistent with dark palette
    dividerTheme: DividerThemeData(
      color: scheme.outlineVariant,
      thickness: 1,
      space: 0,
    ),

    // Optional: unify cards & list tiles on dark
    cardTheme: CardThemeData(
      color: scheme.surface,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
    listTileTheme: ListTileThemeData(
      iconColor: scheme.onSurfaceVariant,
      textColor: scheme.onSurface,
    ),
  );
}
