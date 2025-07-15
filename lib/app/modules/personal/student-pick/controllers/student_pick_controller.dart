import 'package:flutter/material.dart';
import 'package:get/get.dart';

class StudentPickController extends GetxController {
  final isLoading = false.obs;
  final studentsView = [].obs;
  final allStudents = false.obs;

  bool? searchMultiple;
  bool? isRepresentative; // Nuevo campo para identificar si es representante
  late TextEditingController searchController;

  late RxList students;
  late String? title;

  @override
  void onInit() {
    // print("on init");

    students = Get.arguments;
    // ignore: invalid_use_of_protected_member
    studentsView.value = students.value;
    title = Get.parameters["title"];

    String? sm = Get.parameters["searchMultiple"];
    String? isRep = Get.parameters["isRepresentative"];

    if (sm != null && sm == "1") {
      searchMultiple = true;
      searchController = TextEditingController();
    }

    // Identificar si es representante para limitar selección
    isRepresentative = isRep != null && isRep == "1";

    super.onInit();
  }

  void onSelectAllStudents(bool value) {
    // Si es representante, no permitir seleccionar todos
    if (isRepresentative == true) return;

    allStudents.value = value;

    // seleccionar todos los estudiantes
    for (var element in studentsView) {
      element.selected.value = value;
    }
  }

  /// Maneja la selección de un elemento individual
  /// Para representantes, solo permite una selección a la vez
  void onItemSelected(dynamic item) {
    if (isRepresentative == true) {
      // Si es representante, deseleccionar todos los demás primero
      for (var element in studentsView) {
        if (element != item) {
          element.selected.value = false;
        }
      }
    }
    // Alternar el estado del elemento seleccionado
    item.selected.value = !item.selected.value;
  }

  void onSearchChanged() {
    // if (_debounce?.isActive ?? false) _debounce!.cancel();
    // _debounce = Timer(const Duration(milliseconds: 1000), () {
    // Hacer la petición de búsqueda aquí
    // fetchActiveTask(isFirst: true, search: true);
    isLoading.value = true;
    if (searchController.text.isEmpty) {
      studentsView.value = students;
      isLoading.value = false;
      return;
    }
    studentsView.value = students.where((element) {
      return element.nombre!
              .toLowerCase()
              .contains(searchController.text.toLowerCase()) ||
          (element.cursoParalelo ?? '')
              .toLowerCase()
              .contains(searchController.text.toLowerCase()) ||
          (element.cargo ?? '')
              .toLowerCase()
              .contains(searchController.text.toLowerCase());
    }).toList();
    isLoading.value = false;
    // });
  }

  void clearSearch() {
    searchController.clear();

    // clear focus and close keyboard
    isLoading.value = true;
    Get.focusScope!.unfocus();
    studentsView.value = students;
    isLoading.value = false;
  }
}
