import 'package:get/get.dart';

import '../controllers/bantuan_menu_controller.dart';

class BantuanMenuBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BantuanMenuController>(
      () => BantuanMenuController(),
    );
  }
}
