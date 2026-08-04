import 'package:flutter/material.dart';

import '../../utils/constants/colors.dart';
import '../../utils/constants/sizes.dart';

/// ============================================================================
/// UTextFormFieldTheme — InputDecoration tokens for ORAM.
/// ----------------------------------------------------------------------------
/// Dark theme (primary):
///   - Filled inputs with surface color (#1E1E1E) — visually distinct from
///     the scaffold background (#121212) without needing a harsh border.
///   - Inactive border: subtle dark (#333333).
///   - Focused border: brand gold (#FFD700), 1.5px.
///   - Error border: warning orange (#FF5722).
///   - Labels & hints: muted gray (#AAAAAA) for low-emphasis placeholder
///     text. Floating label brightens to white for legibility.
///
/// Light theme:
///   - Outlined style (no fill) — gold focus ring on white background.
///   - Inactive border: light grey (#D9D9D9).
/// ============================================================================
class UTextFormFieldTheme {
  UTextFormFieldTheme._();

  // --------------------------------------------------------------------------
  // LIGHT THEME
  // --------------------------------------------------------------------------
  static InputDecorationTheme lightInputDecorationTheme = InputDecorationTheme(
    errorMaxLines: 3,
    filled: false,
    prefixIconColor: UColors.darkGrey,
    suffixIconColor: UColors.darkGrey,
    labelStyle: const TextStyle().copyWith(
      fontSize: USizes.fontSizeMd,
      color: UColors.textPrimary,
    ),
    hintStyle: const TextStyle().copyWith(
      fontSize: USizes.fontSizeSm,
      color: UColors.textSecondary,
    ),
    errorStyle: const TextStyle().copyWith(
      fontStyle: FontStyle.normal,
      color: UColors.error,
    ),
    floatingLabelStyle: const TextStyle().copyWith(
      color: UColors.primary,
      fontWeight: FontWeight.w600,
    ),
    border: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(USizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1, color: UColors.borderPrimary),
    ),
    enabledBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(USizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1, color: UColors.borderPrimary),
    ),
    focusedBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(USizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1.5, color: UColors.primary),
    ),
    errorBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(USizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1, color: UColors.error),
    ),
    focusedErrorBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(USizes.inputFieldRadius),
      borderSide: const BorderSide(width: 2, color: UColors.error),
    ),
  );

  // --------------------------------------------------------------------------
  // DARK THEME (primary)
  // --------------------------------------------------------------------------
  static InputDecorationTheme darkInputDecorationTheme = InputDecorationTheme(
    errorMaxLines: 2,
    filled: true,
    fillColor: UColors.inputFillDark,
    prefixIconColor: UColors.textMuted,
    suffixIconColor: UColors.textMuted,
    labelStyle: const TextStyle().copyWith(
      fontSize: USizes.fontSizeMd,
      color: UColors.textMuted,
    ),
    hintStyle: const TextStyle().copyWith(
      fontSize: USizes.fontSizeSm,
      color: UColors.textMuted,
    ),
    errorStyle: const TextStyle().copyWith(
      fontStyle: FontStyle.normal,
      color: UColors.error,
    ),
    floatingLabelStyle: const TextStyle().copyWith(
      color: UColors.primary,
      fontWeight: FontWeight.w600,
    ),
    border: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(USizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1, color: UColors.borderDark),
    ),
    enabledBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(USizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1, color: UColors.borderDark),
    ),
    focusedBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(USizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1.5, color: UColors.primary),
    ),
    errorBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(USizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1, color: UColors.error),
    ),
    focusedErrorBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(USizes.inputFieldRadius),
      borderSide: const BorderSide(width: 2, color: UColors.error),
    ),
  );
}
