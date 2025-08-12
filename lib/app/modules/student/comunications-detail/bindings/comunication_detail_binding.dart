import 'package:elize/app/modules/student/comunications-detail/controllers/student_comunication_detail_controller.dart';
import 'package:get/get.dart';

// import '../controllers/comunication_detail_controller.dart';

class StudentComunicationDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StudentComunicationDetailController>(
      () => StudentComunicationDetailController(),
    );
  }
}
