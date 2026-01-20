import 'package:get/get.dart';

import '../controllers/progres_menu_controller.dart';

class ProgresMenuBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProgresMenuController>(
      () => ProgresMenuController(),
    );
  }
}
