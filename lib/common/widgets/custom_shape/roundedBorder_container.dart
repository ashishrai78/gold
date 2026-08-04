import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../utils/constants/colors.dart';

/// ============================================================================
/// URoundedContainer — Generic rounded-rectangle container.
/// ----------------------------------------------------------------------------
/// Defaults updated for the new dark + gold theme:
///   - Default border color uses `UColors.borderDark` (subtle dark border)
///     so cards sit naturally on the dark scaffold.
///   - Border is opt-in via `border: true` (unchanged behaviour).
///   - Added optional `borderColor` and `borderWidth` overrides for cases
///     where a gold accent border is needed (e.g. OTP digit boxes).
/// ============================================================================
class URoundedContainer extends StatelessWidget {
  const URoundedContainer({
    super.key,
    this.height,
    this.width,
    this.color,
    this.margin,
    this.borderRadius,
    this.child,
    this.border = false,
    this.borderColor,
    this.borderWidth = 2,
    this.onTap,
    this.padding,
    this.boxShadow = false,
  });

  final double? height, width;
  final Color? color;
  final BorderRadius? borderRadius;
  final bool border;
  final Color? borderColor;
  final double borderWidth;
  final EdgeInsets? margin;
  final EdgeInsets? padding;
  final bool? boxShadow;
  final Widget? child;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: height,
        width: width,
        margin: margin,
        padding: padding,
        decoration: BoxDecoration(
          color: color,
          borderRadius: borderRadius,
          boxShadow: boxShadow == true
          ? [
          BoxShadow(
            color: UColors.primary.withOpacity(.18),
            blurRadius: 25,
            spreadRadius: 2,
          ),
          ]: null,
          border: border
              ? Border.all(
                  color: borderColor ?? UColors.borderDark,
                  width: borderWidth,
                )
              : null,
        ),
        child: child,
      ),
    );
  }
}
