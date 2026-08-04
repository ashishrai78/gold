import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gold/common/textFormField/textFormField.dart';
import 'package:gold/common/widgets/appbar/appbar.dart';
import 'package:gold/common/widgets/buttons/back_button.dart';
import 'package:gold/common/widgets/buttons/elevated_button.dart';
import 'package:gold/features/home/appraisal/controllers/new_appraisal_controller.dart';
import 'package:gold/features/home/appraisal/widgets/appraisal_step2/purity_card.dart';

import '../../../../utils/constants/colors.dart';
import '../controllers/field_appraisal_controller.dart';

class FieldAppraisalScreen extends StatelessWidget {
  const FieldAppraisalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(FieldAppraisalController());
    return Scaffold(
      backgroundColor: const Color(0xff0F141C),
      appBar: UAppBar(
        leadingWidget: UBackButton(),
        title: 'Field appraisal',
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const SizedBox(height: 10),

              const Text(
                "SELECT ITEM",
                style: TextStyle(
                  color: UColors.primary,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 2,
                  fontSize: 11,
                ),
              ),

              const SizedBox(height: 15),

              /// Chips
              Obx(
                    () => Row(
                  children: [
                    _chip("Necklace", controller),
                    const SizedBox(width: 10),
                    _chip("Ring", controller),
                    const SizedBox(width: 10),
                    _chip("Bangle", controller),
                  ],
                ),
              ),

              const SizedBox(height: 45),

              const Text(
                "ON-SITE DATA ENTRY",
                style: TextStyle(
                  color: UColors.primary,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 2,
                  fontSize: 11,
                ),
              ),

              const SizedBox(height: 15),

              UTextFormField(
                controller: controller.weightController,
                keyboardType: TextInputType.number,
                labelText: "Gross weight — 18.2 gm",
              ),

              const SizedBox(height: 15),

              PurityCard(controller: controller),

              const SizedBox(height: 35),

              UElevatedButton(onPressed: ()=> controller.addOrnament(),
                  child: Text("Continue to verification")
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _chip(String title, FieldAppraisalController controller) {
    final selected = controller.selectedCategory.value == title;
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () {
          controller.selectCategory(title);
        },

        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          height: 44,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? UColors.primary : const Color(0xff1A1F2B),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.white10,),

          ),
          child: Text(
            title,
            style: TextStyle(
              color: selected ? Colors.black : Colors.white70,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}