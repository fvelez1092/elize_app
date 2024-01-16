import 'package:elize/app/data/providers/personal/qualification_provider.dart';
import 'package:get/get.dart';

import '../controllers/personal_qualification_controller.dart';

class PersonalQualificationBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<PersonalQualificationController>(
      PersonalQualificationController(qp: Get.put(QualificationProvider())),
    );
  }
}
