import 'package:flutter/material.dart';
import 'package:get/get.dart';

enum BranchVendorTab {
  branches,
  vendors,
}

class BranchVendorController extends GetxController {
  static BranchVendorController get instance => Get.find();
  /// Selected Tab
  final selectedTab = BranchVendorTab.branches.obs;

  /// Search Controller
  final searchController = TextEditingController();

  /// Change Tab
  void changeTab(BranchVendorTab tab) {
    selectedTab.value = tab;
    searchController.clear();
  }

  /// Search
  void onSearch(String value) {
    // TODO: API/Search Logic
  }

  /// Add Button
  void addNew() {
    // TODO:
    // Add Branch / Add Vendor
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}