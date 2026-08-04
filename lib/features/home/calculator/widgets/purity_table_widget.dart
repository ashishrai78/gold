import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gold/features/home/calculator/controllers/calculator_controller.dart';

import '../../../../utils/constants/colors.dart';

class PurityTable extends StatelessWidget {
  const PurityTable({super.key, required this.controller});

  final CalculatorController controller;
  @override
  Widget build(BuildContext context) {
    return Obx(
          () => Container(
        decoration: BoxDecoration(
          color: const Color(0xff1A1F2B),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: Colors.white10,
          ),
        ),
        child: Column(
          children: [
            /// Header
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 14,
              ),
              decoration: const BoxDecoration(
                color: Color(0xff252B38),
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(18),
                ),
              ),
              child: const Row(
                children: [
                  Expanded(
                    child: Text(
                      "Carat",
                      style: TextStyle(
                        color: UColors.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Text(
                    "Purity %",
                    style: TextStyle(
                      color: UColors.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            ...controller.purityMap.entries.map(
                  (item) {
                final selected =
                    controller.selectedCarat.value == item.key;

                return Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    color: selected
                        ? UColors.primary.withOpacity(.08)
                        : Colors.transparent,
                    border: Border(
                      top: BorderSide(
                        color: Colors.white.withOpacity(.05),
                      ),
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          item.key,
                          style: TextStyle(
                            color: selected
                                ? UColors.primary
                                : Colors.white,
                            fontWeight: selected
                                ? FontWeight.bold
                                : FontWeight.w500,
                          ),
                        ),
                      ),

                      Text(
                        "${item.value.toStringAsFixed(1)}%",
                        style: TextStyle(
                          color: selected
                              ? UColors.primary
                              : Colors.grey,
                          fontWeight: selected
                              ? FontWeight.bold
                              : FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}