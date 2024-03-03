import 'package:elize/app/data/providers/representative/bank_provider.dart';
import 'package:elize/app/data/providers/representative/pay_register_provider.dart';
import 'package:elize/app/data/providers/representative/payment_type_provider.dart';
import 'package:get/get.dart';

import '../controllers/pay_register_controller.dart';

class PayRegisterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PayRegisterController>(
      () => PayRegisterController(
          bp: Get.put(BankProvider()),
          ptp: Get.put(PaymentTypeProvider()),
          prp: Get.put(PayRegisterProvider())),
    );
  }
}
