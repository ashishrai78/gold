import 'package:flutter/material.dart';
import 'package:get/get.dart';

enum UserRole {
  all,
  superAdmin,
  admin,
  branch,
  appraiser,
}

class UsersController extends GetxController {
  static UsersController get instance => Get.find();
  /// Search
  final searchController = TextEditingController();

  /// Selected Filter
  final selectedRole = UserRole.all.obs;

  /// Change Filter
  void changeRole(UserRole role) {
    selectedRole.value = role;
  }

  /// Search
  void onSearch(String value) {
    // TODO : API Search
  }

  /// Add User
  void addUser() {
    // TODO
  }

  /// Menu Click
  void onMore() {
    // TODO
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}