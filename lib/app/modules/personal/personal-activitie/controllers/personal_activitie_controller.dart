import 'package:elize/app/modules/personal/home-personal/controllers/home_personal_controller.dart';
import 'package:get/get.dart';

class PersonalActivitieController extends GetxController {
  final isLoading = Get.find<HomePersonalController>().isLoading;
}
