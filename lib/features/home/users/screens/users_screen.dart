import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gold/features/home/users/controllers/users_controller.dart';
import '../../../../utils/constants/colors.dart';
import '../widgets/users_card.dart';
import '../widgets/users_filter.dart';
import '../widgets/users_search_bar.dart';

class UsersScreen extends StatelessWidget {
  const UsersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(UsersController());
    return Scaffold(
      backgroundColor: const Color(0xff0F141C),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xff0F141C),
        centerTitle: false,
        title: const Text(
          "Users Management",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Search
              UsersSearch(controller: controller,),

              const SizedBox(height: 20),

              // Filter
              const UsersFilter(),

              const SizedBox(height: 25),

              // Header
              Obx(() {
                String totalUsers = "4 Users";
                switch (controller.selectedRole.value) {
                  case UserRole.superAdmin:
                    totalUsers = "1 User";
                    break;

                  case UserRole.admin:
                    totalUsers = "1 User";
                    break;

                  case UserRole.branch:
                    totalUsers = "1 User";
                    break;

                  case UserRole.appraiser:
                    totalUsers = "1 User";
                    break;

                  case UserRole.all:
                    totalUsers = "4 Users";
                    break;
                }

                return Row(
                  children: [

                    Text(
                      "TEAM MEMBERS",
                      style: Theme.of(context)
                          .textTheme
                          .titleMedium
                          ?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const Spacer(),

                    Text(
                      totalUsers,
                      style: Theme.of(context)
                          .textTheme
                          .bodyMedium
                          ?.copyWith(
                        color: Colors.grey,
                      ),
                    ),
                  ],
                );
              }),

              const SizedBox(height: 18),

              //------------------------------------------------
              // Users
              //------------------------------------------------

              Obx(() {

                switch (controller.selectedRole.value) {

                  case UserRole.all:

                    return const Column(
                      children: [

                        UserCard(
                          name: "Suresh Patel",
                          initials: "SP",
                          role: UserType.superAdmin,
                          lastActive: "2 hours ago",
                          appraisals: 86,
                        ),

                        UserCard(
                          name: "Divya Menon",
                          initials: "DM",
                          role: UserType.admin,
                          lastActive: "Yesterday",
                          appraisals: 142,
                        ),

                        UserCard(
                          name: "Rajan Iyer",
                          initials: "RI",
                          role: UserType.branch,
                          lastActive: "3 hours ago",
                          appraisals: 61,
                        ),

                        UserCard(
                          name: "Anita Nair",
                          initials: "AN",
                          role: UserType.appraiser,
                          lastActive: "5 days ago",
                          appraisals: 34,
                        ),
                      ],
                    );

                  case UserRole.superAdmin:

                    return const UserCard(
                      name: "Suresh Patel",
                      initials: "SP",
                      role: UserType.superAdmin,
                      lastActive: "2 hours ago",
                      appraisals: 86,
                    );

                  case UserRole.admin:

                    return const UserCard(
                      name: "Divya Menon",
                      initials: "DM",
                      role: UserType.admin,
                      lastActive: "Yesterday",
                      appraisals: 142,
                    );

                  case UserRole.branch:

                    return const UserCard(
                      name: "Rajan Iyer",
                      initials: "RI",
                      role: UserType.branch,
                      lastActive: "3 hours ago",
                      appraisals: 61,
                    );

                  case UserRole.appraiser:

                    return const UserCard(
                      name: "Anita Nair",
                      initials: "AN",
                      role: UserType.appraiser,
                      lastActive: "5 days ago",
                      appraisals: 34,
                    );
                }
              }),
            ],
          ),
        ),
      ),
    );
  }
}