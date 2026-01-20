import 'package:get/get.dart';

import '../controllers/pretest_landing_controller.dart';

class PretestLandingBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PretestLandingController>(
      () => PretestLandingController(),
    );
  }
}
