import 'package:flutter/material.dart';
import 'package:flutter_bounce/flutter_bounce.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:my_template/src/core/constants/app_spacings.dart';
import 'package:my_template/src/core/theme/app_colors.dart';
import 'package:my_template/src/core/util/app_text_style.dart';

enum ButtonType { primary, secondary }

class AppButton extends HookWidget {
  const AppButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.buttonType = ButtonType.primary,
    this.leadingIcon,
    this.trailingIcon,
    this.disable = false,
    this.spaceBetweenTrailingIcon,
    this.bg,
    this.textColor,
    this.textSize,
  });
  final VoidCallback onPressed;
  final String text;
  final ButtonType buttonType;
  final Widget? leadingIcon;
  final Widget? trailingIcon;
  final bool disable;
  final Color? bg;
  final Color? textColor;
  final double? textSize;
  final double? spaceBetweenTrailingIcon;
  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    bool isDarkMode = theme.brightness == Brightness.dark;

    if (!isDarkMode) {
      return Bounce(
        duration: Duration(milliseconds: 110),
        onPressed: () {
          if (!disable) {
            onPressed.call();
          }
        },
        child: Container(
          width: double.infinity,
          alignment: Alignment.center,
          padding: EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: bg ??
                (buttonType == ButtonType.primary
                    ? getColorLight(disable)
                    : AppColors.surfaceLight.surfaceForeground),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (leadingIcon != null) leadingIcon!,
              if (leadingIcon != null) AppSpacing.setHorizontalSpace(16),
              Text(
                text,
                style: AppTextStyles.button.button1(context).copyWith(
                    color: textColor ??
                        (buttonType == ButtonType.primary
                            ? AppColors.surfaceLight.textIconHighInvert
                            : AppColors.surfaceLight.textIconHigh),
                    fontSize: textSize),
              ),
              if (trailingIcon != null)
                AppSpacing.setHorizontalSpace(spaceBetweenTrailingIcon ?? 16),
              if (trailingIcon != null) trailingIcon!,
            ],
          ),
        ),
      );
    }
    return Bounce(
      duration: Duration(milliseconds: 110),
      onPressed: () {
        if (!disable) {
          onPressed.call();
        }
      },
      child: Container(
        width: double.infinity,
        alignment: Alignment.center,
        padding: EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: bg ??
              (buttonType == ButtonType.primary
                  ? getColor(disable)
                  : AppColors.surfaceDark.surfaceForeground),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (leadingIcon != null) leadingIcon!,
            if (leadingIcon != null) AppSpacing.setHorizontalSpace(16),
            Text(
              text,
              style: AppTextStyles.button.button1(context).copyWith(
                  color: textColor ??
                      (buttonType == ButtonType.primary
                          ? AppColors.surfaceDark.textIconHighInvert
                          : AppColors.surfaceDark.textIconHigh),
                  fontSize: textSize),
            ),
            if (trailingIcon != null) AppSpacing.setHorizontalSpace(16),
            if (trailingIcon != null) trailingIcon!,
          ],
        ),
      ),
    );
  }

  Color getColor(bool disable) {
    return disable
        ? AppColors.surfaceDark.surfaceBrand.withAlpha(50)
        : AppColors.surfaceDark.surfaceBrand;
  }

  Color getColorLight(bool disable) {
    return disable
        ? AppColors.surfaceLight.surfaceBrand.withAlpha(50)
        : AppColors.surfaceLight.surfaceBrand;
  }
}
