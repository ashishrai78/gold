import 'package:flutter/material.dart';
import '../../utils/constants/colors.dart';

/// ============================================================================
/// UChipTheme — Chip / ChoiceChip tokens for ORAM.
/// ----------------------------------------------------------------------------
/// Design (from Figma):
///   - Role tabs in the login screen ("User", "Admin / Super Admin",
///     "Entry Operator", "Customer Support") are dark-surface chips with
///     white text. The selected chip can swap to gold fill + dark text for
///     strong visual feedback.
///   - Selected color: brand gold.
///   - Checkmark: dark (sits on gold).
/// ============================================================================
class UChipTheme {
  // private constructor
  UChipTheme._();

  // --------------------------------------------------------------------------
  // LIGHT THEME
  // --------------------------------------------------------------------------
  static ChipThemeData lightChipTheme = ChipThemeData(
    disabledColor: UColors.grey.withValues(alpha: 0.4),
    backgroundColor: UColors.lightGrey,
    labelStyle: const TextStyle(
      color: UColors.textPrimary,
      fontWeight: FontWeight.w500,
    ),
    secondaryLabelStyle: const TextStyle(color: UColors.onPrimary),
    selectedColor: UColors.primary,
    padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 12),
    checkmarkColor: UColors.onPrimary,
    side: const BorderSide(color: UColors.borderPrimary, width: 1),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
    ),
  );

  // --------------------------------------------------------------------------
  // DARK THEME (primary)
  // --------------------------------------------------------------------------
  static ChipThemeData darkChipTheme = ChipThemeData(
    disabledColor: UColors.buttonDisabled,
    backgroundColor: UColors.surfaceDark,
    labelStyle: const TextStyle(
      color: UColors.textWhite,
      fontWeight: FontWeight.w500,
    ),
    secondaryLabelStyle: const TextStyle(color: UColors.onPrimary),
    selectedColor: UColors.primary,
    padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 12),
    checkmarkColor: UColors.onPrimary,
    side: const BorderSide(color: UColors.borderDark, width: 1),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
    ),
  );
}
