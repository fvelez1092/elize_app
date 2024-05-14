import 'package:elize/app/data/models/personal/attendance_initial_response_model.dart';
import 'package:elize/app/data/providers/personal/attendance_initial_provider.dart';
import 'package:elize/app/modules/personal/home-personal/controllers/home_personal_controller.dart';
import 'package:elize/app/modules/personal/personal-subject-dashboard/controllers/personal_subject_dashboard_controller.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PersonalAttendanceController extends GetxController {
  OverlayEntry? overlayEntry;
  final isLoading = true.obs;
  final dateSelected = DateTime.now().obs;
  // dia ya tomado la asistencia, un ejemplo para nombre de variable true o false
  final dayTaken = true.obs;
  int? idclase;
  int? idparcial;
  int? idcursoparalelo;
  final estudiantes = <Estudiante>[].obs;

  List<RxInt> estudiantesChecked = [];
  AttendanceInitialProvider aip;
  List<Map> attendance = [];
  final attendanceSelected = "0".obs;

  bool inSubject = false;

  final subjectSelected = "0".obs;

  List subjects = [
    {"id": "0", "name": "Seleccione una asignatura"},
  ];

  final curseParaleloSelected = "0".obs;
  List curseParalelo = [
    {"id": "0", "name": "Seleccione un curso y paralelo"},
  ];

  final modalityPartialSelected = "0".obs;
  List modalityPartial = [
    {"id": "0", "name": "Seleccione una modalidad - parcial"},
  ];

  late HomePersonalController controller;

  PersonalAttendanceController({required this.aip});

  @override
  void onInit() async {
    controller = Get.find<HomePersonalController>();
    idclase = Get.arguments?["idclase"];
    idparcial = Get.arguments?["idparcial"];
    idcursoparalelo = Get.arguments?["idcursoparalelo"];
    // si tengo registrado
    if (Get.isRegistered<PersonalSubjectDashboardController>()) {
      inSubject = true;
    }
    for (var element in controller.dataPartial!.cursosParalelos!) {
      curseParalelo.add({"id": element.idCursoParalelo, "name": element.cursoParalelo});
    }

    int count = 0;
    for (var element in controller.dataPartial!.parciales!) {
      modalityPartial.add({"id": element.idParcial, "name": "${element.nombre!} ${element.modalidadDetalle!}"});
      count++;
      if (element.enCurso == true) {
        modalityPartialSelected.value = count.toString();
      }
    }
    await getQualification();
    super.onInit();
  }

  List<Map<String, dynamic>> studentsChangedNote() {
    List<Map<String, dynamic>> students = [];

    // ahora guardar tambien todos los studiantes que tengan la propiedad de changeModal en true
    // for (var element in estudiantes) {
    //   if (element.changeModal) {
    //     var studentNotas = element.toNotas();
    //     students.add(studentNotas);
    //   }
    // }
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
      if (idclase == null || idparcial == null || idcursoparalelo == null) {
        showSnackBar('No se ha podido obtener la información necesaria', type: TypeSnackBar.error);
        return;
      }
      isLoading.value = true;
      estudiantes.value = [];
      estudiantesChecked.clear();
      var response = await aip.getData(
        token: dashboardController.modules.token,
        idcursoparalelo: idcursoparalelo!,
        idclase: idclase!,
        idparcial: idparcial!,
      );
      if (response.ok == true) {
        estudiantes.value = response.datos!.estudiantes!;
        attendance = response.datos!.tiposAsistencia!.map((e) => {"id": e.id, "name": e.tipo}).toList();
        attendanceSelected.value = "1";
        print(attendanceSelected.value);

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

  void onChangeCurseParalelo(String value) {
    // clean studentPick
    // studentsPick.clear();
    // find all subjects by idCursoParalelo
    var idCursoParalelo = curseParalelo[int.parse(value)]["id"];
    var listSubjects =
        controller.dataPartial!.clases!.where((element) => element.idCursoParalelo == idCursoParalelo).toList();
    subjects.clear();
    subjects.add({"id": "0", "name": "Seleccione una asignatura"});
    for (var element in listSubjects) {
      subjects.add({"id": element.idClase, "name": element.asignatura});
    }
    subjectSelected.value = "0";
    // refresh
    subjectSelected.refresh();
  }

  void removeOverlay() {
    if (overlayEntry != null) {
      overlayEntry?.remove();
      overlayEntry = null;
    }
  }

  @override
  void onClose() {
    overlayEntry?.remove();
    super.onClose();
  }
}
