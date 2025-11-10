import 'package:flutter/material.dart';
import 'package:my_template/src/core/extentions/number_extension.dart';
import 'package:my_template/src/core/theme/app_colors.dart';
import 'package:my_template/src/core/theme/app_theme.dart';
import 'package:my_template/src/core/theme/light_theme.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class Dots extends StatelessWidget {
  const Dots({super.key, required this.controller});
  final PageController controller;
  @override
  Widget build(BuildContext context) {
    var data = AppTheme().defaultAppTheme == lightTheme;
    return SmoothPageIndicator(
      controller: controller, // PageController
      count: 3,
      effect: ExpandingDotsEffect(
        activeDotColor: AppColors.surfaceLight.surfaceBrand,
        dotColor:  Colors.grey,
        dotHeight: 8.height,
        dotWidth: 8.height,
      ), // your preferred effect
      onDotClicked: (index) {
        controller.animateToPage(index,
            duration: Duration(microseconds: 500), curve: Curves.easeIn);
      },
    );
  }
}
