import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gold/features/authentication/controllers/biometic/biometric_controller.dart';
import 'package:gold/features/authentication/screens/biometric/widgets/biometric_logo_widget.dart';

import '../../../../common/widgets/buttons/elevated_button.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/sizes.dart';


class BiometricLoginScreen extends StatelessWidget {
  const BiometricLoginScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(BiometricController());
    return Scaffold(
      backgroundColor: UColors.dark,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: USizes.lg,
          ),
          child: Column(
            children: [

              const Spacer(),

              const BiometricLogo(),

              const SizedBox(height: 40),

              Text(
                "Enable Biometric Login",
                style: Theme.of(context)
                    .textTheme
                    .headlineSmall
                    ?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              Text(
                "Use Fingerprint or Face ID to log in faster\nand more securely next time",
                textAlign: TextAlign.center,
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(
                  color: UColors.textMuted,
                ),
              ),

              const SizedBox(height: 55),

              Obx(
                    () => UElevatedButton(
                  onPressed: controller.isLoading.value
                      ? () {}
                      : controller.enableBiometric,
                  child: controller.isLoading.value
                      ? const SizedBox(
                    height: 22,
                    width: 22,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.black,
                    ),
                  )
                      : const Text(
                    "Enable Biometric Login",
                  ),
                ),
              ),

              const SizedBox(height: 20),

              TextButton(
                onPressed: controller.maybeLater,
                child: Text(
                  "Maybe Later",
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(
                    color: UColors.textMuted,
                  ),
                ),
              ),

              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}