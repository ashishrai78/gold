import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../utils/constants/colors.dart';
import '../controllers/braches_and_vendors_controller.dart';


class BranchStatsWidget extends StatelessWidget {
  const BranchStatsWidget({super.key, required this.controller});

  final BranchVendorController controller;
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final isBranch = controller.selectedTab.value == BranchVendorTab.branches;
      return Row(
        children: [
          Expanded(
            child: _statCard(
              context,
              value: "3",
              title: isBranch
                  ? "Total Branches"
                  : "Total Vendors",
              valueColor: Colors.blue,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: _statCard(
              context,
              value: isBranch ? "3" : "2",
              title: isBranch
                  ? "Active Managers"
                  : "Active",
              valueColor: Colors.green,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: _statCard(
              context,
              value: isBranch ? "283" : "2.4%",
              title: isBranch
                  ? "Appraisals MTD"
                  : "Avg Commission",
              valueColor: UColors.primary,
            ),
          ),
        ],
      );
    });
  }

  Widget _statCard(
      BuildContext context, {
        required String value,
        required String title,
        required Color valueColor,
      }) {
    return Container(
      height: 90,
      decoration: BoxDecoration(
        color: const Color(0xff1A1F2B),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.white10,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          Text(
            value,
            style: Theme.of(context)
                .textTheme
                .headlineSmall
                ?.copyWith(
              color: valueColor,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            title,
            textAlign: TextAlign.center,
            style: Theme.of(context)
                .textTheme
                .bodySmall
                ?.copyWith(
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}