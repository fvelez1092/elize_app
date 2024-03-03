import 'package:elize/app/data/models/representative/resource_response_model.dart';
import 'package:get/get.dart';

class ClassActivityResourseDetailController extends GetxController {
  late Resource resourse;

  @override
  void onInit() {
    super.onInit();
    resourse = Get.arguments as Resource;
  }
}
