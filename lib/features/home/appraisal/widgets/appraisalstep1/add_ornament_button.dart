import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gold/features/home/appraisal/screens/field_appraisal_screen.dart';

class AddOrnamentButton extends StatelessWidget {
  const AddOrnamentButton({super.key});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: ()=> Get.to(()=> FieldAppraisalScreen()),
      icon: const Icon(Icons.add),
      label: const Text("Add Another Ornament"),
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(double.infinity, 52),
      ),
    );
  }
}