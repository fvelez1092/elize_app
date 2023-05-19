import 'dart:convert';

import 'package:elize/app/data/models/collecting_response_model.dart';
import 'package:elize/app/data/providers/collecting_provider.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class CollectingController extends GetxController {
  final isLoading = false.obs;
  DataCollecting? data;
  final refreshController = RefreshController(initialRefresh: false);
  final pays = <int,double>{}.obs;

  CollectingProvider cp;

  CollectingController({required this.cp});

  @override
  void onInit() async {
    super.onInit();
    await fetchProducts(isFirst: true);
  }

  Future<void> fetchProducts({bool isFirst = false}) async {
    try {
      if (refreshController.isRefresh || isFirst) {
        isLoading.value = true;
        // data = null;
      }
      pays.clear();
      var response = await cp.getProducts(
        idPersonaEstudiante:
            dashboardController.representativeSelected.idpersonaEstudiante,
        token: dashboardController.modules.token,
      );
      // sort by date desc
      if (response.ok) {
        data = response.datos![0];
      }
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      if (!isFirst) {
        showSnackBar(dontEthernet, type: TypeSnackBar.warning);
      }
    }
    isLoading.value = false;
    refreshController.refreshCompleted();
    refreshController.loadComplete();
  }
}
