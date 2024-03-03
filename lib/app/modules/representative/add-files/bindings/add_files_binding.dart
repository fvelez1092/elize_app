import 'package:elize/app/data/providers/representative/refres_activitie_provider.dart';
import 'package:get/get.dart';

import '../controllers/add_files_controller.dart';

class AddFilesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AddFilesController>(
      () => AddFilesController(
          refreshActivitieProvider: Get.put(RefreshActivitieProvider())),
    );
  }
}
