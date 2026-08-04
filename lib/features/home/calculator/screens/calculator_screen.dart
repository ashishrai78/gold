import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gold/common/widgets/appbar/appbar.dart';
import 'package:gold/common/widgets/buttons/back_button.dart';
import 'package:gold/features/home/calculator/controllers/calculator_controller.dart';

import '../../../../utils/constants/colors.dart';
import '../widgets/calculator_tab.dart';
import '../widgets/carat_calculator_widget.dart';
import '../widgets/emi_calculator_widget.dart';
import '../widgets/ltv_calculator_widget.dart';

class CalculatorScreen extends StatelessWidget {
  const CalculatorScreen({super.key});

 
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CalculatorController());
    return Scaffold(
      backgroundColor: const Color(0xff0F141C),
      appBar: UAppBar(
        leadingWidget: UBackButton(),
        title: 'Calculator',
        actions: [
          TextButton.icon(
            onPressed: controller.reset,
            icon: const Icon(
              Icons.refresh,
              color: UColors.primary,
            ),
            label: const Text(
              "Reset",
              style: TextStyle(
                color: UColors.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(width: 10),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18),
          child: Column(
            children: [
              // Tabs
              CalculatorTabWidget(controller: controller,),

              const SizedBox(height: 24),

              //------------------------------------------------
              // Calculator
              //------------------------------------------------

              Obx(() {

                switch (controller.selectedTab.value) {

                  case CalculatorTab.carat:
                    return CaratCalculator(controller: controller,);

                  case CalculatorTab.ltv:
                    return LtvCalculator(controller: controller,);

                  case CalculatorTab.emi:
                    return EmiCalculator(controller: controller,);
                }
              }),

              const SizedBox(height: 30),

              //------------------------------------------------
              // Reset Button
              //------------------------------------------------

              SizedBox(
                width: double.infinity,
                height: 55,
                child: OutlinedButton.icon(

                  onPressed: controller.reset,

                  icon: const Icon(
                    Icons.restart_alt,
                  ),

                  label: const Text(
                    "Reset Calculator",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  style: OutlinedButton.styleFrom(
                    foregroundColor: UColors.primary,
                    side: const BorderSide(
                      color: UColors.primary,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius:
                      BorderRadius.circular(14),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}