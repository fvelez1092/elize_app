import 'package:elize/app/data/models/personal/partial_curse_response_model.dart';
import 'package:elize/app/modules/personal/home-personal/controllers/home_personal_controller.dart';
import 'package:get/get.dart';

class PersonalActivitieController extends GetxController {
  PartialCurse? data = Get.find<HomePersonalController>().dataPartial;
}
