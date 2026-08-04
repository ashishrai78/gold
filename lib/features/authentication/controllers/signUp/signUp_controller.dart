
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:gold/features/authentication/screens/signUp/verifyEmail_screen.dart';
import '../../../../data/repositories/authentication_repository.dart';
import '../../../../data/repositories/user/user_repository.dart';
import '../../../../utils/helpers/network_manager.dart';
import '../../../../utils/popups/snackbars.dart';
import '../../models/user_model.dart';

class SignUpController extends GetxController{
  static SignUpController get instance => Get.find();

  ///Variables
  final _authRepository = Get.put(AuthenticationRepository());
  final signUpFormKey = GlobalKey<FormState>();
  final RxBool isPasswordVisible = true.obs;
  final RxBool privacyPolicy = false.obs;
  final RxBool isLoading = false.obs;


  final firstName = TextEditingController();
  final lastName = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();
  final phoneNumber = TextEditingController();

  final isAdmin = false.obs;
  final selectedRole = "user".obs;


  /// Function for Change login User/admin
  void changeLogin(bool admin) {
    isAdmin.value = admin;
    if (!admin) {
      selectedRole.value = "user";
    } else {
      selectedRole.value = "Super Admin";
    }
  }

  /// Function for selected role
  void selectRole(String role) {
    selectedRole.value = role;
  }


  /// Function to Register user with Email/Password
  Future<void> registerUser() async{
    try{

      // check Internet Connectivity
      bool isConnected = await NetworkManager.instance.isConnected();
      if(!isConnected){
        //UFullScreenLoader.stopLoading();
        USnackBarHelpers.warningSnackBar(title: 'No Internet Connection');
        return;
      }
      
      // check Privacy Policy
      if(!privacyPolicy.value){
        //UFullScreenLoader.stopLoading();
        USnackBarHelpers.warningSnackBar(title: 'Accept Privacy Policy', message: 'In order to create account, you must have to read and accept the privacy policy & Terms of use');
        return;
      }

      // Form Validation
      if(!signUpFormKey.currentState!.validate()){
        return;
      }

      // Loading Start
      isLoading.value = true;

      // User Register with email and password from firebase
      UserCredential userCredential = await _authRepository.registerUser(email.text.trim(), password.text.trim());

     /// Create user model
      UserModel userModel = UserModel(
          id: userCredential.user!.uid,
          name: '${firstName.text} + ${lastName.text}',
          userName: '${firstName.text} + ${lastName.text}1254',
          email: email.text.trim(),
          phoneNumber: phoneNumber.text,
          userRole: selectedRole.value,
          profilePicture: '',
      );

      // Save user record
      final userRepository = Get.put(UserRepository());
      await userRepository.saveUserRecord(userModel);

      // success message
      USnackBarHelpers.successSnackBar(title: 'Congratulation!', message: 'Your account have been created \n Verify email to continue');

      // Stop Loading
      isLoading.value = false;

      // redirect to verify email screen
      Get.to(() => VerifyEmailScreen(userEmail: email.text,));
    }catch(e){
      // Stop Loading
      isLoading.value = false;
      USnackBarHelpers.errorSnackBar(title: 'Error', message: e.toString());
    }
  }
}