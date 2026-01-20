import 'package:get/get.dart';

import '../controllers/materi_menu_controller.dart';

class MateriMenuBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MateriMenuController>(
      () => MateriMenuController(),
    );
  }
}
