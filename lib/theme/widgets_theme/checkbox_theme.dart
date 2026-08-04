import 'package:flutter/material.dart';
import '../../utils/constants/colors.dart';
import '../../utils/constants/sizes.dart';

/// ============================================================================
/// UCheckboxTheme — Checkbox tokens for ORAM.
/// ----------------------------------------------------------------------------
/// Design (from Figma):
///   - Rounded square shape (radius USizes.xs = 4px).
///   - Selected: gold fill + dark checkmark.
///   - Unselected: transparent fill, subtle border.
///   - Both light and dark themes share identical selected styling so the
///     gold check is unmistakable on any background.
/// ============================================================================
class UCheckboxTheme {
  UCheckboxTheme._();

  // --------------------------------------------------------------------------
  // LIGHT THEME
  // --------------------------------------------------------------------------
  static CheckboxThemeData lightCheckboxTheme = CheckboxThemeData(
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(USizes.xs),
    ),
    checkColor: WidgetStateProperty.resolveWith<Color?>((states) {
      if (states.contains(WidgetState.selected)) {
        return UColors.onPrimary;
      }
      return UColors.textPrimary;
    }),
    fillColor: WidgetStateProperty.resolveWith<Color?>((states) {
      if (states.contains(WidgetState.disabled)) {
        return UColors.buttonDisabled;
      }
      if (states.contains(WidgetState.selected)) {
        return UColors.primary;
      }
      return Colors.transparent;
    }),
    side: WidgetStateBorderSide.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return const BorderSide(color: UColors.primary, width: 2);
      }
      return const BorderSide(color: UColors.borderPrimary, width: 1.5);
    }),
  );

  // --------------------------------------------------------------------------
  // DARK THEME (primary)
  // --------------------------------------------------------------------------
  static CheckboxThemeData darkCheckboxTheme = CheckboxThemeData(
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(USizes.xs),
    ),
    checkColor: WidgetStateProperty.resolveWith<Color?>((states) {
      if (states.contains(WidgetState.selected)) {
        return UColors.onPrimary;
      }
      return UColors.textWhite;
    }),
    fillColor: WidgetStateProperty.resolveWith<Color?>((states) {
      if (states.contains(WidgetState.disabled)) {
        return UColors.buttonDisabled;
      }
      if (states.contains(WidgetState.selected)) {
        return UColors.primary;
      }
      return Colors.transparent;
    }),
    side: WidgetStateBorderSide.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return const BorderSide(color: UColors.primary, width: 2);
      }
      return const BorderSide(color: UColors.borderDark, width: 1.5);
    }),
  );
}
