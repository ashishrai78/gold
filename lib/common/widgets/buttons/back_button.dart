import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../utils/constants/colors.dart';

class UBackButton extends StatelessWidget {
  const UBackButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: Get.back,
        child: Container(
          height: 42,
          width: 42,
          decoration: BoxDecoration(
            color: UColors.surfaceDark,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: UColors.borderDark,
            ),
          ),
          child: const Icon(
            Icons.arrow_back_ios_new,
            size: 18,
            color: UColors.textWhite,
          ),
        ),
      ),
    );
  }
}
