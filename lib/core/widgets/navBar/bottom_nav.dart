import 'package:flutter/material.dart';
import 'package:whatsapp_clone/core/theming/colorsManager/color_manager.dart';

/// WhatsApp-like NavigationBar (Material 3) with green pill indicator.
/// - Matches the screenshot: pill background
/// on selected item, labels always shown.
/// - No badges. Top divider like WhatsApp.
class BottomNav extends StatelessWidget {
  const BottomNav({
    super.key,
    required this.currentIndex,
    required this.onChanged,
    this.backgroundColor,
    this.indicatorColor,
    this.selectedColor,
    this.unselectedColor,
    this.borderColor,
    this.height = 80,
  });

  final int currentIndex;
  final ValueChanged<int> onChanged;

  // Optional overrides; fall back to theme-friendly defaults.
  final Color? backgroundColor; // bar bg
  final Color? indicatorColor; // pill behind selected
  final Color? selectedColor; // icon/label on selected
  final Color? unselectedColor; // icon/label on unselected
  final Color? borderColor; // top divider
  final double height;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final navTheme = theme.bottomNavigationBarTheme;

    // Defaults aligned with WhatsApp look (light mode).
    // Dark mode auto-resolves below.
    final bool isDark = theme.brightness == Brightness.dark;

    final Color bg =
        backgroundColor ??
        (navTheme.backgroundColor ??
            (isDark ? ColorManager.scafolldColorDark : ColorManager.mainWhite));

    final Color sel =
        selectedColor ??
        (navTheme.selectedItemColor ?? ColorManager.waGreen); // WA green

    final Color unsel =
        unselectedColor ??
        (navTheme.unselectedItemColor ?? ColorManager.waGray); // WA gray

    final Color pill =
        indicatorColor ??
        (isDark
            ? const Color(0x2625D366) // ~15% WA green in dark
            : const Color(0x3325D366)); // ~20% WA green in light

    // Theme the NavigationBar (icon + label colors by state)
    final navBarTheme = NavigationBarTheme(
      data: NavigationBarThemeData(
        iconTheme: WidgetStateProperty.resolveWith<IconThemeData>((states) {
          final color = states.contains(WidgetState.selected) ? sel : unsel;
          return IconThemeData(color: color, size: 24);
        }),
        labelTextStyle: WidgetStateProperty.resolveWith<TextStyle>((states) {
          final color = states.contains(WidgetState.selected) ? sel : unsel;
          return TextStyle(
            color: color,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          );
        }),
        indicatorColor: pill, // green pill
        height: height,
        // Remove elevation/overlay tint for flat look
        surfaceTintColor: Colors.transparent,
        backgroundColor: bg,
      ),
      child: SafeArea(
        top: false,
        child: NavigationBar(
          backgroundColor: bg,
          indicatorColor: pill,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
          selectedIndex: currentIndex,
          onDestinationSelected: onChanged,
          destinations: const [
            NavigationDestination(
              // filled vs outline to emphasize selection (like WA)
              selectedIcon: Icon(Icons.chat),
              icon: Icon(Icons.chat_outlined),
              label: 'Chats',
            ),
            NavigationDestination(
              selectedIcon: Icon(Icons.sync),
              icon: Icon(Icons.sync_outlined),
              label: 'Updates',
            ),
            NavigationDestination(
              selectedIcon: Icon(Icons.groups),
              icon: Icon(Icons.groups_outlined),
              label: 'Communities',
            ),
            NavigationDestination(
              selectedIcon: Icon(Icons.call),
              icon: Icon(Icons.call_outlined),
              label: 'Calls',
            ),
          ],
        ),
      ),
    );

    return navBarTheme;
  }
}
