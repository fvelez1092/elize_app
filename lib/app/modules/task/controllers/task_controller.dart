import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TaskController extends GetxController {
  final searchController = TextEditingController();
  final isLoading = false.obs;
  @override
  void onInit() {
    super.onInit();
  }

  void onSearchChanged() {
    // Hacer la petición de búsqueda aquí
    // fetchComunications(isFirst: true, search: true);
  }

  void clearSearch() {
    searchController.clear();

    // clear focus and close keyboard
    Get.focusScope!.unfocus();

    // fetchComunications(isFirst: true);
  }
}
