import 'package:flutter/material.dart';

import '../../../../../common/widgets/custom_shape/circular_container.dart';
import '../../../../../common/widgets/custom_shape/roundedBorder_container.dart';
import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/sizes.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        URoundedContainer(
          width: 55,
          height: 55,
          color: UColors.primary,
          boxShadow: true,
          borderRadius: BorderRadius.circular(12),
          child: Icon(Icons.circle_outlined, size: 25, fontWeight: FontWeight.bold, color: UColors.black,),
        ),
        Text('ORAM', style: TextStyle(fontSize: 25, fontWeight: .bold, letterSpacing: 6, color: UColors.primary),),
        SizedBox(height: USizes.spaceBtwInputFields/2,),
        Text('SMART GOLD APPRAISAL SYSTEM', style: Theme.of(context).textTheme.labelMedium!.copyWith(color: UColors.textSecondary, letterSpacing: 3)),
      ],
    );
  }
}