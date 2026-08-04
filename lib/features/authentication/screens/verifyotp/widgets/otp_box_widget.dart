import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:gold/features/authentication/controllers/verifyemail/otp_controller.dart';

import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/sizes.dart';

class OtpBox extends StatelessWidget {
  const OtpBox({
    super.key,
    required this.index,
  });

  final int index;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OtpController());

    return SizedBox(
      width: 45,
      height: 70,
      child: KeyboardListener(
        focusNode: FocusNode(),
        onKeyEvent: (event) {
          if (event is KeyDownEvent &&
              event.logicalKey == LogicalKeyboardKey.backspace &&
              controller.otpControllers[index].text.isEmpty) {
            controller.previousField(index);
          }
        },
        child: TextFormField(
          controller: controller.otpControllers[index],
          focusNode: controller.focusNodes[index],
          keyboardType: TextInputType.number,
          textAlign: TextAlign.center,
          maxLength: 1,
          cursorColor: UColors.primary,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            color: UColors.primary,
            fontWeight: FontWeight.bold,
          ),
          inputFormatters: [FilteringTextInputFormatter.digitsOnly,],
          autofillHints: const [AutofillHints.oneTimeCode,],
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.transparent,
            contentPadding: EdgeInsets.zero,
            enabledBorder: OutlineInputBorder(
              borderRadius:
              BorderRadius.circular(USizes.borderRadiusMd),
              borderSide: const BorderSide(
                color: UColors.primary,
                width: 1.2,
              ),
            ),

            focusedBorder: OutlineInputBorder(
              borderRadius:
              BorderRadius.circular(USizes.borderRadiusMd),
              borderSide: const BorderSide(
                color: UColors.primary,
                width: 1.8,
              ),
            ),

            border: OutlineInputBorder(
              borderRadius:
              BorderRadius.circular(USizes.borderRadiusMd),
            ),
          ),

          onChanged: (value) {
            controller.onOtpChanged(value, index);
          },
        ),
      ),
    );
  }
}