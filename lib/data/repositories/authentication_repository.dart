
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:gold/features/authentication/screens/signUp/verifyEmail_screen.dart';
import 'package:gold/features/authentication/screens/verifyotp/otp_screen.dart';
import 'package:gold/features/home/billing/screens/billing_screen.dart';
import 'package:gold/features/home/branchesandvendors/screens/branch_vendor_screen.dart';
import 'package:gold/features/home/calculator/screens/calculator_screen.dart';
import 'package:gold/features/home/dashboard/admin/screens/dashboard_screen.dart';
import 'package:gold/features/home/users/screens/users_screen.dart';

import '../../features/authentication/screens/login/login_screen.dart';
import '../../features/home/appraisal/screens/new_appraisal_screen.dart';
import '../../utils/exceptions/firebase_auth_exceptions.dart';
import '../../utils/exceptions/firebase_exceptons.dart';
import '../../utils/exceptions/format_exceptions.dart';
import '../../utils/exceptions/platform_exceptions.dart';

class AuthenticationRepository extends GetxController{
  static AuthenticationRepository get instance => Get.find();

  final storage = GetStorage();
  final _auth = FirebaseAuth.instance;
  User? get currentUser => _auth.currentUser;

  @override
  void onReady() {
    screenRedirect();

   // Get.put(CategoryRepository()).uploadProductCategories(UDummyData.productCategory);

  }


  // function to redirect to right Screen
  void screenRedirect() async{
    if(_auth.currentUser != null){
      if(_auth.currentUser!.emailVerified){
        // initialize user specific box
        await GetStorage.init(currentUser!.uid);

        // If verify, go to navigation menu
        Get.offAll(() => NewAppraisalScreen());

      }else{
        // If not verify, go to verifyEmailScreen
        Get.offAll(() => VerifyEmailScreen(userEmail: _auth.currentUser!.email.toString()));
      }
    }else{
      storage.writeIfNull('isFirstTime', true);
      storage.read('isFirstTime') != true ? Get.offAll(() => LoginScreen()): DashboardScreen();
    }

  }


  // UserRegister with Email/ Password
  Future<UserCredential> registerUser(String email, password) async{
    try{
      UserCredential userCredential = await _auth.createUserWithEmailAndPassword(email: email, password: password);
      return userCredential;
    } on FirebaseAuthException catch(e){
      throw UFirebaseAuthException(e.code).message;
    } on FirebaseException catch(e){
      throw UFirebaseException(e.code).message;
    } on UPlatformException catch(e){
      throw UPlatformException(e.code).message;
    } on FormatException {
      throw UFormatException();
    }catch(e) {
      throw 'Something went wrong! Please try again';
    }
  }


  // Login with Email/ Password
  Future<UserCredential> loginWithEmailPassword(String email, password) async{
    try{
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(email: email, password: password);
      return userCredential;
    } on FirebaseAuthException catch(e){
      throw UFirebaseAuthException(e.code).message;
    } on FirebaseException catch(e){
      throw UFirebaseException(e.code).message;
    } on UPlatformException catch(e){
      throw UPlatformException(e.code).message;
    } on FormatException {
      throw UFormatException();
    }catch(e) {
      throw 'Something went wrong! Please try again';
    }
  }



  // Send Email Verification
  Future<void> sendEmailVerification() async{
    try{
      await _auth.currentUser?.sendEmailVerification();
    } on FirebaseAuthException catch(e){
      throw UFirebaseAuthException(e.code).message;
    } on FirebaseException catch(e){
      throw UFirebaseException(e.code).message;
    } on UPlatformException catch(e){
      throw UPlatformException(e.code).message;
    } on FormatException {
      throw UFormatException();
    }catch(e) {
      throw 'Something went wrong! Please try again';
    }
  }

  // Send Email for forget password
  Future<void> sendEmailForForgetPassword(String email) async{
    try{
      await _auth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch(e){
      throw UFirebaseAuthException(e.code).message;
    } on FirebaseException catch(e){
      throw UFirebaseException(e.code).message;
    } on UPlatformException catch(e){
      throw UPlatformException(e.code).message;
    } on FormatException {
      throw UFormatException();
    }catch(e) {
      throw 'Something went wrong! Please try again';
    }
  }




}
