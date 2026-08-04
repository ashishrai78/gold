import 'package:flutter/material.dart';

import '../../utils/constants/colors.dart';

/// ============================================================================
/// UTextTheme — Typography tokens for ORAM.
/// ----------------------------------------------------------------------------
/// Font family is set globally to `Inter` via `ThemeData.fontFamily` (was
/// `Nunito` previously). `Inter` matches the Figma spec more closely: tighter
/// numerals, more uniform stroke weight, and better readability on dark
/// backgrounds.
///
/// Hierarchy (mapped to Material 3 roles):
///   - headlineLarge  : Brand name on splash, big screen titles      (32px, w700)
///   - headlineMedium : Screen section titles ("Verify Your Number")  (24px, w700)
///   - headlineSmall  : Card titles, dialog titles                    (18px, w600)
///   - titleLarge     : Card headers, list-item primary               (16px, w600)
///   - titleMedium    : Sub-headers, prominent labels                 (16px, w500)
///   - titleSmall     : Inline labels                                 (16px, w400)
///   - bodyLarge      : Primary body text                            (14px, w500)
///   - bodyMedium     : Default body text                            (14px, w400)
///   - bodySmall      : Muted body text / hints                      (14px, w500, 50% alpha)
///   - labelLarge     : Button text, badges                          (12px, w400)
///   - labelMedium    : Captions, timestamps                          (12px, w400, 50% alpha)
/// ============================================================================
class UTextTheme {
  // private constructor
  UTextTheme._();

  // --------------------------------------------------------------------------
  // LIGHT THEME
  // --------------------------------------------------------------------------
  // Light theme uses dark text on light surfaces. The primary brand gold is
  // NOT used as a default text color here — gold is reserved for accents
  // (links, prices, highlighted numbers) to keep the light theme readable.
  // --------------------------------------------------------------------------
  static TextTheme lightTextTheme = TextTheme(
    headlineLarge: TextStyle().copyWith(
      fontSize: 32.0,
      fontWeight: FontWeight.w700,
      color: UColors.textPrimary,
      letterSpacing: -0.5,
    ),
    headlineMedium: const TextStyle().copyWith(
      fontSize: 24.0,
      fontWeight: FontWeight.w700,
      color: UColors.textPrimary,
    ),
    headlineSmall: const TextStyle().copyWith(
      fontSize: 18.0,
      fontWeight: FontWeight.w600,
      color: UColors.textPrimary,
    ),

    titleLarge: const TextStyle().copyWith(
      fontSize: 16.0,
      fontWeight: FontWeight.w600,
      color: UColors.textPrimary,
    ),
    titleMedium: const TextStyle().copyWith(
      fontSize: 16.0,
      fontWeight: FontWeight.w500,
      color: UColors.textPrimary,
    ),
    titleSmall: const TextStyle().copyWith(
      fontSize: 16.0,
      fontWeight: FontWeight.w400,
      color: UColors.textPrimary,
    ),

    bodyLarge: const TextStyle().copyWith(
      fontSize: 14.0,
      fontWeight: FontWeight.w500,
      color: UColors.textPrimary,
    ),
    bodyMedium: const TextStyle().copyWith(
      fontSize: 14.0,
      fontWeight: FontWeight.w400,
      color: UColors.textPrimary,
    ),
    bodySmall: const TextStyle().copyWith(
      fontSize: 14.0,
      fontWeight: FontWeight.w500,
      color: UColors.textSecondary,
    ),

    labelLarge: const TextStyle().copyWith(
      fontSize: 12.0,
      fontWeight: FontWeight.w500,
      color: UColors.textPrimary,
    ),
    labelMedium: const TextStyle().copyWith(
      fontSize: 12.0,
      fontWeight: FontWeight.w400,
      color: UColors.textSecondary,
    ),
    labelSmall: const TextStyle().copyWith(
      fontSize: 10.0,
      fontWeight: FontWeight.w400,
      color: UColors.textSecondary,
    ),
  );

  // --------------------------------------------------------------------------
  // DARK THEME (primary)
  // --------------------------------------------------------------------------
  // Dark theme uses white / light-gray text on dark surfaces. Gold is still
  // reserved for accents — for inline gold text, use:
  //   Text('...', style: Theme.of(context).textTheme.bodyLarge?.copyWith(
  //     color: UColors.primary,
  //   ))
  // --------------------------------------------------------------------------
  static TextTheme darkTextTheme = TextTheme(
    headlineLarge: TextStyle().copyWith(
      fontSize: 32.0,
      fontWeight: FontWeight.w700,
      color: UColors.textWhite,
      letterSpacing: -0.5,
    ),
    headlineMedium: const TextStyle().copyWith(
      fontSize: 24.0,
      fontWeight: FontWeight.w700,
      color: UColors.textWhite,
    ),
    headlineSmall: const TextStyle().copyWith(
      fontSize: 18.0,
      fontWeight: FontWeight.w600,
      color: UColors.textWhite,
    ),

    titleLarge: const TextStyle().copyWith(
      fontSize: 16.0,
      fontWeight: FontWeight.w600,
      color: UColors.textWhite,
    ),
    titleMedium: const TextStyle().copyWith(
      fontSize: 16.0,
      fontWeight: FontWeight.w500,
      color: UColors.textOnDark,
    ),
    titleSmall: const TextStyle().copyWith(
      fontSize: 16.0,
      fontWeight: FontWeight.w400,
      color: UColors.textOnDark,
    ),

    bodyLarge: const TextStyle().copyWith(
      fontSize: 14.0,
      fontWeight: FontWeight.w500,
      color: UColors.textWhite,
    ),
    bodyMedium: const TextStyle().copyWith(
      fontSize: 14.0,
      fontWeight: FontWeight.w400,
      color: UColors.textOnDark,
    ),
    bodySmall: const TextStyle().copyWith(
      fontSize: 14.0,
      fontWeight: FontWeight.w500,
      color: UColors.textMuted,
    ),

    labelLarge: const TextStyle().copyWith(
      fontSize: 12.0,
      fontWeight: FontWeight.w500,
      color: UColors.textOnDark,
    ),
    labelMedium: const TextStyle().copyWith(
      fontSize: 12.0,
      fontWeight: FontWeight.w400,
      color: UColors.textMuted,
    ),
    labelSmall: const TextStyle().copyWith(
      fontSize: 10.0,
      fontWeight: FontWeight.w400,
      color: UColors.textMuted,
    ),
  );
}
