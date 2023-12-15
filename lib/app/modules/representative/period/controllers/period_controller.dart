import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:get/get.dart';

class PeriodController extends GetxController {
  void onTapCard(
    int index,
  ) async {
    await GlobalMemory.to.savePeriodSelected(index);
    Get.toNamed(Routes.representatives);

    // }
  }
}
