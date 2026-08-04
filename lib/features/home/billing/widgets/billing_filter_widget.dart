import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gold/features/home/billing/controllers/billing_controller.dart';

import '../../../../utils/constants/colors.dart';

class BillingFilterWidget extends StatelessWidget {
  const BillingFilterWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(BillingController());
    return Obx(
          () => SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            _chip(
              title: "All",
              filter: BillingFilter.all,
              selectedColor: UColors.primary,
              textColor: Colors.black,
              controller: controller,
            ),

            const SizedBox(width: 10),

            _chip(
              title: "Paid",
              filter: BillingFilter.paid,
              selectedColor: Colors.green,
              textColor: Colors.white,
              controller: controller,
            ),

            const SizedBox(width: 10),

            _chip(
              title: "Unpaid",
              filter: BillingFilter.unpaid,
              selectedColor: Colors.orange,
              textColor: Colors.white,
              controller: controller,
            ),

            const SizedBox(width: 10),

            _chip(
              title: "Refunded",
              filter: BillingFilter.refunded,
              selectedColor: Colors.grey,
              textColor: Colors.white,
              controller: controller,
            ),
          ],
        ),
      ),
    );
  }

  Widget _chip({
    required String title,
    required BillingFilter filter,
    required Color selectedColor,
    required Color textColor,
    required var controller,
  }) {
    final selected = controller.selectedFilter.value == filter;

    return InkWell(
      borderRadius: BorderRadius.circular(30),
      onTap: () => controller.changeFilter(filter),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          color: selected
              ? selectedColor
              : Colors.transparent,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: selected
                ? selectedColor
                : Colors.white24,
          ),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: selected
                ? textColor
                : Colors.grey,
            fontWeight: FontWeight.w600,
            fontSize: 13,
          ),
        ),
      ),
    );
  }
}