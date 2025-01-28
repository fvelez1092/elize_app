import 'package:elize/app/data/providers/representative/shool_supplies_provider.dart';
import 'package:get/get.dart';

import '../controllers/school_supplies_controller.dart';

class SchoolSuppliesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SchoolSuppliesController>(
      () => SchoolSuppliesController(
        ssp: Get.put(SchoolSuppliesProvider())
      ),
    );
  }
}
