import 'package:get/get.dart';

import '../controllers/bumil_list_bidan_controller.dart';

class BumilListBidanBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BumilListBidanController>(
      () => BumilListBidanController(),
    );
  }
}
