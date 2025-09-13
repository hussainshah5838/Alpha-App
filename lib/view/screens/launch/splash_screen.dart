import 'dart:async';
import 'package:alpha_complete/constants/app_images.dart';
import 'package:alpha_complete/view/screens/launch/get_started.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SplashScreen extends StatefulWidget {
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    splashScreenHandler();
  }

  void splashScreenHandler() {
    Timer(
      Duration(seconds: 3),
      () => Get.offAll(() => GetStarted()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      child: Container(
        width: Get.width,
        height: Get.height,
        child: Center(child: Image.asset(Assets.imagesLogo, height: 80)),
      ),
    );
  }
}
