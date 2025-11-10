import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_template/src/core/theme/app_theme.dart';

extension ThemeExtension on BuildContext {
  ThemeData get theme => AppTheme().defaultAppTheme;

  TextTheme get textTheme => theme.textTheme;
}

extension NumberExtension on num {
  double get fontSize => (this).sp;

  double get height => (this).h;

  double get width => (this).w;

  double get radius => (this).r;
}
