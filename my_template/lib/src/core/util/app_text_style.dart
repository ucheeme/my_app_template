import 'package:flutter/material.dart';
import 'package:my_template/src/core/extentions/number_extension.dart';
import 'package:my_template/src/core/theme/app_colors.dart';
import 'package:my_template/src/core/util/constants.dart';

class AppTextStyles {
  AppTextStyles._();

  static var display = _Button();
  static var heading = _Heading();
  static var body = _Body();
  static var button = _Button();
}

class _Heading {
  _Heading();

  static final _primary = TextStyle(
    fontFamily: fontName,
  );

  TextStyle heading1(BuildContext context) {
    ThemeData theme = Theme.of(context);
    bool isDarkMode = theme.brightness == Brightness.dark;

    final textColor = !isDarkMode
        ? AppColors.surfaceLight.textIconHigh
        : AppColors.surfaceDark.textIconHigh; // Use your light theme colors

    return _primary.copyWith(
      fontSize: 26.fontSize,
      fontWeight: FontWeight.w600,
      fontFamily: fontName2,
      color: textColor,
    );
  }

  TextStyle heading2(BuildContext context) {
    ThemeData theme = Theme.of(context);
    bool isDarkMode = theme.brightness == Brightness.dark;

    final textColor = isDarkMode
        ? AppColors.surfaceDark.textIconMid
        : AppColors.surfaceLight.textIconMid; // Use your light theme colors

    return _primary.copyWith(
      fontSize: 20.fontSize,
      fontWeight: FontWeight.w600,
      fontFamily: fontName2,
      color: textColor,
    );
  }

  TextStyle heading3(BuildContext context) {
    ThemeData theme = Theme.of(context);
    bool isDarkMode = theme.brightness == Brightness.dark;

    final textColor = isDarkMode
        ? AppColors.surfaceDark.textIconHigh
        : AppColors.surfaceLight.textIconHigh; // Use your light theme colors

    return _primary.copyWith(
      fontSize: 20.fontSize,
      fontWeight: FontWeight.w600,
      fontFamily: fontName2,
      color: textColor,
    );
  }
}

class _Body {
  static final _primary = TextStyle(
    fontFamily: fontName,
  );

  TextStyle body1(BuildContext context) {
    ThemeData theme = Theme.of(context);
    bool isDarkMode = theme.brightness == Brightness.dark;

    final textColor = isDarkMode
        ? AppColors.surfaceDark.textIconMid
        : AppColors.surfaceLight.textIconMid; // Use your light theme colors

    return _primary.copyWith(
      fontSize: 16.fontSize,
      fontWeight: FontWeight.w400,
      color: textColor,
    );
  }

  TextStyle body2(BuildContext context) {
    ThemeData theme = Theme.of(context);
    bool isDarkMode = theme.brightness == Brightness.dark;

    final textColor = isDarkMode
        ? AppColors.surfaceDark.textIconHigh // Use your dark theme colors
        : AppColors.surfaceLight.textIconHigh; // Use your light theme colors

    return _primary.copyWith(
      fontSize: 14.fontSize,
      fontWeight: FontWeight.w400,
      color: textColor,
    );
  }

  TextStyle body3(BuildContext context) {
    ThemeData theme = Theme.of(context);
    bool isDarkMode = theme.brightness == Brightness.dark;

    final textColor = !isDarkMode
        ? AppColors.surfaceLight.textIconMid
        : AppColors.surfaceDark.textIconMid; // Use your light theme colors

    return _primary.copyWith(
      fontSize: 12.fontSize,
      fontWeight: FontWeight.w400,
      color: textColor,
    );
  }

  TextStyle body4(BuildContext context) {
    ThemeData theme = Theme.of(context);
    bool isDarkMode = theme.brightness == Brightness.dark;

    final textColor = !isDarkMode
        ? AppColors.surfaceLight.textIconMid
        : AppColors.surfaceDark.textIconMid; // Use your light theme colors

    return _primary.copyWith(
      fontSize: 10.fontSize,
      fontWeight: FontWeight.w400,
      color: textColor,
    );
  }

  TextStyle span(BuildContext context) {
    ThemeData theme = Theme.of(context);
    bool isDarkMode = theme.brightness == Brightness.dark;

    final textColor = isDarkMode
        ? AppColors.surfaceDark.textIconHigh // Use your dark theme colors
        : AppColors.surfaceLight.textIconHigh; // Use your light theme colors

    return _primary.copyWith(
      fontWeight: FontWeight.w700,
      fontSize: 14.fontSize,
      decoration: TextDecoration.underline,
      color: textColor,
    );
  }
}

class _Button {
  static final _primary = TextStyle(
    fontFamily: fontName,
  );
  TextStyle button1(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    final textColor = isDarkMode
        ? AppColors.surfaceDark.surfaceBrand // Use your dark theme colors
        : AppColors.surfaceLight.surfaceBrand; // Use your light theme colors

    return _primary.copyWith(
      fontWeight: FontWeight.w500,
      fontSize: 16.fontSize,
      color: textColor,
    );
  }

  TextStyle button2(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    final textColor = isDarkMode
        ? AppColors.surfaceDark.textIconHighInvert // Use your dark theme colors
        : AppColors
            .surfaceLight.textIconHighInvert; // Use your light theme colors

    return _primary.copyWith(
      fontWeight: FontWeight.w500,
      fontSize: 14.fontSize,
      color: textColor,
    );
  }

  TextStyle button3(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    final textColor = isDarkMode
        ? AppColors.surfaceDark.surfaceBrand // Use your dark theme colors
        : AppColors.surfaceLight.surfaceBrand; // Use your light theme colors

    return _primary.copyWith(
      fontWeight: FontWeight.w500,
      fontSize: 12.fontSize,
      color: textColor,
    );
  }
}
