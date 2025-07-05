import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/personal/attendance/daily_attendance_response_model.dart';
import 'package:elize/app/data/models/personal/attendance/initial_attendance_response_model.dart';
import 'package:elize/app/data/providers/personal/attendance/daily_attendance_provider.dart';
import 'package:elize/app/data/providers/personal/attendance/initial_attendance_provider.dart';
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
  final isLoading = false.obs;
  final dateSelected = DateTime.now().obs;
  int? idclase;
  int? idparcial;
  int? idcursoparalelo;

  var students = <InitialEstudiante>[];
  final days = <DiasHabilitados>[].obs;

  final horas = <Map<String, dynamic>>[].obs;
  final horasSelected = "0".obs;

  final studentsAtendance = <StudentAttendance>[].obs;

  final attendanceSelected = "0".obs;
  List<RxInt> estudiantesChecked = [];

  final attendance = <Map>[].obs;
  final attendanceVisible = <Map>[].obs;

  final state = true.obs;
  final textObservationController = TextEditingController();

  late DateTime? dateInitial;
  late DateTime? dateFinal;

  late HomePersonalController controller;
  InitialAttendanceProvider aip;
  DailyAttendanceProvider dap;

  PersonalAttendanceController({required this.aip, required this.dap});

  // get
  bool get createAssistence =>
      !isLoading.value && (studentsAtendance.isEmpty) && days.isNotEmpty;

  bool get showSaveAttendance =>
      !isLoading.value && studentsAtendance.isNotEmpty && days.isNotEmpty;

  @override
  void onInit() async {
    // restarle un dia a dateselected
    // dateSelected.value = dateSelected.value.subtract(const Duration(days: 1));

    // SI EL DAteSelected esta entre GlobalMemory.to.periodoSelected.inicio and GlobalMemory.to.periodoSelected.fin
    // entonces no se puede modificar la fecha

    controller = Get.find<HomePersonalController>();
    idclase = Get.arguments?["idclase"];
    idparcial = Get.arguments?["idparcial"];
    idcursoparalelo = Get.arguments?["idcursoparalelo"];
    // si tengo registrado
    if (Get.isRegistered<PersonalSubjectDashboardController>()) {
      inSubject = true;
      await getInitialData();
      if (days.isNotEmpty) {
        await getAttendanceDaily();
      }
    }
    for (var element in controller.dataPartial!.cursosParalelos!) {
      curseParalelo
          .add({"id": element.idCursoParalelo, "name": element.cursoParalelo});
    }

    int count = 0;
    for (var element in controller.dataPartial!.parciales!) {
      modalityPartial.add({
        "id": element.idParcial,
        "name": "${element.nombre!} ${element.modalidadDetalle!}",
        "idmodalidad_detalle": element.idModalidadDetalle
      });
      count++;
      if (element.enCurso == true) {
        modalityPartialSelected.value = count.toString();
      }
    }

    super.onInit();
  }

  Future<void> getInitialData() async {
    var studentAlter = studentsEditAttendance();
    if (studentAlter.isNotEmpty) {
      var response = await confirmAlert(
          text:
              "Tiene estudiantes con notas modificadas, ¿Desea refrescar igualmente?");
      if (!(response ?? false)) {
        return;
      }
    }

    final conecction = ConnectionSubscriptionController.to.status.value;
    if (conecction == ConnecctionStatus.offline) {
      showSnackBar('¡No tienes conexión a internet!',
          type: TypeSnackBar.warning);
      // refreshController.refreshCompleted();
      return;
    }
    try {
      // forzar error para que se vaya por el catch
      // throw Exception("Forzar error");
      if (!validate()) {
        showSnackBar('¡Seleccione un curso, paralelo, asignatura y modalidad!',
            type: TypeSnackBar.warning);
        return;
      }

      isLoading.value = true;
      students = [];
      estudiantesChecked.clear();

      var response = await aip.getData(
        token: dashboardController.modules.token,
        idcursoparalelo: inSubject
            ? idcursoparalelo!
            : curseParalelo[int.parse(curseParaleloSelected.value)]["id"],
        idclase: inSubject
            ? idclase!
            : subjects[int.parse(subjectSelected.value)]["id"],
        idparcial: inSubject
            ? idparcial!
            : modalityPartial[int.parse(modalityPartialSelected.value)]["id"],
      );
      if (response.ok == true) {
        students = response.datos!.estudiantes!;

        attendance.value = response.datos!.tiposAsistencia!
            .map((e) => {
                  "id": e.id,
                  "name": e.tipo,
                  "color": e.color,
                  "visible": e.visible
                })
            .toList();
        attendanceVisible.value =
            attendance.where((element) => element["visible"] == true).toList();
        attendanceSelected.value = "0";
        days.value = response.datos!.diasHabilitados!;
        dateInitial = response.datos!.fechasParcial!.fechaInicio!;
        dateFinal = response.datos!.fechasParcial!.fechaFin!;
        if (dateSelected.value.isAfter(dateFinal ?? DateTime.now())) {
          dateSelected.value = dateFinal ?? DateTime.now();
        }
        if (dateSelected.value.isBefore(
            dateInitial ?? DateTime.now().subtract(const Duration(days: 1)))) {
          dateSelected.value =
              dateFinal ?? DateTime.now().subtract(const Duration(days: 1));
        }

        if (days.isNotEmpty) {
          List<int> daysNumero = days.map((e) => e.numeroDia!).toList();
          while (!daysNumero.contains(dateSelected.value.weekday)) {
            // agregar un dia a la fecha
            dateSelected.value =
                dateSelected.value.subtract(const Duration(days: 1));
          }

          horas.value = days
              .firstWhere(
                  (element) => element.numeroDia == dateSelected.value.weekday)
              .horasToJson();
          horasSelected.value = horas.indexOf(horas.first).toString();
        } else {
          showSnackBar("No hay días habilitados", type: TypeSnackBar.warning);
        }

        // poner en la lista de estudiantesChecked a true directamente
        estudiantesChecked = students.map((e) => 1.obs).toList();
      } else {
        if (response.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: response.observacion);
        } else {
          showSnackBar(response.observacion ?? "Sin observacion",
              type: TypeSnackBar.warning);
        }
      }
    } catch (e, s) {
      if (kDebugMode) print(e);
      // await 1.delay();
      showSnackBar(unexpectedError, type: TypeSnackBar.error);
      saveError(
          action: "get",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "getInitialData asistencia",
          token: dashboardController.modules.token);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> getAttendanceDaily() async {
    // en este punto ya deberia tener los days, initialStudents y attendance
    // y tambien tengo que tener una fecha seleccionada
    // por lo tanto puedo llamar a la funcion de getAttendanceDaily del provider
    try {
      removeOverlay();
      final conecction = ConnectionSubscriptionController.to.status.value;
      if (conecction == ConnecctionStatus.offline) {
        showSnackBar('¡No tienes conexión a internet!',
            type: TypeSnackBar.warning);
        // refreshController.refreshCompleted();
        return;
      }
      if (!validate()) {
        return;
      }
      isLoading.value = true;
      final response = await dap.getData(
        token: dashboardController.modules.token,
        idcursoparalelo: inSubject
            ? idcursoparalelo!
            : curseParalelo[int.parse(curseParaleloSelected.value)]["id"],
        idclase: inSubject
            ? idclase!
            : subjects[int.parse(subjectSelected.value)]["id"],
        idparcial: inSubject
            ? idparcial!
            : modalityPartial[int.parse(modalityPartialSelected.value)]["id"],
        idHora: horas[int.parse(horasSelected.value)]["id"],
        fecha: dateSelected.value.toIso8601String().split("T")[0],
      );
      if (response.ok == true) {
        studentsAtendance.value = response.datos?.estudiantes ?? [];
        state.value = response.datos?.estado ?? false;
        textObservationController.text = response.datos?.observacion ?? "";
        for (var element in studentsAtendance) {
          element.nombre = students
                  .firstWhere((e) => e.idmatricula == element.idmatricula)
                  .estudiante ??
              "sin nombre";
        }
      } else {
        if (response.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: response.observacion);
        } else {
          showSnackBar(response.observacion ?? "Sin observacion",
              type: TypeSnackBar.warning);
        }
      }
    } catch (e, s) {
      if (kDebugMode) print(e);
      showSnackBar(unexpectedError, type: TypeSnackBar.error);
      saveError(
          action: "get",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "getAttendanceDaily asistencia",
          token: dashboardController.modules.token);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> createAttendance(
      {required String observation, required bool state}) async {
    try {
      final conecction = ConnectionSubscriptionController.to.status.value;
      if (conecction == ConnecctionStatus.offline) {
        showSnackBar('¡No tienes conexión a internet!',
            type: TypeSnackBar.warning);
        // refreshController.refreshCompleted();
        return;
      }
      isLoading.value = true;
      var response = await dap.createAttendance(
        token: dashboardController.modules.token,
        idcursoparalelo: inSubject
            ? idcursoparalelo!
            : curseParalelo[int.parse(curseParaleloSelected.value)]["id"],
        idclase: inSubject
            ? idclase!
            : subjects[int.parse(subjectSelected.value)]["id"],
        idparcial: inSubject
            ? idparcial!
            : modalityPartial[int.parse(modalityPartialSelected.value)]["id"],
        idmodalidaddetalle: inSubject
            ? Get.find<PersonalSubjectDashboardController>()
                .partialSelected
                .idModalidadDetalle
            : modalityPartial[int.parse(modalityPartialSelected.value)]
                ["idmodalidad_detalle"],
        clase: inSubject
            ? Get.find<PersonalSubjectDashboardController>().subject.asignatura
            : subjects[int.parse(subjectSelected.value)]["name"],
        fecha: dateSelected.value.toIso8601String().split("T")[0],
        idtypeattendance: attendanceVisible[int.parse(attendanceSelected.value)]
            ["id"],
        state: state,
        observation: observation,
      );
      if (response.ok == true) {
        showSnackBar(
            response.observacion ?? "¡Asistencia creada correctamente!",
            type: TypeSnackBar.success);
        studentsAtendance.value = response.datos?.estudiantes ?? [];
      } else {
        if (response.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: response.observacion);
        } else {
          showSnackBar(response.observacion ?? "Sin observacion",
              type: TypeSnackBar.warning);
        }
      }
    } catch (e, s) {
      if (kDebugMode) print(e);
      showSnackBar(unexpectedError, type: TypeSnackBar.error);
      saveError(
          action: "post",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "createAttendance asistencia",
          token: dashboardController.modules.token);
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> saveAttendance({
    bool deleteA = false,
    bool edit = false,
  }) async {
    try {
      final conecction = ConnectionSubscriptionController.to.status.value;
      if (conecction == ConnecctionStatus.offline) {
        showSnackBar('¡No tienes conexión a internet!',
            type: TypeSnackBar.warning);
        // refreshController.refreshCompleted();
        return false;
      }
      var students = studentsEditAttendance(all: deleteA);
      if (students.isEmpty && !edit) {
        showSnackBar('No hay estudiantes con asistencia modificada',
            type: TypeSnackBar.warning);
        return false;
      }
      isLoading.value = true;
      final response = await dap.updateAttendance(
        deleteA: deleteA,
        asistencias: students,
        token: dashboardController.modules.token,
        clase: inSubject
            ? Get.find<PersonalSubjectDashboardController>().subject.asignatura
            : subjects[int.parse(subjectSelected.value)]["name"],
        idclase: inSubject
            ? idclase!
            : subjects[int.parse(subjectSelected.value)]["id"],
        idcursoparalelo: inSubject
            ? idcursoparalelo!
            : curseParalelo[int.parse(curseParaleloSelected.value)]["id"],
        idparcial: inSubject
            ? idparcial!
            : modalityPartial[int.parse(modalityPartialSelected.value)]["id"],
        idmodalidaddetalle: inSubject
            ? Get.find<PersonalSubjectDashboardController>()
                .partialSelected
                .idModalidadDetalle
            : modalityPartial[int.parse(modalityPartialSelected.value)]
                ["idmodalidad_detalle"],
        estado: state.value,
        observacion: textObservationController.text,
        idAttendance: studentsAtendance.first.idasistencia,
        idHora: horas[int.parse(horasSelected.value)]["id"],
        idDia: days
            .firstWhere(
                (element) => element.numeroDia == dateSelected.value.weekday)
            .idDia,
      );
      if (response.ok == true) {
        showSnackBar(
            response.observacion ?? "¡Asistencia actualizada correctamente!",
            type: TypeSnackBar.success);
        if (deleteA) {
          studentsAtendance.value = [];
          textObservationController.text = "";
          state.value = true;
        }
        attendanceSelected.value = "0";
        reseteoStudentAttendanceSelected();
        return true;
        // studentsAtendance.value = response.datos ?? [];
      } else {
        if (response.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: response.observacion);
        } else {
          showSnackBar(response.observacion ?? "Sin observacion",
              type: TypeSnackBar.warning);
        }
        return false;
      }
    } catch (e, s) {
      if (kDebugMode) print(e);
      showSnackBar(unexpectedError, type: TypeSnackBar.error);
      saveError(
          action: deleteA ? "delete" : "put",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "saveAttendance asistencia",
          token: dashboardController.modules.token);
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  void changeDay(DateTime newDate) {
    // tengo que ver el dia de la semana de esa fecha
    if (kDebugMode) {
      print(newDate.weekday);
    }

    horas.value = days
        .firstWhere((element) => element.numeroDia == newDate.weekday)
        .horasToJson();
    horasSelected.value = "0";
    if (kDebugMode) {
      print(horasSelected.value);
    }
  }

  void reseteoStudentAttendanceSelected() {
    for (var element in studentsAtendance) {
      element.idtipoAsistencia = element.idtipoAsistenciaSelected;
    }
  }

  List<Map<String, dynamic>> studentsEditAttendance({bool all = false}) {
    List<Map<String, dynamic>> students = [];

    // ahora guardar tambien todos los studiantes que tengan la propiedad de changeModal en true
    for (var element in studentsAtendance) {
      if (all || element.idtipoAsistencia != element.idtipoAsistenciaSelected) {
        var studentNotas = element.toJson(
          fecha: dateSelected.value,
        );
        students.add(studentNotas);
      }
    }
    return students;
  }

  bool validate() {
    if (inSubject == false) {
      return curseParaleloSelected.value != "0" &&
          subjectSelected.value != "0" &&
          modalityPartialSelected.value != "0";
    }
    return true;
  }

  void onChangeHour(String value) {
    // llamar a la funcion de getAttendanceDaily
    horasSelected.value = value;
    getAttendanceDaily();
  }

  void onChangeCurseParalelo(String value) {
    // clean studentPick
    // studentsPick.clear();
    // find all subjects by idCursoParalelo
    var idCursoParalelo = curseParalelo[int.parse(value)]["id"];
    // idCursoParalelo = int.parse(idCursoParalelo);
    var listSubjects = controller.dataPartial!.clases!
        .where((element) => element.idCursoParalelo == idCursoParalelo)
        .toList();
    subjects.clear();
    subjects.add({"id": "0", "name": "Seleccione una asignatura"});
    for (var element in listSubjects) {
      subjects.add({"id": element.idClase, "name": element.asignatura});
    }
    subjectSelected.value = "0";
    // refresh
    subjectSelected.refresh();
  }

  void onchangeSubject(String value) async {
    // llamar a la funcion de getQualification
    if (value != "0") {
      idclase = int.parse(value);
      await getInitialData();
      getAttendanceDaily();
    }
  }

  void removeOverlay() {
    if (overlayEntry != null) {
      overlayEntry?.remove();
      overlayEntry = null;
    }
  }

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

  @override
  void onClose() {
    overlayEntry?.remove();
    super.onClose();
  }
}
