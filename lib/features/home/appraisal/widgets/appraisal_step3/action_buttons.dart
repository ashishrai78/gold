import 'package:flutter/material.dart';

import '../../../../../utils/constants/colors.dart';


class ActionButtons extends StatelessWidget {
  const ActionButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        SizedBox(
          width: double.infinity,
          height: 54,
          child: ElevatedButton(
            onPressed: () {},
            child: const Text("Submit Appraisal"),
          ),
        ),

        const SizedBox(height: 15),

        SizedBox(
          width: double.infinity,
          height: 54,
          child: OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              side: const BorderSide(
                color: UColors.primary,
              ),
            ),
            child: const Text(
              "Save Draft",
            ),
          ),
        ),
      ],
    );
  }
}