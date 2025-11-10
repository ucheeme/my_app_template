import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:my_template/src/core/util/app_text_style.dart';
import 'package:top_snackbar_flutter/custom_snack_bar.dart';
import 'package:top_snackbar_flutter/top_snack_bar.dart';

class AppToast {
  static success(BuildContext context, String message) => showTopSnackBar(
        Overlay.of(context),
        CustomSnackBar.success(
          message: message,
        ),
      );

  static error(BuildContext context, String message) =>
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.transparent,
          elevation: 0,
          content: Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: Colors.red.shade200
            ),
            child:  Row(
              spacing: 16,
              children: [
                // AppAssets.image.png.scPrimaryLogoMain.image(height: 25),
                Expanded(
                    child: Text(
                      message,
                      style: AppTextStyles.body.body1(context),
                    ))
              ],
            ),
          ),
        ),
      );

  static info(BuildContext context, String message) => showTopSnackBar(
        Overlay.of(context),
        CustomSnackBar.info(
          message: message,
        ),
      );
}
