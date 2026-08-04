import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gold/features/home/branchesandvendors/controllers/braches_and_vendors_controller.dart';
import '../../../../utils/constants/colors.dart';

class BranchSearchWidget extends StatelessWidget {
  const BranchSearchWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = BranchVendorController.instance;
    return Obx(
          () {
        final isBranch = controller.selectedTab.value == BranchVendorTab.branches;

        return TextFormField(
          controller: controller.searchController,
          onChanged: controller.onSearch,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            hintText: isBranch
                ? "Search branches..."
                : "Search vendors...",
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
              horizontal: 16,
              vertical: 14,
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
      },
    );
  }
}