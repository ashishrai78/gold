import 'package:flutter/material.dart';

import '../../../utils/constants/colors.dart';

/// ============================================================================
/// UCircularContainer — Circular container with optional gold border.
/// ----------------------------------------------------------------------------
/// Used for the splash-screen logo ring and any other circular brand accent.
/// The gold border matches the Figma splash design (thin gold ring around
/// the brand mark).
/// ============================================================================
class UCircularContainer extends StatelessWidget {
  const UCircularContainer({
    super.key,
    required this.height,
    required this.width,
    this.color,
    this.child,
    this.borderColor,
    this.borderWidth = 5.0,
    this.showBorder = true,
  });

  final double height, width;
  final Color? color;
  final Color? borderColor;
  final double borderWidth;
  final bool showBorder;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.zero,
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: color ?? UColors.dark,
        shape: BoxShape.circle,
        border: showBorder
            ? Border.all(
                color: borderColor ?? UColors.primary,
                width: borderWidth,
              )
            : null,
      ),
      child: child,
    );
  }
}
