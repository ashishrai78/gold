
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:gold/common/widgets/buttons/back_button.dart';
import 'package:gold/common/widgets/logo/app_logo.dart';
import '../../../../common/textFormField/textFormField.dart';
import '../../../../common/widgets/buttons/elevated_button.dart';
import '../../../../common/widgets/chips/login_type_switch.dart';
import '../../../../common/widgets/custom_shape/roundedBorder_container.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/validators/validation.dart';
import '../../controllers/signUp/signUp_controller.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SignUpController());
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(USizes.defaultSpace/2),
            child: SafeArea(
              child: Form(
                key: controller.signUpFormKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Align(alignment: AlignmentGeometry.topLeft,child: UBackButton()),
                    /// App Logo
                    AppLogo(),
                    SizedBox(height: USizes.spaceBtwSections,),
                    RegisterSwitch(),
              
                    //------[TextFormFields]----
                    SizedBox(
                      height: USizes.spaceBtwSections,
                    ),
              
                    //-----[TextField for UserName]----
                    Row(
                      children: [
                        Expanded(
                            child: UTextFormField(
                              controller: controller.firstName,
                              validator: (value) => UValidator.validateEmptyText('First Name', value),
                              prefixIcon: Icons.person,
                              labelText: 'First Name',
                            )
                        ),
              
                        SizedBox(
                          width: USizes.spaceBtwInputFields,
                        ),
              
                        Expanded(
                            child: UTextFormField(
                                controller: controller.lastName,
                                validator: (value) => UValidator.validateEmptyText('Last Name', value),
                                prefixIcon: Icons.person,
                                labelText: 'Last Name'
                            )
                        ),
                      ],
                    ),
              
              
                    //-----[Other textFields]-----
                    SizedBox(
                      height: USizes.spaceBtwInputFields,
                    ),
              
              
                    UTextFormField(
                        controller: controller.email,
                        validator: (value) => UValidator.validateEmail(value),
                        prefixIcon: Icons.mail_outline,
                        labelText: 'Email'
                    ),
              
                    SizedBox(
                      height: USizes.spaceBtwInputFields,
                    ),
              
                    Obx(
                        () =>  UTextFormField(
                          obscureText: controller.isPasswordVisible.value,
                          controller: controller.password,
                          validator: (value) => UValidator.validatePassword(value),
                          prefixIcon: Icons.password,
                          suffixIcon: IconButton(onPressed: ()=> controller.isPasswordVisible.value = !controller.isPasswordVisible.value,
                              icon: Icon(controller.isPasswordVisible.value ? Icons.visibility_off : Icons.visibility)
                          ),
                          labelText: 'Password'
                      ),
                    ),
              
                    SizedBox(
                      height: USizes.spaceBtwInputFields,
                    ),
              
                    UTextFormField(
                        controller: controller.phoneNumber,
                        validator: (value) => UValidator.validatePhoneNumber(value),
                        prefixIcon: Icons.phone,
                        labelText: 'Enter Phone Number'
                    ),
              
              
                    //-----[CheckBox or Texts]-----
                    Row(
                      children: [
                        Obx(() => Checkbox(value: controller.privacyPolicy.value, onChanged: (value) => controller.privacyPolicy.value = !controller.privacyPolicy.value)),
                        RichText(
                            text: TextSpan(
                                style: Theme.of(context).textTheme.bodyMedium,
                                children: [
                              TextSpan(text: 'I agree to '),
                              TextSpan(
                                  text: 'Privacy Policy ',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium!
                                      .copyWith(
                                          color: UColors.primary,
                                          decoration: TextDecoration.underline,
                                          decorationColor: UColors.primary)),
                              TextSpan(text: 'and '),
                              TextSpan(
                                  text: 'Terms of use',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium!
                                      .copyWith(
                                          color: UColors.primary,
                                          decoration: TextDecoration.underline,
                                          decorationColor: UColors.primary))
                            ]))
                      ],
                    ),
              
              
                    //-----[Create Account Button]----
                    SizedBox(height: USizes.spaceBtwSections,),
                    Obx(
                        ()=> UElevatedButton(onPressed: (){
                        controller.registerUser();
                      }, child: controller.isLoading == true
                            ? CircularProgressIndicator(color: UColors.white,)
                            :Text('Create Account')
                      ),
                    ),
              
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
