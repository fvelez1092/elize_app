import 'package:get/get.dart';

import '../controllers/pay_detail_controller.dart';

class PayDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PayDetailController>(
      () => PayDetailController(),
    );
  }
}
