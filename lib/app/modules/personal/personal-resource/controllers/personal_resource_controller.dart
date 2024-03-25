import 'package:elize/app/data/models/representative/resource_response_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PersonalResourceController extends GetxController {
  final isLoading = false.obs;
  final searchController = TextEditingController();
  final listResources = <Resource>[].obs;
  final listResourcesView = <Resource>[].obs;
  
    void onSearchChanged() {
    // if (_debounce?.isActive ?? false) _debounce!.cancel();
    // _debounce = Timer(const Duration(milliseconds: 1000), () {
      // Hacer la petición de búsqueda aquí
      // fetchActiveTask(isFirst: true, search: true);
      isLoading.value = true;
      if (searchController.text.isEmpty) {
        listResourcesView.value = listResources;
        isLoading.value = false;
        return;
      }
      listResourcesView.value = listResources.where((element) {
        return element.nombre.toLowerCase().contains(searchController.text.toLowerCase());
      }).toList();
      isLoading.value = false;
    // });
  }

  void clearSearch() {
    searchController.clear();

    // clear focus and close keyboard
    isLoading.value = true;
    Get.focusScope!.unfocus();
    listResourcesView.value = listResources;
    isLoading.value = false;
  }
  Future<void> getData() async {
    try {
      isLoading.value = true;
      2.delay(() {
        // Do something
      });
    } catch (e) {
      // //print(e);
    } finally {
      isLoading.value = false;
    }
  }
}
