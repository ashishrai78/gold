import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gold/features/home/appraisal/controllers/new_appraisal_controller.dart';
import '../../../../utils/constants/colors.dart';
import '../widgets/appraisal_step2/appraisal_step2.dart';
import '../widgets/appraisal_step3/appraisal_step3.dart';
import '../widgets/appraisal_stepper.dart';
import '../widgets/appraisalstep1/appraisal_step1.dart';

class NewAppraisalScreen extends StatelessWidget {
  const NewAppraisalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(NewAppraisalController());
    return Scaffold(
      backgroundColor: const Color(0xff0F141C),
      body: SafeArea(
        child: Column(
          children: [

            //--------------------------------
            // Stepper
            //--------------------------------

            Padding(
              padding: EdgeInsets.all(18),
              child: AppraisalStepper(controller: controller,),
            ),

            //--------------------------------
            // Body
            //--------------------------------

            Expanded(
              child: Obx(
                    () => SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                  ),
                  child: Column(
                    children: [

                      switch (controller.currentStep.value) {
                        0 => AppraisalStep1(controller: controller,),
                        1 => AppraisalStep2(controller: controller,),
                        2 => const AppraisalStep3(),
                        _ => const SizedBox(),
                      },

                      const SizedBox(height: 100),
                    ],
                  ),
                ),
              ),
            ),

            //--------------------------------
            // Bottom Buttons
            //--------------------------------

            SafeArea(
              top: false,
              child: Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: const Color(0xff1A1F2B),
                  border: Border(
                    top: BorderSide(
                      color: Colors.white.withOpacity(.08),
                    ),
                  ),
                ),
                child: Obx(
                      () => Row(
                    children: [

                      //--------------------------------
                      // Previous
                      //--------------------------------

                      if (controller.currentStep.value != 0)
                        Expanded(
                          child: OutlinedButton(
                            onPressed:
                            controller.previousStep,
                            style: OutlinedButton.styleFrom(
                              minimumSize:
                              const Size(0, 54),
                              side: const BorderSide(
                                color: UColors.primary,
                              ),
                            ),
                            child: const Text(
                              "Previous",
                            ),
                          ),
                        ),

                      if (controller.currentStep.value != 0)
                        const SizedBox(width: 15),

                      //--------------------------------
                      // Next / Submit
                      //--------------------------------

                      Expanded(
                        flex: 2,
                        child: ElevatedButton(

                          onPressed: () {

                            if (controller.currentStep.value ==
                                2) {

                              controller.submit();

                            } else {

                              controller.nextStep();

                            }

                          },

                          style: ElevatedButton.styleFrom(
                            minimumSize:
                            const Size(0, 54),
                          ),

                          child: Text(
                            controller.currentStep.value ==
                                2
                                ? "Submit Appraisal"
                                : "Next",
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}