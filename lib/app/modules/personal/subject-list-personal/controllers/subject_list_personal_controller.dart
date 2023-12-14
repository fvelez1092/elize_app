import 'package:elize/app/data/models/personal/partial_curse_response_model.dart';
import 'package:elize/app/modules/personal/home-personal/controllers/home_personal_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SubjectListPersonalController extends GetxController {
  final idCursoparalelo = Get.arguments;
  late final CursoParalelo cursoParalelo;
  TextEditingController searchController = TextEditingController();
  late List<Clase> clasesView;



  @override
  void onInit() {
    var homaController = Get.find<HomePersonalController>();
    cursoParalelo = homaController.dataPartial!.cursosParalelos!
        .firstWhere((element) => element.idCursoParalelo == idCursoparalelo);
    clasesView = homaController.dataPartial!.clases!
        .where((element) => element.idCursoParalelo == idCursoparalelo)
        .toList()
        ;
    super.onInit();
  }
}
