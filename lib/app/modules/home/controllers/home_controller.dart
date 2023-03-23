import 'package:elize_app/app/modules/comunications/controllers/comunications_controller.dart';
import 'package:get/get.dart';

import 'package:elize_app/app/data/providers/modules_provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class HomeController extends GetxController {
  ModulesProvider modulesProvider;
  final refreshController = RefreshController(initialRefresh: false);

  HomeController({required this.modulesProvider});

  Future<void> onRefreshData() async {
    await Get.find<ComunicationsController>().fetchDontReadComunications();
    refreshController.refreshCompleted();
  }
}
