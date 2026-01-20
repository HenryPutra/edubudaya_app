import 'package:flutter/material.dart';

import 'package:get/get.dart';

import 'app/routes/app_pages.dart';

void main() {
  runApp(
    GetMaterialApp(
      title: "Edu Budaya",
      initialRoute: AppPages.INITIAL, // Set ke arah Splash Screen
      getPages: AppPages.routes,
      debugShowCheckedModeBanner: false,
      defaultTransition: Transition.fadeIn, // Atau Transition.fadeIn
      transitionDuration: Duration(milliseconds: 400),
    ),
  );
}
