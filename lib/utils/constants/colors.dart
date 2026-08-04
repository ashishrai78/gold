import 'package:flutter/material.dart';
class UColors {
  UColors._();


  /// Primary brand color — vibrant gold. Used for logo, primary buttons,
  /// focused input borders, OTP digits, selected chips/checkboxes, etc.
  static const Color primary = Color(0xFFFFD700);

  /// Lighter/softer gold variant for hover states, gradients, and accent text
  /// on dark surfaces where pure gold feels too strong.
  static const Color primaryLight = Color(0xFFFFC107);

  /// Deep gold for pressed / disabled interactive states.
  static const Color primaryDark = Color(0xFFD4A017);

  // --------------------------------------------------------------------------
  // Text colors
  // --------------------------------------------------------------------------
  /// High-contrast text on light surfaces (used in light theme).
  static const Color textPrimary = Color(0xFF232323);

  /// Secondary text — captions, subtitles, helper text on light surfaces.
  static const Color textSecondary = Color(0xFF6C757D);

  /// Muted text on dark surfaces — labels, hints, captions in dark theme.
  static const Color textMuted = Color(0xFFAAAAAA);

  /// Body text on dark surfaces — slightly softer than pure white to reduce
  /// eye strain in extended reading.
  static const Color textOnDark = Color(0xFFE0E0E0);

  /// Pure white text — used for headings and emphasis on dark surfaces.
  static const Color textWhite = Colors.white;

  // --------------------------------------------------------------------------
  // Background colors
  // --------------------------------------------------------------------------
  /// Light theme scaffold background (kept for light-theme support).
  static const Color light = Color(0xFFF6F6F6);

  /// Dark theme scaffold background — deep charcoal (slightly warm).
  static const Color dark = Color(0xFF121212);

  /// Darker shade used for headers / app bars when extra contrast is needed.
  static const Color darkerBg = Color(0xFF0A0A0A);

  // --------------------------------------------------------------------------
  // Surface colors (dark theme)
  // --------------------------------------------------------------------------
  /// Default card / container surface in dark theme.
  static const Color surfaceDark = Color(0xFF1E1E1E);

  /// Slightly elevated surface — used for pressed states, modals, dialogs.
  static const Color surfaceDarkVariant = Color(0xFF2A2A2A);

  /// Surface used for input field fills in dark theme (matches card surface
  /// to keep visual rhythm consistent).
  static const Color inputFillDark = Color(0xFF1E1E1E);

  /// Light theme card surface.
  static const Color surfaceLight = Color(0xFFFFFFFF);

  // --------------------------------------------------------------------------
  // Button colors
  // --------------------------------------------------------------------------
  /// Primary CTA button background (gold).
  static const Color buttonPrimary = Color(0xFFFFD700);

  /// Secondary button background (dark surface) — used for role tabs,
  /// "Cancel", outlined actions on dark screens.
  static const Color buttonSecondary = Color(0xFF1E1E1E);

  /// Disabled button background.
  static const Color buttonDisabled = Color(0xFF4A4A4A);

  /// Text/icon color on primary (gold) button — deep black for max contrast.
  static const Color onPrimary = Color(0xFF121212);

  // --------------------------------------------------------------------------
  // Border colors
  // --------------------------------------------------------------------------
  /// Primary border on light surfaces.
  static const Color borderPrimary = Color(0xFFD9D9D9);

  /// Secondary border on light surfaces (subtle dividers).
  static const Color borderSecondary = Color(0xFFE6E6E6);

  /// Subtle border on dark surfaces (inactive input fields, dividers).
  static const Color borderDark = Color(0xFF333333);

  /// BorderDarkVariant — slightly lighter for hovered / focused-non-primary.
  static const Color borderDarkVariant = Color(0xFF2A3142);

  // --------------------------------------------------------------------------
  // Error and validation colors
  // --------------------------------------------------------------------------
  /// Destructive actions and error states.
  static const Color error = Color(0xFFFF5722);

  /// Success / confirmed states (payments, completed appraisals).
  static const Color success = Color(0xFF4CAF50);

  /// Warning / pending states (pending appraisals, due interest).
  static const Color warning = Color(0xFFFFA726);

  /// Informational accents (gold rate updates, info toasts).
  static const Color info = Color(0xFF2196F3);

  /// Legacy yellow kept for backward compatibility (prefer `primary` now).
  static const Color yellow = Color(0xFFFFE24B);

  /// Link blue — "Contact Support", "Sign Up", "Forgot Password" links.
  static const Color link = Color(0xFF2196F3);

  // --------------------------------------------------------------------------
  // Neutral Shades
  // --------------------------------------------------------------------------
  static const Color black = Color(0xFF232323);
  static const Color darkerGrey = Color(0xFF4F4F4F);
  static const Color darkGrey = Color(0xFF939393);
  static const Color grey = Color(0xFFE0E0E0);
  static const Color lightGrey = Color(0xFFF9F9F9);
  static const Color white = Color(0xFFFFFFFF);

  // --------------------------------------------------------------------------
  // Gradient stops (for premium accents — splash button, hero cards)
  // --------------------------------------------------------------------------
  /// Gold gradient (top-left → bottom-right) for primary buttons / hero CTAs.
  static const List<Color> goldGradient = [
    Color(0xFFFFD700),
    Color(0xFFFFC107),
  ];

  /// Dark surface gradient (top → bottom) for elevated dark cards.
  static const List<Color> darkSurfaceGradient = [
    Color(0xFF2A2A2A),
    Color(0xFF1E1E1E),
  ];
}
