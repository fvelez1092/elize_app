import 'package:elize/app/data/providers/representative/collecting_provider.dart';
import 'package:elize/app/data/providers/representative/expired_wallet_provider.dart';
import 'package:elize/app/data/providers/representative/made_payments_provider.dart';
import 'package:get/get.dart';

import '../controllers/collecting_controller.dart';

class CollectingBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CollectingController>(
      () => CollectingController( cp: Get.put(CollectingProvider()),
          ewp: Get.put(ExpiredWalletProvider()),
          mpp: Get.put(MadePaymentsProvider()),),
    );
  }
}
