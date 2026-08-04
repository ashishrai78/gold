import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gold/common/widgets/appbar/appbar.dart';
import 'package:gold/features/home/branchesandvendors/controllers/braches_and_vendors_controller.dart';
import 'package:gold/utils/constants/colors.dart';
import '../widgets/branch_card.dart';
import '../widgets/branch_states.dart';
import '../widgets/branch_vendor_tab.dart';
import '../widgets/search_bar.dart';
import '../widgets/vendor_card.dart';

class BranchVendorScreen extends StatelessWidget{
  const BranchVendorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(BranchVendorController());
    return Scaffold(
      backgroundColor: const Color(0xff0F141C),
      appBar: UAppBar(
        showBackArrow: true,
        title: 'Branches & Vendors',
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.blue.withOpacity(.2),
              ),
              child: Icon(Icons.add, color: Colors.blue,),
            ),
          )
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              //-------------------------------------------------
              // Tabs
              //-------------------------------------------------

              const BranchVendorTabWidget(),

              const SizedBox(height: 24),

              //-------------------------------------------------
              // Stats
              //-------------------------------------------------

              BranchStatsWidget(controller: controller),

              const SizedBox(height: 20),

              //-------------------------------------------------
              // Search
              //-------------------------------------------------

              const BranchSearchWidget(),

              const SizedBox(height: 22),

              //-------------------------------------------------
              // List
              //-------------------------------------------------

              Obx(() {

                if (controller.selectedTab.value == BranchVendorTab.branches) {

                  return const Column(
                    children: [

                      BranchCard(),

                      BranchCard(),

                      BranchCard(),

                    ],
                  );
                }

                return const Column(
                  children: [

                    VendorCard(),

                    VendorCard(),

                    VendorCard(),

                  ],
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}