import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'feacture/controller.dart';
import 'feacture/login/loginscreen.dart';
import 'feacture/main screen/home.dart';
import 'feacture/main screen/splashscreeen.dart';
import 'feacture/signup/signup.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    // final AuthController auth = Get.put(AuthController());
    return GetMaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: ThemeMode.system,
     getPages: [
       GetPage(name: "/", page:()=>Splashscreeen()),
       GetPage(name: "/home", page:()=>Homescreen()),
       GetPage(name: "/login", page:()=>Loginscreen()),
       GetPage(name: "/register", page:()=>SignupScreen()),




     ],

    );

  }
}
