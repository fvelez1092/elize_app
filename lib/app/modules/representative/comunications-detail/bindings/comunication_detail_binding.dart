import 'package:elize/app/modules/representative/comunications-detail/controllers/comunication_detail_controller.dart';
import 'package:get/get.dart';

// import '../controllers/comunication_detail_controller.dart';

class ComunicationDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ComunicationDetailController>(
      () => ComunicationDetailController(),
    );
  }
}
