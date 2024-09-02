import 'package:elize/app/data/models/personal/comunication/personal_comunication_response_model.dart';
import 'package:get/get.dart';

class PersonalComunicationDetailController extends GetxController {
  final isLoading = true.obs;
  late PersonalComunication comunication;

  @override
  void onInit() {
    comunication = Get.arguments as PersonalComunication;
    fetchDetail();
    super.onInit();
  }

  Future<void> fetchDetail() async {
    isLoading(true);
    await Future.delayed(const Duration(seconds: 2));
    isLoading(false);
  }
}
