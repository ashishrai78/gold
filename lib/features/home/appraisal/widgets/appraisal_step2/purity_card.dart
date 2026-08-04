import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gold/features/home/appraisal/controllers/field_appraisal_controller.dart';
import 'package:gold/features/home/appraisal/controllers/new_appraisal_controller.dart';


class PurityCard extends StatelessWidget {
  const PurityCard({super.key, required this.controller});

  final FieldAppraisalController controller;
  @override
  Widget build(BuildContext context) {
    return Obx(
          () => Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: const Color(0xff1A1F2B),
          borderRadius: BorderRadius.circular(18),
        ),
        child: DropdownButtonFormField<String>(
          value: controller.selectedPurity.value,
          decoration: const InputDecoration(
            labelText: "Purity",
          ),
          items: const [

            DropdownMenuItem(
              value: "24K",
              child: Text("24K"),
            ),

            DropdownMenuItem(
              value: "23K",
              child: Text("23K"),
            ),

            DropdownMenuItem(
              value: "22K",
              child: Text("22K"),
            ),

            DropdownMenuItem(
              value: "21K",
              child: Text("21K"),
            ),

            DropdownMenuItem(
              value: "18K",
              child: Text("18K"),
            ),

          ],
          onChanged: (v) {
            if (v != null) {
              controller.changePurity(v);
            }
          },
        ),
      ),
    );
  }
}