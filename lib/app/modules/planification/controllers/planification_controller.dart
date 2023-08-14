import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PlanificationController extends GetxController {
  final planifications = [].obs;

  final searchController2 = TextEditingController();
  Timer? _debounce2;

  final isLoading = false.obs;

  @override
  void onInit() {
    planifications.value = [1, 2, 3, 4, 5];
    super.onInit();
  }

  Future fetchPlanifications({
    bool isFirst = false,
    bool search = false,
  }) async {
    planifications.value = [1, 2, 3, 4, 5, 6, 7];
  }

  void onSearchChanged2() {
    if (_debounce2?.isActive ?? false) _debounce2!.cancel();
    _debounce2 = Timer(const Duration(milliseconds: 1000), () {
      // Hacer la petición de búsqueda aquí
      fetchPlanifications(isFirst: true, search: true);
    });
  }

  void clearSearch2() {
    searchController2.clear();

    // clear focus and close keyboard
    Get.focusScope!.unfocus();
    fetchPlanifications(isFirst: true);
  }

  // @override
  // void onReady() {
  //   super.onReady();
  // }
}
