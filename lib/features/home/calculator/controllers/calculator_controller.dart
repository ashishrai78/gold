import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

enum CalculatorTab {
  carat,
  ltv,
  emi,
}

class CalculatorController extends GetxController {

  //----------------------------------
  // Selected Tab
  //----------------------------------

  final selectedTab = CalculatorTab.carat.obs;

  void changeTab(CalculatorTab tab) {
    selectedTab.value = tab;
  }

  //----------------------------------
  // Controllers
  //----------------------------------

  final grossWeightController = TextEditingController();
  final goldRateController = TextEditingController();
  final loanAmountController = TextEditingController();
  final interestController = TextEditingController();

  //----------------------------------
  // Values
  //----------------------------------

  final tenure = 6.obs;

  final selectedCarat = "22K".obs;

  //----------------------------------
  // Carat Result
  //----------------------------------

  final purityPercentage = 91.6.obs;

  final pureGoldWeight = 0.0.obs;

  //----------------------------------
  // LTV Result
  //----------------------------------

  final netGoldValue = 0.0.obs;

  final eligibleLoan = 0.0.obs;

  final ltvPercentage = 0.0.obs;

  //----------------------------------
  // EMI Result
  //----------------------------------

  final monthlyInterest = 0.0.obs;
  final totalInterest = 0.0.obs;
  final totalPayable = 0.0.obs;

  //----------------------------------
  // Carat Table
  //----------------------------------

  final Map<String, double> purityMap = {
    "24K": 100,
    "23K": 95.8,
    "22K": 91.6,
    "21K": 87.5,
    "20K": 83.3,
    "19K": 79.1,
    "18K": 75.0,
  };

  //----------------------------------
  // Change Purity
  //----------------------------------

  void changePurity(String value) {
    selectedCarat.value = value;

    purityPercentage.value = purityMap[value] ?? 91.6;

    calculateCarat();
  }

  //----------------------------------
  // Increase Month
  //----------------------------------

  void increaseMonth() {
    tenure.value++;

    calculateInterest();
  }

  //----------------------------------
  // Decrease Month
  //----------------------------------

  void decreaseMonth() {
    if (tenure.value > 1) {
      tenure.value--;

      calculateInterest();
    }
  }

  //----------------------------------
  // Carat Calculation
  //----------------------------------

  void calculateCarat() {

    final gross =
        double.tryParse(grossWeightController.text) ?? 0;

    pureGoldWeight.value =
        gross * purityPercentage.value / 100;

    calculateLTV();
  }

  //----------------------------------
  // LTV Calculation
  //----------------------------------

  void calculateLTV() {

    final rate =
        double.tryParse(goldRateController.text) ?? 0;

    netGoldValue.value =
        pureGoldWeight.value * rate;

    eligibleLoan.value =
        netGoldValue.value * .75;

    if (netGoldValue.value > 0) {

      ltvPercentage.value =
          (eligibleLoan.value /
              netGoldValue.value) *
              100;
    }
  }

  //----------------------------------
  // Interest
  //----------------------------------

  void calculateInterest() {

    final loan =
        double.tryParse(loanAmountController.text) ?? 0;

    final rate =
        double.tryParse(interestController.text) ?? 0;

    monthlyInterest.value =
        loan * (rate / 100);

    totalInterest.value =
        monthlyInterest.value * tenure.value;

    totalPayable.value =
        loan + totalInterest.value;
  }

  //----------------------------------
  // Reset
  //----------------------------------

  void reset() {

    grossWeightController.clear();

    goldRateController.clear();

    loanAmountController.clear();

    interestController.clear();

    selectedCarat.value = "22K";

    tenure.value = 6;

    purityPercentage.value = 91.6;

    pureGoldWeight.value = 0;

    netGoldValue.value = 0;

    eligibleLoan.value = 0;

    ltvPercentage.value = 0;

    monthlyInterest.value = 0;

    totalPayable.value = 0;
  }

  @override
  void onClose() {

    grossWeightController.dispose();

    goldRateController.dispose();

    loanAmountController.dispose();

    interestController.dispose();

    super.onClose();
  }
}