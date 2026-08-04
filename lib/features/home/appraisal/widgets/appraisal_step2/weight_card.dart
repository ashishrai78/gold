import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gold/features/home/appraisal/controllers/new_appraisal_controller.dart';


class WeightCard extends StatelessWidget {
  const WeightCard({super.key, required this.controller});

  final NewAppraisalController controller;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xff1A1F2B),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [

          TextFormField(
            controller: controller.grossWeightController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: "Gross Weight (gm)",
            ),
            onChanged: (_) => controller.calculateNetWeight(),
          ),

          const SizedBox(height: 16),

          TextFormField(
            controller: controller.stoneWeightController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: "Stone Weight (gm)",
            ),
            onChanged: (_) => controller.calculateNetWeight(),
          ),

          const SizedBox(height: 16),

          TextFormField(
            controller: controller.netWeightController,
            readOnly: true,
            decoration: const InputDecoration(
              labelText: "Net Weight",
            ),
          ),

        ],
      ),
    );
  }
}