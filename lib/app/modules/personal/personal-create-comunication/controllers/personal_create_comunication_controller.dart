import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PersonalCreateComunicationController extends GetxController {
  final isLoading = false.obs;
  final isProgramated = false.obs;
  final isDraft = false.obs;

  DateTime? dateProgramatedSelected;
  TimeOfDay? timeProgramatedSelected;

  Future<void> createComunication() async {
    isLoading.value = true;
    await 1.5.delay();
    isLoading.value = false;
  }

  final typeComSelected = "0".obs;
  List curseParalelo = [
    {"id": "0", "name": "Tipo de comunicación *"},
  ];

  @override
  void onInit() {
    // PersonalComunicationController pcc = Get.find();

    super.onInit();
  }
}
