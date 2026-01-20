import 'package:get/get.dart';

import '../controllers/pretest_question_controller.dart';

class PretestQuestionBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PretestQuestionController>(
      () => PretestQuestionController(),
    );
  }
}
