import 'package:flutter/material.dart';

import 'package:gold/theme/widgets_theme/checkbox_theme.dart';
import 'package:gold/theme/widgets_theme/chip_theme.dart';
import 'package:gold/theme/widgets_theme/elevated_button.dart';
import 'package:gold/theme/widgets_theme/outlined_button.dart';
import 'package:gold/theme/widgets_theme/text_theme%20(1).dart';
import 'package:gold/theme/widgets_theme/textfield_theme.dart';

import '../utils/constants/colors.dart';

class UAppTheme {
  UAppTheme._();
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Inter',
    brightness: Brightness.light,
    primaryColor: UColors.primary,
    disabledColor: UColors.buttonDisabled,
    scaffoldBackgroundColor: UColors.white,
    splashColor: UColors.primary.withValues(alpha: 0.08),
    highlightColor: UColors.primary.withValues(alpha: 0.05),
    colorScheme: ColorScheme.fromSeed(
      seedColor: UColors.primary,
      brightness: Brightness.light,
      primary: UColors.primary,
      secondary: UColors.primaryLight,
      error: UColors.error,
      surface: UColors.surfaceLight,
    ),
    textTheme: UTextTheme.lightTextTheme,
    chipTheme: UChipTheme.lightChipTheme,
    checkboxTheme: UCheckboxTheme.lightCheckboxTheme,
    elevatedButtonTheme: UElevatedButtonTheme.lightElevatedButtonTheme,
    outlinedButtonTheme: UOutlinedButtonTheme.lightOutlinedButtonTheme,
    inputDecorationTheme: UTextFormFieldTheme.lightInputDecorationTheme,
    appBarTheme: AppBarTheme(
      backgroundColor: UColors.white,
      //foregroundColor: UColors.textPrimary,
      elevation: 0,
      centerTitle: true,
      iconTheme: IconThemeData(color: UColors.textPrimary),
    ),
    cardTheme: CardThemeData(
      color: UColors.surfaceLight,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: UColors.borderPrimary, width: 1),
      ),
    ),
    iconTheme: IconThemeData(color: UColors.primary, size: 24),
    dividerTheme: DividerThemeData(
      color: UColors.borderSecondary,
      thickness: 1,
      space: 1,
    ),
  );

  // --------------------------------------------------------------------------
  // DARK THEME (primary — used by default in production)
  // --------------------------------------------------------------------------
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Inter',
    brightness: Brightness.dark,
    primaryColor: UColors.primary,
    disabledColor: UColors.buttonDisabled,
    scaffoldBackgroundColor: UColors.dark,
    splashColor: UColors.primary.withValues(alpha: 0.12),
    highlightColor: UColors.primary.withValues(alpha: 0.08),
    colorScheme: ColorScheme.fromSeed(
      seedColor: UColors.primary,
      brightness: Brightness.dark,
      primary: UColors.primary,
      secondary: UColors.primaryLight,
      error: UColors.error,
      surface: UColors.surfaceDark,
      onSurface: UColors.textOnDark,
    ),
    textTheme: UTextTheme.darkTextTheme,
    chipTheme: UChipTheme.darkChipTheme,
    checkboxTheme: UCheckboxTheme.darkCheckboxTheme,
    elevatedButtonTheme: UElevatedButtonTheme.darkElevatedButtonTheme,
    outlinedButtonTheme: UOutlinedButtonTheme.darkOutlinedButtonTheme,
    inputDecorationTheme: UTextFormFieldTheme.darkInputDecorationTheme,
    appBarTheme: AppBarTheme(
      backgroundColor: UColors.dark,
      foregroundColor: UColors.textWhite,
      elevation: 0,
      centerTitle: true,
      iconTheme: IconThemeData(color: UColors.textWhite),
    ),
    cardTheme: CardThemeData(
      color: UColors.surfaceDark,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    ),
    iconTheme: IconThemeData(color: UColors.primary, size: 24),
    dividerTheme: DividerThemeData(
      color: UColors.borderDark,
      thickness: 1,
      space: 1,
    ),
  );
}
