import 'package:flutter/material.dart';
import 'package:my_template/src/core/constants/app_spacings.dart';
import 'package:my_template/src/core/theme/app_colors.dart';
import 'package:my_template/src/core/util/app_text_style.dart';
import 'package:my_template/src/l10n/l10n.dart';

class Footer extends StatelessWidget {
  const Footer({super.key});
  @override
  Widget build(BuildContext context) {
    final localizations = context.l10n;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AppSpacing.setVerticalSpace(16),
            Text(
              localizations.byContinuingYouAgreeToOur,
              style: AppTextStyles.body.body1(context).copyWith(

                  fontSize: 14),
              textAlign: TextAlign.center,
            ),
            AppSpacing.horizontalSpaceTiny,
            GestureDetector(
              child: Text(
                localizations.terms,
                style: AppTextStyles.body.body1(context).copyWith(
                    color: AppColors.surfaceLight.surfaceBrand,
                    fontWeight: FontWeight.w500,
                    fontSize: 14),
                textAlign: TextAlign.center,
              ),
            ),
            AppSpacing.setHorizontalSpace(4),
            Text(
              localizations.and,
              style: AppTextStyles.body.body1(context).copyWith(fontSize: 14),
              textAlign: TextAlign.center,
            ),
            AppSpacing.setHorizontalSpace(4),
            GestureDetector(
              child: Text(
                localizations.privacyPolicy,
                style: AppTextStyles.body.body1(context).copyWith(
                    color: AppColors.surfaceLight.surfaceBrand,
                    fontWeight: FontWeight.w500,
                    fontSize: 14),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
