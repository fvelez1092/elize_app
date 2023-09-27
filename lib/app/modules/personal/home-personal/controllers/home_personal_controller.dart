import 'package:get/get.dart';

class HomePersonalController extends GetxController {
  final isLoading = false.obs;
  // final loadingTotal = false.obs;

  List activities = [];

  double percent = 0;

  Future onRefreshData() async {
    isLoading.value = true;
    await 2.5.delay(() {
      percent = 50;
      isLoading.value = false;
    });
  }
}
