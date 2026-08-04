import 'package:get/get.dart';

class BiometricController extends GetxController {
  final isLoading = false.obs;

  Future<void> enableBiometric() async {
    isLoading.value = true;

    try {
      /// TODO
      /// Local Authentication

      /// TODO
      /// Save Preference
    } finally {
      isLoading.value = false;
    }
  }

  void maybeLater() {
    Get.back();
  }
}