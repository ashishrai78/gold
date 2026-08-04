import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:gold/bindings/bindings.dart';
import 'package:gold/features/authentication/screens/biometric/biometric_login_screen.dart';
import 'package:gold/features/authentication/screens/login/login_screen.dart';
import 'package:gold/features/authentication/screens/signUp/signUp_Screen.dart';
import 'package:gold/features/home/calculator/screens/calculator_screen.dart';
import 'package:gold/theme/theme.dart';
import 'package:gold/utils/constants/colors.dart';

import 'data/repositories/authentication_repository.dart';
import 'firebase_options.dart';

void main() async{

  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  // GetStorage initialize
  GetStorage.init();

  // Firebase initialize
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform,).then((value) {
    Get.put(AuthenticationRepository());
  },);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      theme: UAppTheme.lightTheme,
      darkTheme: UAppTheme.darkTheme,
      themeMode: ThemeMode.dark,
      debugShowCheckedModeBanner: false,
      initialBinding: UBindings(),
      home: LoginScreen()
    );
  }
}


