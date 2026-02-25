import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import '../controller.dart';
class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AuthController authController = Get.put(AuthController());
    return Scaffold(
      appBar: AppBar(

        backgroundColor: Colors.red,
        actions: [
          IconButton(onPressed: (){
            Get.toNamed("/login");
          }, icon: Icon(Icons.logout)),
          Obx(() => Switch(
            value: authController.isDarkMode.value,
            onChanged: (val) {
              authController.toggleTheme();
            },
          ))
        ],
      ),
      body: Center(
        child: Text("data")
        ,),
    );
  }
}
