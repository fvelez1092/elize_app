import 'package:elize/app/data/providers/personal/attendance_initial_provider.dart';
import 'package:get/get.dart';

import '../controllers/personal_attendance_controller.dart';

class PersonalAttendanceBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PersonalAttendanceController>(
      () => PersonalAttendanceController(aip: Get.put(AttendanceInitialProvider())),
    );
  }
}
