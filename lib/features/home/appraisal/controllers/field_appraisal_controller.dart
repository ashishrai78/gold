import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../models/ornament_model.dart';

class FieldAppraisalController extends GetxController {
  static FieldAppraisalController get instance => Get.find();

  // Selected Category
  final selectedCategory = "Necklace".obs;
  final selectedPurity = "22K".obs;

  // Controllers
  final noteController = TextEditingController();
  final weightController = TextEditingController();

  // Ornament List
  final ornaments = <OrnamentModel>[].obs;

  // Select Category
  void selectCategory(String value) {
    selectedCategory.value = value;
  }

  // PURITY
  void changePurity(String value){
    selectedPurity.value = value;
  }


  // Add Ornament
  void addOrnament() {
    if(weightController.text.trim().isEmpty) return;
    ornaments.add(
      OrnamentModel(
        category: selectedCategory.value,
        weight: double.tryParse(
          weightController.text,
        ) ?? 0,
        purity: selectedPurity.value,
        notes: noteController.text,
      ),
    );

    clearFields();

    Get.back();
  }

  //-------------------------
  // Delete Ornament
  //-------------------------

  void deleteOrnament(OrnamentModel ornament) {
    ornaments.remove(ornament);
  }

  //-------------------------
  // Clear
  //-------------------------

  void clearFields(){
    noteController.clear();
    weightController.clear();
    selectedCategory.value = "Necklace";

  }

  @override
  void onClose() {
    noteController.dispose();
    weightController.dispose();
    super.onClose();
  }

}