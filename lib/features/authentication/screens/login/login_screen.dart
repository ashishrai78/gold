import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gold/common/textFormField/textFormField.dart';
import 'package:gold/common/widgets/custom_shape/roundedBorder_container.dart';
import 'package:gold/features/authentication/screens/signUp/signUp_Screen.dart';
import 'package:gold/utils/constants/colors.dart';
import 'package:gold/utils/constants/sizes.dart';
import '../../../../common/widgets/chips/login_type_switch.dart';
import '../../../../utils/validators/validation.dart';
import '../../controllers/login/login_controller.dart';
import '../forgetPassword/forget_password.dart';
import '../verifyotp/otp_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LoginController());
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: UColors.darkerBg,
        body: SingleChildScrollView(
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.all(USizes.md),
              child: Form(
                key: controller.loginFormKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    URoundedContainer(
                      width: 55,
                      height: 55,
                      color: UColors.primary,
                      boxShadow: true,
                      borderRadius: BorderRadius.circular(12),
                      child: Icon(Icons.circle_outlined, size: 25, fontWeight: FontWeight.bold, color: UColors.black,),
                    ),
                    Text('ORAM', style: TextStyle(fontSize: 25, fontWeight: .bold, letterSpacing: 6, color: UColors.primary),),
                    SizedBox(height: USizes.spaceBtwInputFields/2,),
                    Text('SMART GOLD APPRAISAL SYSTEM', style: Theme.of(context).textTheme.labelMedium!.copyWith(color: UColors.textSecondary, letterSpacing: 3)),
          
                    SizedBox(height: USizes.spaceBtwSections,),
                    Align(
                      alignment: .centerLeft,
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Text('Welcome Back!', style: Theme.of(context).textTheme.headlineMedium!.copyWith(color: UColors.white)),
                          Text('Sign in to continue', style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: UColors.textSecondary)),
                        ],
                      ),
                    ),

                    SizedBox(height: USizes.spaceBtwItems,),

                    UTextFormField(
                        validator: (value) => UValidator.validateEmail(value),
                        controller: controller.email,
                        prefixIcon: Icons.mail_outline,
                        labelText: 'Email'
                    ),

                    SizedBox(height: USizes.spaceBtwInputFields,),

                    Obx(
                          () =>  UTextFormField(
                        validator: (value) => UValidator.validateEmptyText('Password', value),
                        controller: controller.password,
                        prefixIcon: Icons.password,
                        obscureText: controller.isPasswordVisible.value,
                        suffixIcon: IconButton(onPressed: () => controller.isPasswordVisible.toggle(),
                            icon: Icon(controller.isPasswordVisible.value ? Icons.visibility_off : Icons.visibility)
                        ),
                        labelText: 'Password',
                      ),
                    ),
          
                    //-----[CheckBox, Remember me, Forget Password]-----
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Obx( ()=>  Checkbox(value: controller.isRememberMe.value, onChanged: (value)=> controller.isRememberMe.toggle())),
                            Text('Remember Me')
                          ],
                        ),
                        TextButton(onPressed: (){
                          Get.to(()=> ForgetPasswordScreen());
                        }, child: controller.isLoading == true ? CircularProgressIndicator(color: UColors.white,) : Text('Forgot Password?')),
                      ],
                    ),

                    // LOGIN BUTTON
                    SizedBox(height: USizes.spaceBtwSections,),
                    _buildLoginButton(controller),
                    SizedBox(height: USizes.spaceBtwSections,),
                    _buildOrContinueWithDivider(),
                    SizedBox(height: USizes.spaceBtwSections,),
                    _buildFingerprintButton(controller),
                    SizedBox(height: USizes.spaceBtwSections,),
                    _buildSignUpRow(controller)
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}



// ==============[Widgets]============================

// LOGIN BUTTON (loading-aware)
Widget _buildLoginButton(LoginController controller) {
  return Obx(() {
    final isLoading = controller.isLoading.value;
    return SizedBox(
      width: double.infinity,
      height: 60,
      child: ElevatedButton(
        onPressed: controller.loginWithEmailPassword,
        style: ElevatedButton.styleFrom(
          backgroundColor: UColors.primary,
          foregroundColor: UColors.onPrimary,
          disabledBackgroundColor: UColors.primaryDark,
          disabledForegroundColor: UColors.onPrimary,
          elevation: 3,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(50),
          ),
          textStyle: const TextStyle(
            fontSize: USizes.fontSizeLg,
            fontWeight: FontWeight.w700,
            fontFamily: 'Inter',
          ),
        ),
        child: isLoading
            ? const SizedBox(
          width: 22,
          height: 22,
          child: CircularProgressIndicator(
            color: UColors.onPrimary,
            strokeWidth: 2.5,
          ),
        )
            : Text('Login'),
      ),
    );
  });
}


// OR CONTINUE WITH DIVIDER
Widget _buildOrContinueWithDivider() {
  return Row(
    children: [
      Expanded(
        child: Divider(color: UColors.borderDark, thickness: 1),
      ),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: USizes.md),
        child: Text('or continue with',
          style: TextStyle(
            color: UColors.textMuted,
            fontSize: 12,
            fontFamily: 'Inter',
          ),
        ),
      ),
      Expanded(child: Divider(color: UColors.borderDark, thickness: 1),),
    ],
  );
}



// FINGERPRINT CIRCLE

Widget _buildFingerprintButton(LoginController controller) {
  return Center(
    child: InkWell(
      borderRadius: BorderRadius.circular(28),
      child: Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          color: UColors.surfaceDark,
          shape: BoxShape.circle,
          border: Border.all(color: UColors.primary, width: 1.5),
        ),
        child: Icon(
          Icons.fingerprint,
          color: UColors.primary,
          size: USizes.iconLg,
        ),
      ),
    ),
  );
}


// 13. SIGN UP ROW

Widget _buildSignUpRow(LoginController controller) {
  return Center(
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          "Don't have an account? ",
          style: TextStyle(
            color: UColors.textMuted,
            fontSize: USizes.fontSizeSm,
            fontFamily: 'Inter',
          ),
        ),
        GestureDetector(
          onTap: ()=> Get.to(()=> SignupScreen()),
          child: Text(
            'Sign Up',
            style: TextStyle(
              color: UColors.primary,
              fontSize: USizes.fontSizeSm,
              fontWeight: FontWeight.w700,
              fontFamily: 'Inter',
            ),
          ),
        ),
      ],
    ),
  );
}


