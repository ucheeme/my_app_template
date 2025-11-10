import 'package:flutter/material.dart';
import 'package:my_template/src/core/extentions/number_extension.dart';
import 'package:my_template/src/core/theme/app_colors.dart';
import 'package:my_template/src/core/util/constants.dart';

final ThemeData darkTheme = ThemeData(
  useMaterial3: true,

  // Set the default font family
  // fontFamily: 'Inter',

  dividerColor: AppColors.surfaceDark.textIconHighInvert,

  colorScheme: ColorScheme.dark(
    onSurfaceVariant:
        AppColors.surfaceDark.textIconHigh, // text, icons, inactive tab icons

    surfaceContainerLowest:
        AppColors.surfaceDark.surfaceForeground, // tabs, app bar
    surfaceContainerLow: AppColors.surfaceDark.surfacePrimary,
    surfaceContainer: AppColors.surfaceDark.surfacePrimary,
    // surfaceContainerHigh: DefaultPalette.mediumGray,
    // surfaceContainerHighest: DefaultPalette.darkGray,

    /* Inverse roles are applied selectively to components to achieve colors
     that are the
    reverse of those in the surrounding UI, creating a contrasting effect. */

    /* Use primary roles for the most prominent components across the UI, such
     as the
    FAB, high-emphasis buttons, and active states. */

    primary: AppColors.surfaceDark.textIconHigh, // primary text color
    // primaryContainer: DefaultPalette.green,
    // onPrimaryContainer: DefaultPalette.white,
    // onPrimaryContainer: DefaultPalette.black,

    // inversePrimary: DefaultPalette.white,

    /* Use secondary roles for less prominent components in the UI such as
     filter chips. */
    // onSecondaryContainer: DefaultPalette.lightGray,
    // inverseSurface: DefaultPalette.white,
    // onInverseSurface: DefaultPalette.black,

    /* Use tertiary roles for contrasting accents that balance primary and
     secondary colors or bring heightened attention to an element such as an
     input field. */
  ),

  // filledButtonTheme: const FilledButtonThemeData(
  //   style: ButtonStyle(
  //     backgroundColor: WidgetStatePropertyAll(DefaultPalette.white),
  //     foregroundColor: WidgetStatePropertyAll(DefaultPalette.green),
  //   )
  // ),

  splashFactory: NoSplash.splashFactory,
  fontFamily: fontName,
  scaffoldBackgroundColor: AppColors.surfaceDark.surfacePrimary,
  appBarTheme: AppBarTheme(
    backgroundColor: AppColors.surfaceDark.surfacePrimary,
    centerTitle: true,
    toolbarHeight: 50,
    scrolledUnderElevation: 0,
  ),

  dividerTheme: DividerThemeData(
    color: AppColors.surfaceDark.borderBorder,
    space: 0,
  ),

  listTileTheme: ListTileThemeData(
    contentPadding: EdgeInsets.only(left: 16, right: 16),
    minVerticalPadding: 16,
  ),

  inputDecorationTheme: InputDecorationTheme(
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12.radius),
    ),
  ),

  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    elevation: 0,
    enableFeedback: false,
    showSelectedLabels: true,
    type: BottomNavigationBarType.fixed,
    selectedItemColor: AppColors.surfaceDark.textIconHigh,
    unselectedItemColor: AppColors.surfaceDark.textIconLow,
    backgroundColor: AppColors.surfaceDark.surfacePrimary,
  ),
  iconButtonTheme: IconButtonThemeData(
    style: IconButton.styleFrom(
      padding: EdgeInsets.all(10),
      fixedSize: Size.square(44),
      visualDensity: VisualDensity.compact,
    ),
  ),
  bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: AppColors.surfaceDark.surfacePrimary, elevation: 3),

  expansionTileTheme: ExpansionTileThemeData(
    tilePadding: EdgeInsets.zero,
    childrenPadding: EdgeInsets.zero,
    shape: Border(),
    collapsedShape: Border(),
  ),

  textSelectionTheme: TextSelectionThemeData(
    selectionColor: AppColors.surfaceDark.surfaceBrand50,
    selectionHandleColor: AppColors.surfaceDark.surfaceBrand,
    cursorColor: AppColors.surfaceDark.surfaceForeground,
  ),

  checkboxTheme: CheckboxThemeData(
    side: BorderSide(color: AppColors.surfaceDark.borderBorder),
  ),

  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: AppColors.surfaceDark.surfaceBrand,
      backgroundColor: AppColors.surfaceDark.surfaceBrand,
      side: BorderSide(
        width: 0.5,
        color: AppColors.surfaceDark.surfaceBrand,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(5),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 2),
      textStyle: TextStyle(
          fontFamily: fontName,
          fontWeight: FontWeight.w500,
          fontSize: 16,
          color: AppColors.surfaceDark.textIconHighInvert),
    ),
  ),

  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(
      backgroundColor: Colors.transparent,
      foregroundColor: AppColors.surfaceDark.surfaceBrand,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      textStyle: const TextStyle(
        fontFamily: fontName,
        fontWeight: FontWeight.w400,
        fontSize: 13,
        decoration: TextDecoration.underline,
      ),
    ),
  ),

  textTheme: TextTheme(
    // display
    // displayLarge: TextStyle(
    //   fontSize: 72,
    //   fontWeight: FontWeight.bold,
    //   color: DefaultPalette.black,
    // ),
    // displayMedium: TextStyle(
    //   fontSize: 60,
    //   fontWeight: FontWeight.bold,
    //   color: DefaultPalette.black,
    // ),
    // displaySmall: TextStyle(
    //   fontSize: 48,
    //   fontWeight: FontWeight.bold,
    //   color: DefaultPalette.black,
    // ),

    // headlines
    headlineLarge: TextStyle(
      fontFamily: fontName,
      fontSize: 26,
      fontWeight: FontWeight.bold,
      color: AppColors.surfaceDark.textIconHigh,
    ),
    // headlineMedium: const TextStyle(
    //   fontSize: 28,
    //   fontWeight: FontWeight.bold,
    //   color: DefaultPalette.black,
    // ),
    // headlineSmall: const TextStyle(
    //   fontSize: 24,
    //   fontWeight: FontWeight.bold,
    //   color: DefaultPalette.black,
    // ),

    // title

    // welcome title
    titleLarge: const TextStyle(
      fontFamily: fontName,
      fontSize: 17,
      fontWeight: FontWeight.w300,
    ),

    // connect with loyalty
    titleMedium: const TextStyle(
      fontFamily: fontName,
      fontSize: 15,
      fontWeight: FontWeight.w500,
    ),

    // small green title in benefits overview
    titleSmall: const TextStyle(
      fontFamily: fontName,
      fontSize: 11,
      fontWeight: FontWeight.w500,
      letterSpacing: 0.5,
    ),

    // // body
    // bodyLarge: TextStyle(
    //   fontSize: 16,
    //   color: DefaultPalette.black,
    // ),

    // account list
    bodyMedium: const TextStyle(
      fontFamily: fontName,
      fontSize: 16,
      fontWeight: FontWeight.w400,
    ),

    bodySmall: TextStyle(
      fontFamily: fontName,
      fontSize: 12,
      fontWeight: FontWeight.w400,
    ),

    // labels

    // connect with loyalty
    labelLarge: const TextStyle(
      fontFamily: fontName,
      fontSize: 13,
      fontWeight: FontWeight.w400,
    ),

    // slightly more prevalent labels
    labelMedium: const TextStyle(
      fontFamily: fontName,
      fontSize: 13,
      fontWeight: FontWeight.w400,
    ),

    // subdued gray labels
    labelSmall: const TextStyle(
      fontFamily: fontName,
      fontSize: 13,
      fontWeight: FontWeight.w400,
    ),
  ),
);
