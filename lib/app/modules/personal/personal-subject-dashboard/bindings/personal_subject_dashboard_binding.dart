import 'package:elize/app/data/providers/personal/subject_provider.dart';
import 'package:get/get.dart';

import '../controllers/personal_subject_dashboard_controller.dart';

class PersonalSubjectDashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PersonalSubjectDashboardController>(
      () => PersonalSubjectDashboardController(sp: Get.put(SubjectProvider())),
    );
  }
}
