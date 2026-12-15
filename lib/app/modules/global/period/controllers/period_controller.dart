import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/global/splash/controllers/splash_controller.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:get/get.dart';

class PeriodController extends GetxController {
  final selectedIndex = (-1).obs;

  void selectCard(int index) => selectedIndex.value = index;

  void continueSelection() {
    if (selectedIndex.value >= 0) onTapCard(selectedIndex.value);
  }

  void onTapCard(
    int index,
  ) async {
    if (GlobalMemory.to.isStudent) {
      await GlobalMemory.to.savePeriodStudentSelected(index);
      await getModulesStudent();
    } else {
      await GlobalMemory.to.savePeriodSelected(index);
      Get.toNamed(Routes.representatives);
    }

    // }
  }
}
