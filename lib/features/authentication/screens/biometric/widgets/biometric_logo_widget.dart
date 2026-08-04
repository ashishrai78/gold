import 'package:flutter/material.dart';

import '../../../../../utils/constants/colors.dart';

class BiometricLogo extends StatelessWidget {
  const BiometricLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 170,
      height: 170,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: UColors.primary.withOpacity(.35),
            blurRadius: 60,
            spreadRadius: 15,
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [

          Container(
            width: 150,
            height: 150,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: UColors.primary.withOpacity(.15),
            ),
          ),

          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: UColors.primary.withOpacity(.25),
            ),
          ),

          Container(
            width: 90,
            height: 90,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: UColors.primary,
            ),
            child: const Icon(
              Icons.fingerprint,
              color: Colors.blue,
              size: 48,
            ),
          ),
        ],
      ),
    );
  }
}