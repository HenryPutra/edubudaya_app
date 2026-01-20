import 'package:flutter/material.dart';
import 'package:get/get.dart';

class IntroductionController extends GetxController {
  final pageController = PageController();
  var currentIndex = 0.obs;

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
