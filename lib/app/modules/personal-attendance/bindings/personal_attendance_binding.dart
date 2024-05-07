import 'package:elize/app/data/providers/personal/qualification_provider.dart';
import 'package:get/get.dart';

import '../controllers/personal_attendance_controller.dart';

class PersonalAttendanceBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PersonalAttendanceController>(
      () => PersonalAttendanceController(qp: Get.put(QualificationProvider())),
    );
  }
}
