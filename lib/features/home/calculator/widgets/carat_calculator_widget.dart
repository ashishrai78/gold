import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gold/features/home/calculator/controllers/calculator_controller.dart';
import 'package:gold/features/home/calculator/widgets/purity_table_widget.dart';
import '../../../../utils/constants/colors.dart';

class CaratCalculator extends StatelessWidget {
  const CaratCalculator({super.key, required this.controller});

  final CalculatorController controller;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        ///================ Calculator Card =================

        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: const Color(0xff1A1F2B),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white10),
          ),
          child: Column(
            children: [

              /// Purity
              Obx(
                    () => DropdownButtonFormField<String>(
                  value: controller.selectedCarat.value,
                  dropdownColor: const Color(0xff1A1F2B),
                  decoration: const InputDecoration(
                    labelText: "Enter Purity",
                  ),
                  items: controller.purityMap.keys.map((e) {
                    return DropdownMenuItem(
                      value: e,
                      child: Text(e),
                    );
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) {
                      controller.changePurity(value);
                    }
                  },
                ),
              ),

              const SizedBox(height: 18),

              /// Gross Weight
              TextFormField(
                controller: controller.grossWeightController,
                keyboardType:
                const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                  labelText: "Gross Weight (gm)",
                ),
                onChanged: (value) {
                  controller.calculateCarat();
                },
              ),

              const SizedBox(height: 20),

              /// Result
              Obx(
                    () => Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: const Color(0xff252B38),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [

                      _resultTile(
                        "Purity Percentage",
                        "${controller.purityPercentage.value.toStringAsFixed(1)} %",
                      ),

                      Divider(
                        color: Colors.white.withOpacity(.08),
                      ),

                      _resultTile(
                        "Pure Gold Weight",
                        "${controller.pureGoldWeight.value.toStringAsFixed(2)} gm",
                        valueColor: UColors.primary,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 24),

        ///================ Heading =================

        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            "CARAT REFERENCE TABLE",
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              color: UColors.primary,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
        ),

        const SizedBox(height: 14),

        ///================ Table =================

        PurityTable(controller: controller),
      ],
    );
  }

  Widget _resultTile(
      String title,
      String value, {
        Color valueColor = Colors.white,
      }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [

          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.grey,
              ),
            ),
          ),

          Text(
            value,
            style: TextStyle(
              color: valueColor,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
        ],
      ),
    );
  }
}