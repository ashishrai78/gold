import 'package:flutter/material.dart';

import '../../utils/constants/colors.dart';
import '../../utils/constants/sizes.dart';

class UTextFormField extends StatelessWidget {
  const UTextFormField({
    super.key,
    this.prefixIcon,
    required this.labelText,
    this.validator,
    this.controller,
    this.suffixIcon,
    this.obscureText = false,
    this.keyboardType,
    this.textInputAction,
    this.autofillHints,
    this.textCapitalization = TextCapitalization.none,
    this.focusNode,
    this.onFieldSubmitted,
    this.onChanged,
    this.enabled = true,
    this.maxLines = 1,
    this.minLength,
  });

  // --------------------------------------------------------------------------
  // Required
  // --------------------------------------------------------------------------
  final String labelText;
  final IconData? prefixIcon;

  // --------------------------------------------------------------------------
  // Optional
  // --------------------------------------------------------------------------
  final Widget? suffixIcon;
  final bool obscureText;
  final FormFieldValidator<String>? validator;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final Iterable<String>? autofillHints;
  final TextCapitalization textCapitalization;
  final FocusNode? focusNode;
  final ValueChanged<String>? onFieldSubmitted;
  final ValueChanged<String>? onChanged;
  final bool enabled;
  final int? maxLines;
  final int? minLength;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      obscureText: obscureText,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      autofillHints: autofillHints,
      textCapitalization: textCapitalization,
      focusNode: focusNode,
      onFieldSubmitted: onFieldSubmitted,
      onChanged: onChanged,
      enabled: enabled,
      maxLines: obscureText ? 1 : maxLines,
      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: enabled
                ? Theme.of(context).textTheme.bodyMedium?.color
                : UColors.textMuted,
          ),
      decoration: InputDecoration(
        prefixIcon: Icon(prefixIcon),
        suffixIcon: suffixIcon,
        labelText: labelText,
        contentPadding: const EdgeInsets.symmetric(
          vertical: USizes.md,
          horizontal: USizes.md,
        ),
      ),
    );
  }
}
