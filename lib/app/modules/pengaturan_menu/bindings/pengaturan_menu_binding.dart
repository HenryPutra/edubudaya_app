import 'package:get/get.dart';

import '../controllers/pengaturan_menu_controller.dart';

class PengaturanMenuBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PengaturanMenuController>(
      () => PengaturanMenuController(),
    );
  }
}
