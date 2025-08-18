import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:whatsapp_clone/core/theming/colorsManager/color_manager.dart';

ThemeData buildLightTheming({required TextTheme textTheme}) {
  // Map your brand colors to a ColorScheme that the whole app can consume.
  // This ensures consistent theming and automatic adaptation across widgets.
  final ColorScheme scheme =
      ColorScheme.fromSeed(
        seedColor: ColorManager.mainBlue, // Brand seed
      ).copyWith(
        // Map brand-specific accents to semantic roles
        primary: ColorManager.waGreen, // Main brand/cta color
        onPrimary: ColorManager.mainWhite, // Text/icons over primary
        surface: ColorManager.mainWhite, // App surfaces (e.g., AppBar bg)
        onSurface: ColorManager.mainBlack, // Text/icons on surfaces
        surfaceContainerHighest: ColorManager.secondWhite, // Cards / inputs background
        onSurfaceVariant: ColorManager.waGray, // Secondary text/icons
        // You can also map secondary/tertiary if needed
      );

  // Choose system UI overlay (status/navigation bar) to match light surfaces.
  const SystemUiOverlayStyle overlayForLightAppBar = SystemUiOverlayStyle(
    statusBarColor: Colors.transparent, // Transparent for edge-to-edge
    statusBarIconBrightness: Brightness.dark, // Dark icons on light bg
    statusBarBrightness: Brightness.light, // iOS counterpart
    systemNavigationBarColor: Colors.white,
    systemNavigationBarIconBrightness: Brightness.dark,
  );

  return ThemeData(
    useMaterial3: true, // Modern Material 3 design
    colorScheme: scheme,

    // Provide a consistent scaffold background that matches scheme.surface
    scaffoldBackgroundColor: scheme.surface,

    // Typography – supply your project text theme and ensure contrast
    textTheme: textTheme.apply(
      bodyColor: scheme.onSurface,
      displayColor: scheme.onSurface,
    ),

    // AppBar styling bound to the ColorScheme (no hard-coded colors)
    appBarTheme: AppBarTheme(
      backgroundColor: scheme.surface,
      foregroundColor: scheme.onSurface, // title & icons color
      elevation: 0,
      centerTitle: false,
      systemOverlayStyle: overlayForLightAppBar,
      iconTheme: IconThemeData(color: scheme.onSurface),
      titleTextStyle: textTheme.titleLarge?.copyWith(
        color: scheme.onSurface,
        fontWeight: FontWeight.w700,
      ),
    ),

    // Input fields (used by SearchCapsule) take colors from the scheme
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: scheme.surfaceContainerHighest, // Subtle bg for search / inputs
      hintStyle: TextStyle(color: scheme.onSurfaceVariant),
      prefixIconColor: scheme.onSurfaceVariant,
      contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30),
        borderSide: BorderSide.none,
      ),
    ),

    // Icons default color across the app
    iconTheme: IconThemeData(color: scheme.onSurface),

    // FAB uses the brand primary automatically
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: scheme.primary,
      foregroundColor: scheme.onPrimary,
      elevation: 3,
    ),

    // BottomNavigationBar fully bound to the scheme
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: scheme.surface,
      selectedItemColor: scheme.primary, // Brand color
      unselectedItemColor: scheme.onSurfaceVariant, // Muted color
      selectedIconTheme: IconThemeData(color: scheme.primary),
      unselectedIconTheme: IconThemeData(color: scheme.onSurfaceVariant),
      selectedLabelStyle: const TextStyle(fontSize: 12),
      unselectedLabelStyle: const TextStyle(fontSize: 12),
      showSelectedLabels: true,
      showUnselectedLabels: true,
      elevation: 0,
      type: BottomNavigationBarType.fixed,
    ),

    // Dividers consistent with M3 spec
    dividerTheme: DividerThemeData(
      color: scheme.outlineVariant,
      thickness: 1,
      space: 0,
    ),

    // Card/ListTile defaults (optional but keeps UI consistent)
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
