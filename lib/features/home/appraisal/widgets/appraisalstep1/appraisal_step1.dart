import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gold/features/home/appraisal/controllers/field_appraisal_controller.dart';
import 'package:gold/features/home/appraisal/controllers/new_appraisal_controller.dart';
import 'add_ornament_button.dart';
import 'customer_form.dart';
import 'customer_search_card.dart';
import 'ornament_list.dart';

class AppraisalStep1 extends StatelessWidget {
  const AppraisalStep1({super.key, required this.controller});

  final NewAppraisalController controller;
  @override
  Widget build(BuildContext context) {
    final fieldAppraisalController = Get.put(FieldAppraisalController());
    return Column(
      children: [

        CustomerForm(controller: controller),

        const SizedBox(height: 20),

        //const CustomerSearchCard(),

        const SizedBox(height: 24),

        Obx(() {
          if(fieldAppraisalController.ornaments.isEmpty){return const SizedBox();}
            return ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: fieldAppraisalController.ornaments.length,
              itemBuilder: (_,index){
                final ornament = fieldAppraisalController.ornaments[index];
                return OrnamentTile(
                  ornament: ornament,
                  onDelete: (){
                    fieldAppraisalController.deleteOrnament(
                      ornament,
                    );
                  },
                );
              },
            );
          },

        ),

        const SizedBox(height: 20),

        const AddOrnamentButton(),

      ],
    );
  }
}