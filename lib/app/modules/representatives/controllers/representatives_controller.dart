import 'package:elize_app/app/data/global_memory.dart';
import 'package:elize_app/app/routes/app_pages.dart';
import 'package:get/get.dart';

class RepresentativesController extends GetxController {
  void onTapCard(int index) {
    GlobalMemory.to.representativeSelected = index;
    Get.offAllNamed(Routes.dashboard);
  }
}
