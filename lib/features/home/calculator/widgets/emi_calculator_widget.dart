import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gold/features/home/calculator/controllers/calculator_controller.dart';

class EmiCalculator extends StatelessWidget{
  const EmiCalculator({super.key, required this.controller});

  final CalculatorController controller;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: const Color(0xff1A1F2B),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: Colors.white10,
            ),
          ),
          child: Column(
            children: [

              //------------------------------------
              // Loan
              //------------------------------------

              TextFormField(
                controller: controller.loanAmountController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Loan Amount",
                ),
                onChanged: (_) =>
                    controller.calculateInterest(),
              ),

              const SizedBox(height: 18),

              //------------------------------------
              // Interest
              //------------------------------------

              TextFormField(
                controller: controller.interestController,
                keyboardType: const TextInputType.numberWithOptions(
                    decimal: true),
                decoration: const InputDecoration(
                  labelText: "Monthly Interest %",
                ),
                onChanged: (_) =>
                    controller.calculateInterest(),
              ),

              const SizedBox(height: 22),

              //------------------------------------
              // Months
              //------------------------------------

              Obx(
                    () => Row(
                  children: [

                    const Text(
                      "Tenure",
                      style: TextStyle(
                        color: Colors.grey,
                      ),
                    ),

                    const Spacer(),

                    IconButton(
                      onPressed:
                      controller.decreaseMonth,
                      icon: const Icon(
                        Icons.remove_circle_outline,
                      ),
                    ),

                    Text(
                      "${controller.tenure.value} Months",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),

                    IconButton(
                      onPressed:
                      controller.increaseMonth,
                      icon: const Icon(
                        Icons.add_circle_outline,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              //------------------------------------
              // Result
              //------------------------------------

              Obx(
                    () => Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: const Color(0xff252B38),
                    borderRadius:
                    BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [

                      _tile(
                        "Monthly Interest",
                        "₹ ${controller.monthlyInterest.value.toStringAsFixed(0)}",
                      ),

                      Divider(
                        color:
                        Colors.white.withOpacity(.08),
                      ),

                      _tile(
                        "Total Interest",
                        "₹ ${controller.totalInterest.value.toStringAsFixed(0)}",
                        valueColor: Colors.orange,
                      ),

                      Divider(
                        color:
                        Colors.white.withOpacity(.08),
                      ),

                      _tile(
                        "Total Payable",
                        "₹ ${controller.totalPayable.value.toStringAsFixed(0)}",
                        valueColor: Colors.green,
                      ),
                    ],
                  ),
                ),
              )
            ],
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