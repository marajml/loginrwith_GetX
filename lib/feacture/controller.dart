import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_navigation/src/snackbar/snackbar.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthController extends GetxController{
  var isLoading = false.obs;
  var isDarkMode = false.obs;

  Future<void> signup(String name ,String email,String password) async {
    try{

      isLoading.value = true;

      final prefs= await SharedPreferences.getInstance();
      await prefs.setString('name', name);
      await prefs.setString('email', email);
      await prefs.setString('password', password);
      Get.snackbar(
        "Success", "Account Created Successfully",
        snackPosition: SnackPosition.BOTTOM,
      );
      Get.offAllNamed('/home');
    }catch(e){
      Get.snackbar("Error", e.toString());
      print(e);
    }
    finally {
      isLoading.value = false; // Kaam khatam hone par loading band
    }

  }
  Future<void> login(String email,String password) async {
  try{
    final prefs= await SharedPreferences.getInstance();
    final savedEmail = prefs.getString('email');
    final savedPassword = prefs.getString('password');
    if(email == savedEmail && password == savedPassword){
      Get.offAllNamed('/home');
    }
  }catch(e){
    Get.snackbar("Error", e.toString());
    print(e);


  }


  }
  void toggleTheme() {
    isDarkMode.value = !isDarkMode.value;
    Get.changeTheme(
      isDarkMode.value ? ThemeData.dark() : ThemeData.light(),
    );
  }




}