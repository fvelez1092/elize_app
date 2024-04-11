import 'package:elize/app/data/providers/representative/institutional_repository_provider.dart';
import 'package:get/get.dart';

import '../controllers/institutional_repository_controller.dart';

class InstitutionalRepositoryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<InstitutionalRepositoryController>(
      () => InstitutionalRepositoryController(
          irp: Get.put<InstitutionalRepositoryProvider>(InstitutionalRepositoryProvider())),
    );
  }
}
