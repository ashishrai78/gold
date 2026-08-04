import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../utils/constants/colors.dart';
import '../controllers/users_controller.dart';

class UsersFilter extends GetView<UsersController> {
  const UsersFilter({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
          () => SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            _chip(
              "All",
              UserRole.all,
              UColors.primary,
              Colors.black,
            ),

            const SizedBox(width: 10),

            _chip(
              "Super Admin",
              UserRole.superAdmin,
              const Color(0xffD4AF37),
              Colors.black,
            ),

            const SizedBox(width: 10),

            _chip(
              "Admin",
              UserRole.admin,
              Colors.blue,
              Colors.white,
            ),

            const SizedBox(width: 10),

            _chip(
              "Branch",
              UserRole.branch,
              Colors.teal,
              Colors.white,
            ),

            const SizedBox(width: 10),

            _chip(
              "Appraiser",
              UserRole.appraiser,
              Colors.grey,
              Colors.white,
            ),
          ],
        ),
      ),
    );
  }

  Widget _chip(
      String title,
      UserRole role,
      Color selectedColor,
      Color textColor,
      ) {
    final selected = controller.selectedRole.value == role;

    return InkWell(
      borderRadius: BorderRadius.circular(25),
      onTap: () => controller.changeRole(role),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          color: selected ? selectedColor : const Color(0xff1A1F2B),
          borderRadius: BorderRadius.circular(25),
          border: Border.all(
            color: selected ? selectedColor : Colors.white12,
          ),
        ),
        child: AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 250),
          style: TextStyle(
            color: selected ? textColor : Colors.grey,
            fontWeight: FontWeight.w600,
            fontSize: 13,
          ),
          child: Text(title),
        ),
      ),
    );
  }
}