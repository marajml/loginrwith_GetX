import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
class Splashscreeen extends StatefulWidget {
  const Splashscreeen({super.key});

  @override
  State<Splashscreeen> createState() => _SplashscreeenState();
}

class _SplashscreeenState extends State<Splashscreeen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Timer(Duration(seconds: 2), () {
      Get.toNamed('/login');



    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Icon(Icons.android,size: 100,color: Colors.red,)
        ,),
    );
  }
}

