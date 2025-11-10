import 'package:flutter/material.dart';
import 'package:my_template/src/core/extentions/number_extension.dart';
import 'package:my_template/src/core/theme/app_colors.dart';

class AppBorderRadiusStyles {
  AppBorderRadiusStyles._();

  static var border = _Border();
}

class _Border {
  _Border();

  Decoration appBorder(BuildContext context) {
    ThemeData theme = Theme.of(context);
    bool isDarkMode = theme.brightness == Brightness.dark;

    return BoxDecoration(
      borderRadius: BorderRadius.circular(10),
      border: Border.all(
        color: isDarkMode
            ? AppColors.surfaceDark.surfaceBrandTrans
            : AppColors.surfaceLight.borderBorder,
      ),
    );
  }

  Decoration topBorder(BuildContext context) {
    ThemeData theme = Theme.of(context);
    bool isDarkMode = theme.brightness == Brightness.dark;

    return BoxDecoration(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(16.radius),
        topRight: Radius.circular(16.radius),
      ),
      color: isDarkMode
          ? AppColors.surfaceDark.surfacePrimary
          : AppColors.surfaceLight.surfacePrimary,
    );
  }
}
