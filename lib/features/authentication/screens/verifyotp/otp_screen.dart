import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gold/common/widgets/buttons/back_button.dart';
import '../../../../common/widgets/buttons/elevated_button.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/sizes.dart';
import '../../controllers/verifyemail/otp_controller.dart';
import 'widgets/otp_box_widget.dart';


class OtpScreen extends StatelessWidget {
  const OtpScreen({super.key,  required this.userEmail});

  final String userEmail;
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OtpController());
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: UColors.dark,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: USizes.lg,),
            child: Column(
              children: [
                const SizedBox(height: 15),
                //================ Back Button ================
                Align(
                  alignment: Alignment.centerLeft,
                  child: UBackButton(),
                ),

                const Spacer(),

                //================ Shield =================

                Container(
                  height: 90,
                  width: 90,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: UColors.primary,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: UColors.primary.withOpacity(.20),
                        blurRadius: 20,
                        spreadRadius: 2,
                      )
                    ],
                  ),
                  child: const Icon(
                    Icons.verified_user_outlined,
                    color: UColors.primary,
                    size: 36,
                  ),
                ),

                const SizedBox(height: 28),

                Text("Verify Your Number",
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold,),
                ),

                const SizedBox(height: 10),

                Text(
                  "Enter the 6-digit OTP sent to +91 xxxxx\nXX138",
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: UColors.textMuted,
                    height: 1.5,
                  ),
                ),

                const SizedBox(height: 45),

                //================ OTP =================

                Row(
                  mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
                  children: const [
                    OtpBox(index: 0),
                    OtpBox(index: 1),
                    OtpBox(index: 2),
                    OtpBox(index: 3),
                    OtpBox(index: 4),
                    OtpBox(index: 5),
                  ],
                ),

                const SizedBox(height: 28),

                //================ Resend =================

                Obx(
                      () => GestureDetector(
                    onTap: controller.canResend.value
                        ? controller.resendOtp
                        : null,
                    child: Text(
                      controller.canResend.value
                          ? "Resend OTP"
                          : "Resend in ${controller.seconds.value}s",
                      style: TextStyle(
                        color: controller.canResend.value
                            ? UColors.primary
                            : UColors.textMuted,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 22),

                //================ Dots =================

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    6,
                        (index) => Container(
                      margin:
                      const EdgeInsets.symmetric(horizontal: 4),
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: UColors.primary,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 40),

                //================ Verify Button =================

                Obx(
                      () => UElevatedButton(
                    onPressed: controller.isLoading.value
                        ? () {}
                        : controller.verifyOtp,
                    child: controller.isLoading.value
                        ? const SizedBox(
                      height: 22,
                      width: 22,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: UColors.black,
                      ),
                    )
                        : const Text(
                      "Verify & Continue",
                    ),
                  ),
                ),

                const SizedBox(height: 28),

                RichText(
                  text: TextSpan(
                    style:
                    Theme.of(context).textTheme.bodyMedium,
                    children: const [
                      TextSpan(
                        text: "Trouble receiving code? ",
                        style: TextStyle(
                          color: UColors.textMuted,
                        ),
                      ),
                      TextSpan(
                        text: "Contact Support",
                        style: TextStyle(
                          color: Colors.blue,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),

                const Spacer(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}