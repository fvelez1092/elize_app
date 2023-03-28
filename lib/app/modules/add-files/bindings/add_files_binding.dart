import 'package:get/get.dart';

import '../controllers/add_files_controller.dart';

class AddFilesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AddFilesController>(
      () => AddFilesController(),
    );
  }
}
