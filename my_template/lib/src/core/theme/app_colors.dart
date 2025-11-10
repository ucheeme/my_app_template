import 'dart:ui';

class AppColors {
  AppColors._();

  static final surfaceDark = _SurfaceDark();
  static final surfaceLight = _SurfaceLight();
}

class _SurfaceDark {
  // Constant
  final textIconHigh = Color(0xffFFFFFF);
  final textIconMid = Color(0xff666666);
  final textIconHighInvert = Color(0xff0D0D0D);
  final textIconLower = Color(0xff333333);
  final textIconLow = Color(0xff4D4D4D);

  final active = Color(0xff027A48);
  final success = Color(0xffECFDF3);

  //Error
  final surfaceError = Color(0xffE94A3F);

  // Foreground
  final surfaceForeground = Color(0xff1A1A1A);

  // Background
  final surfacePrimary = Color(0xff0D0D0D);
  final surfaceBrand = Color(0xff0F8ECD);
  final surfaceBrand50 = Color(0xffFFFFFF).withValues(alpha: 0.5);

  final surfaceBrandTrans = Color(0xff111718);

  // Border
  final borderBorder = Color(0xff1A1A1A);
}

class _SurfaceLight {
  // Constant
  final textIconHigh = Color(0xff0D0D0D);
  final textIconMid = Color(0xff666666);
  final textIconHighInvert = Color(0xffFFFFFF);
  final textIconLower = Color(0xffCCCCCC);
  final textIconLow = Color(0xffB2B2B2);
  final textIconGold = Color(0xffBF7D53);

  final active = Color(0xff027A48);
  final success = Color(0xffECFDF3);

  //Error
  final surfaceError = Color(0xffE94A3F);

  // Foreground
  final surfaceForeground = Color(0xffF2F2F2);

  // Background
  final surfacePrimary = Color(0xffFFFFFF);
  final surfaceBrand = Color(0xff0F8ECD);
  final surfaceBrand50 = Color(0xff0F8ECD).withValues(alpha: 0.5);
  // final surfaceBrandTrans = Color(0xffEBF1F2).withValues(alpha: 0.5);
  final surfaceBrandTrans = Color(0xffE2F4F7);


  // Border
  final borderBorder = Color(0xffE5E5E5);
}
