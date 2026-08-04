import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../utils/constants/colors.dart';
import '../controllers/braches_and_vendors_controller.dart';

class BranchVendorTabWidget extends StatelessWidget {
  const BranchVendorTabWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
          () => Row(
        children: [
          _tab(
            title: "Branches",
            tab: BranchVendorTab.branches,
          ),

          const SizedBox(width: 30),

          _tab(
            title: "Vendors",
            tab: BranchVendorTab.vendors,
          ),
        ],
      ),
    );
  }

  Widget _tab({
    required String title,
    required BranchVendorTab tab,
  }) {
    final controller = Get.put(BranchVendorController());
    final selected = controller.selectedTab.value == tab;


    return InkWell(
      onTap: () => controller.changeTab(tab),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.only(
          bottom: 12,
        ),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: selected
                  ? UColors.primary
                  : Colors.transparent,
              width: 2,
            ),
          ),
        ),
        child: AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 250),
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: selected
                ? Colors.white
                : Colors.grey,
          ),
          child: Text(title),
        ),
      ),
    );
  }
}