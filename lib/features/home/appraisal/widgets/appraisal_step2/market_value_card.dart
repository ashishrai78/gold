import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gold/features/home/appraisal/controllers/new_appraisal_controller.dart';

import '../../../../../utils/constants/colors.dart';

class MarketValueCard extends StatelessWidget {
  const MarketValueCard({super.key, required this.controller});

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
        child: Column(
          children: [

            _tile(
              "Market Value",
              "₹ ${controller.marketValue.value.toStringAsFixed(0)}",
            ),

            const Divider(),

            _tile(
              "Making Charges",
              "₹ ${controller.makingCharge.value.toStringAsFixed(0)}",
            ),

            const Divider(),

            _tile(
              "Other Charges",
              "₹ ${controller.otherCharge.value.toStringAsFixed(0)}",
            ),

            const Divider(),

            _tile(
              "Final Appraisal",
              "₹ ${controller.totalAppraisal.value.toStringAsFixed(0)}",
              color: UColors.primary,
            ),

          ],
        ),
      ),
    );
  }

  Widget _tile(
      String title,
      String value, {
        Color color = Colors.white,
      }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [

          Expanded(
            child: Text(
              title,
              style: const TextStyle(color: Colors.grey),
            ),
          ),

          Text(
            value,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),

        ],
      ),
    );
  }
}