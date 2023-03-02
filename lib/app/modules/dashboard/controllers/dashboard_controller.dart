import 'package:elize_app/app/data/global_memory.dart';
import 'package:elize_app/app/routes/app_pages.dart';
import 'package:get/get.dart';

class DashboardController extends GetxController {
  final selectedIndex = 0.obs;

  void onItemTapped(int index) {
    selectedIndex.value = index;
  }

  void onTapCardChangeRepresentative(int index) {
    GlobalMemory.to.representativeSelected = index;
    Get.offAllNamed(Routes.dashboard);
  }


}
