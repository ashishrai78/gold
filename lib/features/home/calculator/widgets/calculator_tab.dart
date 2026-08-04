import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gold/features/home/calculator/controllers/calculator_controller.dart';

import '../../../../utils/constants/colors.dart';

class CalculatorTabWidget extends StatelessWidget {
  const CalculatorTabWidget({super.key, required this.controller});

  final CalculatorController controller;
  @override
  Widget build(BuildContext context) {
    return Obx(
          () => Container(
        height: 54,
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: const Color(0xff1A1F2B),
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: Colors.white10,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: _tab(
                title: "Carat",
                tab: CalculatorTab.carat,
              ),
            ),

            Expanded(
              child: _tab(
                title: "LTV",
                tab: CalculatorTab.ltv,
              ),
            ),

            Expanded(
              child: _tab(
                title: "EMI/Interest",
                tab: CalculatorTab.emi,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tab({
    required String title,
    required CalculatorTab tab,
  }) {
    final selected = controller.selectedTab.value == tab;

    return GestureDetector(
      onTap: () => controller.changeTab(tab),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? UColors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(25),
        ),
        child: AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 250),
          style: TextStyle(
            color: selected ? Colors.black : Colors.grey,
            fontWeight:
            selected ? FontWeight.bold : FontWeight.w500,
            fontSize: 14,
          ),
          child: Text(title),
        ),
      ),
    );
  }
}