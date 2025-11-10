import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:my_template/src/core/constants/app_spacings.dart';
import 'package:my_template/src/core/util/app_text_style.dart';
import 'package:my_template/src/features/auth/presentation/widget/footer.dart';

class SignUpWrapper extends HookWidget {
  const SignUpWrapper({
    required this.step,
    required this.title,
    required this.subTitle,
    required this.body,
    this.showTerms = false,
    this.hideStep = false,
    this.stepWidget = const SizedBox(),
    super.key,
  });
  final String step;
  final Widget? stepWidget;
  final String title;
  final String subTitle;
  final Widget body;
  final bool showTerms;
  final bool hideStep;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppSpacing.setVerticalSpace(74),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                BackButton(),
                if (!hideStep)
                  stepWidget!

              ],
            ),

            AppSpacing.setVerticalSpace(16),
            Text(
              title,
              style: AppTextStyles.heading.heading1(context),
            ),
            // AppSpacing.setVerticalSpace(8),
            Text(
              subTitle,
              style: AppTextStyles.body.body1(context).copyWith(
                fontSize: 14
              ),
            ),
            AppSpacing.setVerticalSpace(24),
            Expanded(child: body),
            if (showTerms) AppSpacing.setVerticalSpace(15),
            if (showTerms) Footer(),
            if (showTerms) AppSpacing.setVerticalSpace(12)
          ],
        ),
      ),
    );
  }
}
