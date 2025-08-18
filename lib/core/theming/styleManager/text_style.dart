import 'package:flutter/material.dart';
import 'package:whatsapp_clone/core/helpers/responsive/responsive_font_size.dart';
import 'package:whatsapp_clone/core/theming/colorsManager/color_manager.dart';
import 'package:whatsapp_clone/core/theming/styleManager/font_size.dart';
import 'package:whatsapp_clone/core/theming/styleManager/font_weight.dart';

/// Text theme built ONLY on sizes from the original code (s16, s14, s12).
/// - Provides Light/Dark variants
/// - Applies responsive font sizing (if context available)
/// - Keeps your color and weight helpers
class AppTextStyleManager {
  /// Light mode text theme using s16/s14/s12 only
  static TextTheme lightTextTheme([BuildContext? context]) =>
      _buildTextTheme(context, isDark: false);

  /// Dark mode text theme using s16/s14/s12 only
  static TextTheme darkTextTheme([BuildContext? context]) =>
      _buildTextTheme(context, isDark: true);

  /// Internal factory to map legacy styles to TextTheme slots
  static TextTheme _buildTextTheme(
    BuildContext? context, {
    required bool isDark,
  }) {
    final Color baseTextColor = isDark
        ? Colors.white
        : ColorManager.textBlackColor;

    return TextTheme(
      headlineSmall: _textStyle(
        context,
        fontSize: FontSizeHelper.s16,
        fontWeight: FontWeightHelper.semiBold,
        color: baseTextColor,
      ),
      titleMedium: _textStyle(
        context,
        fontSize: FontSizeHelper.s14,
        fontWeight: FontWeightHelper.semiBold,
        color: ColorManager.mainBlue,
      ),
      bodyLarge: _textStyle(
        context,
        fontSize: FontSizeHelper.s16,
        fontWeight: FontWeightHelper.medium,
        color: ColorManager.textBlackColor,
      ),
      bodyMedium: _textStyle(
        context,
        fontSize: FontSizeHelper.s16,
        fontWeight: FontWeightHelper.regular,
        color: ColorManager.mainBlack,
      ),
      bodySmall: _textStyle(
        context,
        fontSize: FontSizeHelper.s12,
        fontWeight: FontWeightHelper.regular,
        color: baseTextColor,
      ),
      titleSmall: _textStyle(
        context,
        fontSize: FontSizeHelper.s12,
        fontWeight: FontWeightHelper.regular,
        color: baseTextColor,
      ),
    );
  }

  /// Helper: applies responsive size if context != null
  static TextStyle _textStyle(
    BuildContext? context, {
    required double fontSize,
    required FontWeight fontWeight,
    required Color color,
  }) {
    final responsiveSize = context != null
        ? getResponsiveFontSize(context, fontSize: fontSize)
        : fontSize; // fallback بدون context

    return TextStyle(
      color: color,
      fontSize: responsiveSize,
      fontWeight: fontWeight,
    );
  }
}
