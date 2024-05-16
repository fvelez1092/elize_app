import 'package:elize/app/data/providers/personal/attendance/daily_attendance_provider.dart';
import 'package:elize/app/data/providers/personal/attendance/initial_attendance_provider.dart';
import 'package:get/get.dart';

import '../controllers/personal_attendance_controller.dart';

class PersonalAttendanceBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PersonalAttendanceController>(
      () => PersonalAttendanceController(aip: Get.put(InitialAttendanceProvider()),dap: Get.put(DailyAttendanceProvider())),
    );
  }
}
