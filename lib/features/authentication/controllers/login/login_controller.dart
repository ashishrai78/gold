
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../../../data/repositories/authentication_repository.dart';
import '../../../../utils/constants/keys.dart';
import '../../../../utils/helpers/network_manager.dart';
import '../../../../utils/popups/snackbars.dart';

class LoginController extends GetxController{
  static LoginController get instance => Get.find();

  /// Variables
  final email = TextEditingController();
  final password = TextEditingController();

  final localStorage = GetStorage();

  final loginFormKey = GlobalKey<FormState>();
  RxBool isPasswordVisible = true.obs;
  RxBool isRememberMe = false.obs;
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    email.text = localStorage.read(UKeys.rememberEmail) ?? '';
    password.text = localStorage.read(UKeys.rememberPassword) ?? '';
    super.onInit();
  }

  // Function fo login with email and password
  Future<void> loginWithEmailPassword() async{
    try{
      // check Internet Connectivity
      final isConnect = await NetworkManager.instance.isConnected();
      if(!isConnect){
        USnackBarHelpers.errorSnackBar(title: 'No Internet Connection!');
        return;
      }

      // Form validation
      if(!loginFormKey.currentState!.validate()){
        return;
      }

      // Save data if Remember me
      if(isRememberMe.value){
        localStorage.write(UKeys.rememberEmail, email.text.trim());
        localStorage.write(UKeys.rememberPassword, password.text.trim());
      }

      // Loading
      isLoading.value = true;

      // login with email and password
      await AuthenticationRepository.instance.loginWithEmailPassword(email.text.trim(), password.text.trim());

      // Loading Screen stop
      isLoading.value = false;

      // Redirect Screen
      AuthenticationRepository.instance.screenRedirect();

      // Login Successful snackBar
      USnackBarHelpers.successSnackBar(title: 'Login Successful');

    }catch(e){
      // Loading
      isLoading.value = false;

      USnackBarHelpers.errorSnackBar(title: 'Login fail', message: e.toString());
    }
  }

}