import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../utils/popups/snackbars.dart';

class OtpController extends GetxController {
  static OtpController get instance => Get.find();
  final formKey = GlobalKey<FormState>();
  final isLoading = false.obs;
  final seconds = 30.obs;
  final canResend = false.obs;
  Timer? _timer;
  /// OTP Controllers
  final otpControllers = List.generate(6, (index) => TextEditingController());
  /// Focus Nodes
  final focusNodes = List.generate(6, (index) => FocusNode());

  /// Complete OTP
  String get otp => otpControllers.map((e) => e.text).join();

  bool get isOtpCompleted => otp.length == 6;

  @override
  void onInit() {
    super.onInit();
    startTimer();
  }


  // Timer

  void startTimer() {
    seconds.value = 30;
    canResend.value = false;

    _timer?.cancel();

    _timer = Timer.periodic(
      const Duration(seconds: 1),
          (timer) {
        if (seconds.value == 0) {
          timer.cancel();
          canResend.value = true;
        } else {
          seconds.value--;
        }
      },
    );
  }

  // OTP Changed
  void onOtpChanged(String value, int index) {
    /// Paste OTP
    if (value.length > 1) {
      fillOtp(value);
      return;
    }

    if (value.isNotEmpty) {
      if (index < 5) {
        focusNodes[index + 1].requestFocus();
      } else {
        focusNodes[index].unfocus();
      }
    }

    update();
  }

  // Backspace
  void previousField(int index) {
    if (index == 0) return;
    otpControllers[index].clear();
    focusNodes[index - 1].requestFocus();
  }


  // Paste OTP
  void fillOtp(String value) {
    final otp = value.replaceAll(" ", "");
    if (otp.length != 6) return;
    for (int i = 0; i < 6; i++) {
      otpControllers[i].text = otp[i];
    }
    focusNodes.last.unfocus();
    update();
  }

  // Resend OTP
  Future<void> resendOtp() async {
    if (!canResend.value) return;

    startTimer();

    USnackBarHelpers.successSnackBar(
      title: "OTP Sent",
      message: "OTP has been sent again.",
    );

    /// TODO
    /// Call Resend API
  }

  // Verify OTP
  Future<void> verifyOtp() async {
    if (!isOtpCompleted) {
      USnackBarHelpers.errorSnackBar(
        title: "Invalid OTP",
        message: "Please enter all 6 digits.",
      );
      return;
    }

    isLoading.value = true;

    try {
      await Future.delayed(
        const Duration(seconds: 2),
      );

      /// TODO
      /// Verify OTP API
      print('========================================${otp}');
      USnackBarHelpers.successSnackBar(
        title: "Success",
        message: "OTP Verified",
      );
    } catch (e) {
      USnackBarHelpers.errorSnackBar(
        title: "Error",
        message: e.toString(),
      );
    } finally {
      isLoading.value = false;
    }
  }


  @override
  void onClose() {
    _timer?.cancel();

    for (final c in otpControllers) {
      c.dispose();
    }

    for (final f in focusNodes) {
      f.dispose();
    }

    super.onClose();
  }
}