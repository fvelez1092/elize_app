import 'package:elize/app/data/providers/collecting_provider.dart';
import 'package:elize/app/data/providers/expired_wallet_provider.dart';
import 'package:elize/app/data/providers/made_payments_provider.dart';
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
