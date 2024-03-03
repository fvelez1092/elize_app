import 'package:elize/app/data/providers/representative/perfil_provider.dart';
import 'package:get/get.dart';

import '../controllers/profile_controller.dart';

class ProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<ProfileController>(
      ProfileController(
          provider: Get.put<PerfilProvider>(
        PerfilProvider(),
      )),
    );
  }
}
