import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gold/features/home/calculator/controllers/calculator_controller.dart';

import '../../../../utils/constants/colors.dart';

class LtvCalculator extends StatelessWidget {
  const LtvCalculator({super.key, required this.controller});

  final CalculatorController controller;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        ///================ Calculator =================

        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: const Color(0xff1A1F2B),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: Colors.white10,
            ),
          ),
          child: Column(
            children: [

              /// Net Weight
              TextFormField(
                controller: controller.grossWeightController,
                keyboardType:
                const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                  labelText: "Net Gold Weight (gm)",
                ),
                onChanged: (_) => controller.calculateCarat(),
              ),

              const SizedBox(height: 18),

              /// Gold Rate
              TextFormField(
                controller: controller.goldRateController,
                keyboardType:
                const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                  labelText: "Current Gold Rate (₹/gm)",
                ),
                onChanged: (_) => controller.calculateLTV(),
              ),

              const SizedBox(height: 24),

              /// Result
              Obx(
                    () => Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: const Color(0xff252B38),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Column(
                    children: [

                      _tile(
                        "Net Gold Value",
                        "₹ ${controller.netGoldValue.value.toStringAsFixed(0)}",
                      ),

                      Divider(
                        color: Colors.white.withOpacity(.08),
                      ),

                      _tile(
                        "Eligible Loan (75%)",
                        "₹ ${controller.eligibleLoan.value.toStringAsFixed(0)}",
                        valueColor: Colors.green,
                      ),

                      Divider(
                        color: Colors.white.withOpacity(.08),
                      ),

                      _tile(
                        "LTV Ratio",
                        "${controller.ltvPercentage.value.toStringAsFixed(1)} %",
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

        ///================ RBI Card =================

        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: const Color(0xff1A1F2B),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: Colors.white10,
            ),
          ),
          child: Obx(
                () {
              final progress =
              (controller.ltvPercentage.value / 75)
                  .clamp(0.0, 1.0);

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(
                    "RBI LTV Guideline",
                    style: Theme.of(context)
                        .textTheme
                        .titleMedium
                        ?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 16),

                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      minHeight: 10,
                      value: progress,
                      backgroundColor: Colors.white12,
                      valueColor:
                      const AlwaysStoppedAnimation(
                        UColors.primary,
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  Row(
                    children: [

                      const Text(
                        "0%",
                        style: TextStyle(
                          color: Colors.grey,
                        ),
                      ),

                      const Spacer(),

                      Text(
                        "${controller.ltvPercentage.value.toStringAsFixed(1)}%",
                        style: const TextStyle(
                          color: UColors.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const Spacer(),

                      const Text(
                        "75%",
                        style: TextStyle(
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 18),

                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.green.withOpacity(.10),
                      borderRadius:
                      BorderRadius.circular(12),
                    ),
                    child: const Row(
                      children: [

                        Icon(
                          Icons.verified,
                          color: Colors.green,
                        ),

                        SizedBox(width: 10),

                        Expanded(
                          child: Text(
                            "RBI Maximum LTV is 75% for Gold Loans.",
                            style: TextStyle(
                              color: Colors.green,
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _tile(
      String title,
      String value, {
        Color valueColor = Colors.white,
      }) {
    return Padding(
      padding:
      const EdgeInsets.symmetric(vertical: 10),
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