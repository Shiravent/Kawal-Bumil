import 'package:get/get.dart';

import '../controllers/home_bidan_controller.dart';

class HomeBidanBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeBidanController>(
      () => HomeBidanController(),
    );
  }
}
