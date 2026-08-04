import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NewAppraisalController extends GetxController {
  static NewAppraisalController get instance => Get.find();

  //========================================
  // STEP
  //========================================

  final currentStep = 0.obs;

  //========================================
  // CUSTOMER
  //========================================

  final customerNameController = TextEditingController();
  final mobileController = TextEditingController();
  final aadhaarController = TextEditingController();
  final panController = TextEditingController();

  //========================================
  // ITEM
  //========================================

  final selectedCategory = "".obs;

  final ornamentName = "".obs;

  //========================================
  // STEP-2
  //========================================

  final grossWeightController = TextEditingController();

  final stoneWeightController = TextEditingController();

  final netWeightController = TextEditingController();

  final wastageController = TextEditingController();

  final hallMarkDetected = false.obs;

  //========================================
  // VALUE
  //========================================

  final marketValue = 0.0.obs;

  final makingCharge = 0.0.obs;

  final otherCharge = 0.0.obs;

  final totalAppraisal = 0.0.obs;

  //========================================
  // STEP-3
  //========================================

  final photos = <String>[].obs;

  final signaturePath = "".obs;

  //========================================
  // NEXT
  //========================================

  void nextStep() {
    if(currentStep.value < 2){
      currentStep.value++;
    }

  }

  //========================================
  // PREVIOUS
  //========================================

  void previousStep(){
    if(currentStep.value > 0){
      currentStep.value--;
    }

  }

  //========================================
  // CATEGORY
  //========================================

  void changeCategory(String value){
    selectedCategory.value = value;
  }

  //========================================
  // HALLMARK
  //========================================

  void changeHallmark(bool value){
    hallMarkDetected.value = value;
  }

  /// calculate net weight
  void calculateNetWeight() {
    final gross = double.tryParse(grossWeightController.text) ?? 0;
    final stone = double.tryParse(stoneWeightController.text) ?? 0;
    final net = gross - stone;
    netWeightController.text = net.toStringAsFixed(2);
  }

  //========================================
  // PHOTO
  //========================================

  void addPhoto(){

    // TODO

  }

  void removePhoto(int index){

    // TODO

  }

  //========================================
  // SIGNATURE
  //========================================

  void clearSignature(){

    // TODO

  }

  void useSavedSignature(){

    // TODO

  }

  //========================================
  // SAVE
  //========================================

  void saveDraft(){

    // Firebase Later

  }

  //========================================
  // SUBMIT
  //========================================

  void submit(){

    // Firebase Later

  }

  @override
  void onClose() {

    customerNameController.dispose();

    mobileController.dispose();

    aadhaarController.dispose();

    panController.dispose();

    grossWeightController.dispose();

    stoneWeightController.dispose();

    netWeightController.dispose();

    wastageController.dispose();

    super.onClose();
  }

}