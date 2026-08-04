
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../common/widgets/buttons/elevated_button.dart';
import '../../../../data/repositories/authentication_repository.dart';
import '../../../../utils/constants/images.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/helpers/device_helper.dart';
import '../../controllers/signUp/emailVerification.dart';

class VerifyEmailScreen extends StatelessWidget {
  const VerifyEmailScreen({super.key, this.userEmail});

  final String? userEmail;
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(EmailVerification());
    return Scaffold(
      appBar: AppBar(automaticallyImplyLeading: false,
        actions: [
         // IconButton(onPressed: AuthenticationRepository.instance.logOut,
         // icon: Icon(Icons.clear))
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(USizes.defaultSpace),
          child: Column(
            children: [
              //-----[sendEmailImage]-----
              Image.asset("assets/images/mail_.png", height: UDeviceHelper.getScreenWidth(context)*0.7,),

              ///---[header]----
              SizedBox(height: USizes.spaceBtwSections,),
              Text('Verify your email address!', style: Theme.of(context).textTheme.headlineMedium,),

              //---[Email]----
              SizedBox(height: USizes.spaceBtwItems,),
              Text(userEmail ?? '', style: Theme.of(context).textTheme.bodyMedium,),

              //----[title]----
              SizedBox(height: USizes.spaceBtwItems,),
              Text('We’ve sent a verification link to your email. Please check your inbox and click the link to verify your account',
                style: Theme.of(context).textTheme.bodyLarge, textAlign: TextAlign.center,),

              //----[Button]----
              SizedBox(height: USizes.spaceBtwSections,),
              UElevatedButton(onPressed: controller.checkEmailVerificationStatus,
              child: Text('Continue')),

              //----[Resend Email]----
              SizedBox(height: USizes.spaceBtwItems,),
              TextButton(onPressed: controller.sendEmailVerification, child: Text('Resend Email'))
            ],
          ),
        ),
      ),
    );
  }
}
