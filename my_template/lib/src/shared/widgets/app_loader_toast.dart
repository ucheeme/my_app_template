import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:my_template/src/core/theme/app_colors.dart';
import 'package:my_template/src/core/util/app_text_style.dart';

class ShowAppLoaderToast extends HookWidget {
  const ShowAppLoaderToast({
    super.key,
    required this.child,
    required this.isLoading,
    this.message,
  });

  final Widget child;
  final bool isLoading;
  final String? message;

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Stack(
      children: [
        child,
        if (isLoading)
          Positioned(
            bottom: 52,
            left: 20,
            right: 20,
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: isDarkMode ? AppColors.surfaceDark.surfaceForeground : AppColors.surfaceLight.surfaceForeground,
                  borderRadius: BorderRadius.circular(50),
                ),
                child:  Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      message ?? 'Uploading...',
                      style: AppTextStyles.button.button2(context).copyWith(
                        color: isDarkMode ? AppColors.surfaceDark.textIconMid : AppColors.surfaceLight.textIconMid,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}
