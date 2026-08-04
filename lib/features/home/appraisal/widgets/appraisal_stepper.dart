import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gold/features/home/appraisal/controllers/new_appraisal_controller.dart';

import '../../../../utils/constants/colors.dart';

class AppraisalStepper extends StatelessWidget {
  const AppraisalStepper({super.key, required this.controller});

  final NewAppraisalController controller;
  @override
  Widget build(BuildContext context) {
    return Obx(
          () => Column(
        children: [

          /// Header
          Row(
            children: [

              Text(
                "New Appraisal",
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),

              const Spacer(),

              Text(
                "Step ${controller.currentStep.value + 1}/3",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.grey,
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          /// Progress
          Row(
            children: [

              Expanded(
                child: _line(
                  controller.currentStep.value >= 0,
                ),
              ),

              const SizedBox(width: 6),

              Expanded(
                child: _line(
                  controller.currentStep.value >= 1,
                ),
              ),

              const SizedBox(width: 6),

              Expanded(
                child: _line(
                  controller.currentStep.value >= 2,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _line(bool active) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      height: 4,
      decoration: BoxDecoration(
        color: active
            ? UColors.primary
            : Colors.white10,
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }
}