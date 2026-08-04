import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gold/features/authentication/controllers/signUp/signUp_controller.dart';


class RegisterSwitch extends StatelessWidget {
  const RegisterSwitch({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SignUpController());

    return Obx(
          () => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          ///==============================
          /// Switch
          ///==============================

          Container(
            height: 56,
            decoration: BoxDecoration(
              color: const Color(0xff11161F),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(
                color: Colors.white12,
              ),
            ),
            child: Stack(
              children: [

                AnimatedAlign(
                  duration: const Duration(milliseconds: 250),
                  curve: Curves.easeInOut,
                  alignment: controller.isAdmin.value
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    width: MediaQuery.of(context).size.width / 2.3,
                    margin: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: const Color(0xffD8B12A),
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                ),

                Row(
                  children: [

                    Expanded(
                      child: InkWell(
                        borderRadius: BorderRadius.circular(30),
                        onTap: () => controller.changeLogin(false),
                        child: Center(
                          child: Text(
                            "User",
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: controller.isAdmin.value
                                  ? Colors.grey
                                  : Colors.black,
                            ),
                          ),
                        ),
                      ),
                    ),

                    Expanded(
                      child: InkWell(
                        borderRadius: BorderRadius.circular(30),
                        onTap: () => controller.changeLogin(true),
                        child: Center(
                          child: Text(
                            "Admin / Super Admin",
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: controller.isAdmin.value
                                  ? Colors.black
                                  : Colors.grey,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),

          const SizedBox(height: 16),

          ///==============================
          /// Role Chips
          ///==============================

          if (controller.isAdmin.value)
            Wrap(
              spacing: 10,
              children: [

                _chip(
                  controller,
                  "Super Admin",
                ),

                _chip(
                  controller,
                  "Admin",
                ),

                _chip(
                  controller,
                  "Branch",
                ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _chip(
      SignUpController controller,
      String title,
      ) {
    final selected = controller.selectedRole.value == title;

    return GestureDetector(
      onTap: () => controller.selectRole(title),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 8,
        ),
        decoration: BoxDecoration(
          color:
          selected ? const Color(0xffD8B12A) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected
                ? const Color(0xffD8B12A)
                : Colors.white24,
          ),
        ),
        child: Text(
          title,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: selected ? Colors.black : Colors.grey,
          ),
        ),
      ),
    );
  }
}