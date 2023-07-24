import 'package:get/get.dart';

import '../controllers/pay_made_register_controller.dart';

class PayMadeRegisterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PayMadeRegisterController>(
      () => PayMadeRegisterController(),
    );
  }
}
