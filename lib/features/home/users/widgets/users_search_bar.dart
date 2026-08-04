import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gold/features/home/users/controllers/users_controller.dart';
import '../../../../utils/constants/colors.dart';


class UsersSearch extends StatelessWidget {
  const UsersSearch({super.key, required this.controller});

  final UsersController controller;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller.searchController,
      onChanged: controller.onSearch,
      style: const TextStyle(
        color: Colors.white,
      ),
      decoration: InputDecoration(
        hintText: "Search by name or role",
        hintStyle: const TextStyle(
          color: Colors.grey,
        ),

        prefixIcon: const Icon(
          Icons.search,
          color: Colors.grey,
        ),

        filled: true,
        fillColor: const Color(0xff1A1F2B),

        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 15,
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(
            color: Colors.white10,
          ),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(
            color: UColors.primary,
          ),
        ),
      ),
    );
  }
}