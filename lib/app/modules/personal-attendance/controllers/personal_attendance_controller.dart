import 'package:elize/app/data/models/personal/qualification_response_model.dart';
import 'package:elize/app/data/providers/personal/qualification_provider.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PersonalAttendanceController extends GetxController {
  OverlayEntry? overlayEntry;
  final isLoading = false.obs;
  final dateSelected = DateTime.now().obs;
  // dia ya tomado la asistencia, un ejemplo para nombre de variable true o false
  final dayTaken = true.obs;
  late int idclase;
  late int idparcial;
  late int idcursoparalelo;
  final estudiantes = <Estudiante>[].obs;
  List<RxInt> estudiantesChecked = [];
  QualificationProvider qp;
  List<Map> attendance = [
    {"id": "1", "name": "Asistió"},
    {"id": "2", "name": "No asistió"},
    {"id": "3", "name": "Tardanza"},
  ];
  final attendanceSelected = "1".obs;

  PersonalAttendanceController({required this.qp});

  @override
  void onInit() async {
    super.onInit();
    idclase = Get.arguments["idclase"];
    idparcial = Get.arguments["idparcial"];
    idcursoparalelo = Get.arguments["idcursoparalelo"];
    await getQualification();
  }

  List<Map<String, dynamic>> studentsChangedNote() {
    List<Map<String, dynamic>> students = [];

    // ahora guardar tambien todos los studiantes que tengan la propiedad de changeModal en true
    for (var element in estudiantes) {
      if (element.changeModal) {
        var studentNotas = element.toNotas();
        students.add(studentNotas);
      }
    }
    return students;
  }

  Future<void> getQualification() async {
    var studentAlter = studentsChangedNote();
    if (studentAlter.isNotEmpty) {
      var response = await confirmAlert(text: "Tiene estudiantes con notas modificadas, ¿Desea refrescar igualmente?");
      if (!(response ?? false)) {
        return;
      }
    }

    final conecction = ConnectionSubscriptionController.to.status.value;
    if (conecction == ConnecctionStatus.offline) {
      showSnackBar('¡No tienes conexión a internet!', type: TypeSnackBar.warning);
      // refreshController.refreshCompleted();
      return;
    }
    try {
      isLoading.value = true;
      estudiantes.value = [];
      estudiantesChecked.clear();
      var response = await qp.getData(
        token: dashboardController.modules.token,
        idcursoparalelo: idcursoparalelo,
        idactividad: 123241,
      );
      if (response.ok == true) {
        estudiantes.value = response.datos!.estudiantes!;

        // poner en la lista de estudiantesChecked a true directamente
        estudiantesChecked = estudiantes.map((e) => 1.obs).toList();
      } else {
        showSnackBar(response.observacion!, type: TypeSnackBar.error);
      }
    } catch (e) {
      if (kDebugMode) print(e);
      showSnackBar(unexpectedError, type: TypeSnackBar.error);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> saveAttendance() async {
    try {
      final conecction = ConnectionSubscriptionController.to.status.value;
      if (conecction == ConnecctionStatus.offline) {
        showSnackBar('¡No tienes conexión a internet!', type: TypeSnackBar.warning);
        // refreshController.refreshCompleted();
        return;
      }
      var students = studentsChangedNote();
      if (students.isEmpty) {
        showSnackBar('No hay estudiantes con asistencia modificada', type: TypeSnackBar.warning);
        return;
      }
    } catch (e) {}
  }

  @override
  void onClose() {
    overlayEntry?.remove();
    super.onClose();
  }
}
