import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gold/features/home/appraisal/controllers/new_appraisal_controller.dart';


class HallmarkCard extends StatelessWidget {
  const HallmarkCard({super.key, required this.controller});

  final NewAppraisalController controller;
  @override
  Widget build(BuildContext context) {
    return Obx(
          () => Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: const Color(0xff1A1F2B),
          borderRadius: BorderRadius.circular(18),
        ),
        child: SwitchListTile(
          value: controller.hallMarkDetected.value,
          onChanged: controller.changeHallmark,
          title: const Text("Hallmark Available"),
          subtitle: const Text(
            "Turn on if BIS Hallmark is available",
          ),
        ),
      ),
    );
  }
}