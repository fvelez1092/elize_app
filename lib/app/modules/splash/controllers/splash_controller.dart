import 'package:get/get.dart';

import 'package:elize_app/app/data/global_memory.dart';
import 'package:elize_app/app/routes/app_pages.dart';

class SplashController extends GetxController {
  
  @override
  void onReady() async {
    super.onReady();
    await fechData();
  }

  Future<void> fechData() async {
    // await 3 seconds
    // await 3.delay();
    final user = GlobalMemory.to.init() ? GlobalMemory.to.user : null;
    if (user == null) {
      Get.offAndToNamed(Routes.LOGIN);
    } else {
      GlobalMemory.to.user = user;
      
      Get.offAndToNamed(Routes.HOME);
    }
  }
}
