import 'dart:io';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/helper.dart'; // TODO: reemplazar el logout
import 'package:elize/app/data/models/personal/activity_response_model.dart';
import 'package:elize/app/data/models/personal/student_pick_response_model.dart';
import 'package:elize/app/data/models/global/my_files.dart';
import 'package:elize/app/data/providers/personal/activity_provider.dart';
import 'package:elize/app/data/providers/personal/student_pick_personal_provider.dart';
import 'package:elize/app/helpers/api_constants.dart';
import 'package:elize/app/helpers/logger_profile.dart';
import 'package:elize/app/modules/personal/home-personal/controllers/home_personal_controller.dart';
import 'package:elize/app/modules/personal/personal-activity/controllers/personal_activity_controller.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

final logger = getLogger('CreateActivityController');

class CreateActivityController extends GetxController {
  ActivityProvider ap;
  StudentPickPersonalProvider sppp;
  Activity? edit;
  // form key
  final formKey = GlobalKey<FormState>();
  final maxFileSize = ApiConfig.maxFileSize;

  CreateActivityController({required this.ap, required this.sppp});
  final isLoading = false.obs;

  final studenPickLoading = false.obs;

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

  final parameterCalificationSelected = "0".obs;
  List parameterCalification = [
    {"id": "0", "name": "Seleccione un parámetro de calificación"},
  ];

  final modeCalificationSelected = "0".obs;
  List modeCalification = [];

  final studentSelected = "0".obs;
  List students = [
    {"id": "1", "name": "Actividades para todos los estudiantes"},
    {"id": "2", "name": "Actividades para estudiantes específicos"},
  ];

  RxList<StudentPick> studentsPick = <StudentPick>[].obs;

  final showVirtualCalendar = true.obs;
  final sendComunication = true.obs;
  final setDeadline = false.obs;

  final isCalificable = true.obs;
  final showCalicationCalendar = true.obs;
  final canUploadFiles = true.obs;
  final canUploadComment = true.obs;
  final state = true.obs;

  late HomePersonalController controller;
  bool inSubject = false;

  PersonalActivityController? activityController;

  // on init
  @override
  void onInit() {
    controller = Get.find<HomePersonalController>();
    edit = Get.arguments;
    for (var element in controller.dataPartial!.cursosParalelos!) {
      curseParalelo
          .add({"id": element.idCursoParalelo, "name": element.cursoParalelo});
    }
    for (var element in controller.dataPartial!.parametrosCalificacion!) {
      parameterCalification
          .add({"id": element.idParametroCalificacion, "name": element.nombre});
    }
    for (var element in controller.dataPartial!.modoCalificacion!) {
      modeCalification.add({"id": element.idModo, "name": element.nombre});
    }
    int count = 0;
    for (var element in controller.dataPartial!.parciales!) {
      modalityPartial.add({
        "id": element.idParcial,
        "name": "${element.nombre!} ${element.modalidadDetalle!}"
      });
      count++;
      if (element.enCurso == true) {
        modalityPartialSelected.value = count.toString();
      }
    }

    if (Get.isRegistered<PersonalActivityController>()) {
      activityController = Get.find<PersonalActivityController>();
      inSubject = true;
      modeCalificationSelected.value =
          // al indice donde el id es igual a 1
          modeCalification
              .indexWhere((element) => element["id"] == 1)
              .toString();
    }
    if (edit != null) {
      curseParaleloSelected.value = curseParalelo
          .indexWhere((element) => element["id"] == edit!.idcursoparalelo)
          .toString();
      parameterCalificationSelected.value = parameterCalification
          .indexWhere(
              (element) => element["id"] == edit!.idparametroCalificacion)
          .toString();
      modeCalificationSelected.value = modeCalification
          .indexWhere((element) => element["id"] == edit!.idmodoCalificacion)
          .toString();
      modalityPartialSelected.value = modalityPartial
          .indexWhere((element) => element["id"] == edit!.idparcial)
          .toString();
      onChangeCurseParalelo(curseParaleloSelected.value);
      subjectSelected.value = subjects
          .indexWhere((element) => element["id"] == edit!.idclase)
          .toString();
      nameActivitie.text = edit!.nombre!;
      instructions.value = edit!.instrucciones ?? "";
      dateActivitieSelected = edit!.fechaEntrega;
      timeActivitieSelected = edit!.fechaEntrega == null
          ? null
          : TimeOfDay.fromDateTime(edit!.fechaEntrega!);
      if (edit!.fechaEntrega != null) {
        fechaActivitie.value =
            "${mapDays[edit!.fechaEntrega!.weekday]!.toLowerCase()} ${edit!.fechaEntrega!.day} de ${mapMonths[edit!.fechaEntrega!.month]} del ${edit!.fechaEntrega!.year}, ${DateFormat("HH:mm:ss").format(edit!.fechaEntrega!)}";
      }

      dateProgramatedSelected = edit!.fechaProgramacion;
      timeProgramatedSelected =
          dateActivitieSelected == null || edit!.fechaProgramacion == null
              ? null
              : TimeOfDay.fromDateTime(dateProgramatedSelected!);
      showVirtualCalendar.value = edit!.mostrarAgenda ?? false;
      sendComunication.value = edit!.comunicar ?? false;
      setDeadline.value = edit!.entregar;
      studentSelected.value = edit!.estudiantes == null
          ? "0"
          : edit!.estudiantes!.isEmpty
              ? "0"
              : "1";
      studentsPick.value =
          edit!.estudiantes == null && edit!.estudiantes!.isEmpty
              ? []
              : edit!.estudiantes!
                  .map((e) => StudentPick(
                      id: e.id!, nombre: e.estudiante!, selected: true.obs))
                  .toList();
      isCalificable.value = edit!.calificable;
      showCalicationCalendar.value = edit!.mostrarCalificacion ?? false;
      canUploadFiles.value = edit!.archivos;
      canUploadComment.value = edit!.comentarios;
      filesOldView.value = edit!.instruccionesArchivo != null
          ? [edit!.instruccionesArchivo!]
          : [];
      filesOld = edit!.instruccionesArchivo != null
          ? [edit!.instruccionesArchivo!]
          : [];
      totalWeightOld = edit!.instruccionesArchivo != null
          ? edit!.instruccionesArchivo!.size
          : 0;
      isProgramated.value = edit!.programar;
      state.value = edit!.estado ?? false;
    }
    ap.onInit();
    sppp.onInit();

    super.onInit();
  }

  Future pickStudents() async {
    var idCursoParalelo =
        curseParalelo[int.parse(curseParaleloSelected.value)]["id"];
    // validate idCursoParalelo
    if (idCursoParalelo == "0" && !inSubject) {
      showSnackBar("Seleccione un curso-paralelo", type: TypeSnackBar.warning);
      return;
    }
    if (studentsPick.isNotEmpty) {
      return Get.toNamed(
        Routes.personalStudentPick,
        arguments: studentsPick,
      );
    }
    try {
      studenPickLoading.value = true;
      var idPeriodo = GlobalMemory.to.periodSelected.idperiodo;
      var token = dashboardController.modules.token;
      var response = await sppp.getEstudents(
        idperiodo: idPeriodo,
        idcursoparalelo: inSubject
            ? activityController!.subject.idCursoParalelo!
            : idCursoParalelo,
        token: token,
      );
      if (response.ok) {
        studentsPick.value = response.datos;
        Get.toNamed(
          Routes.personalStudentPick,
          arguments: studentsPick,
        );
      } else {
        if (response.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: response.observacion);
        } else {
          showSnackBar(response.observacion ?? unexpectedError,
              type: TypeSnackBar.warning);
        }
      }
    } catch (e, s) {
      logger.e(e);
      showSnackBar(unexpectedError, type: TypeSnackBar.error);
      saveError(
          action: "get",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso:
              "pickStudents, traer los estudiantes al momento de seleccionar estudiantes",
          token: dashboardController.modules.token);
    } finally {
      studenPickLoading.value = false;
    }
  }

  Future<void> createActivitie() async {
    // if (!validate()) return;
    // validate form
    if (!formKey.currentState!.validate()) {
      // poner el focus en el primer campo con error
      // obtener los controladores del formulario

      return;
    }
    if ((totalWeight + totalWeightOld) > maxFileSize) {
      return showModal(
          "Error",
          "has superado el peso máximo permitido de ${maxFileSize / 1024 / 1024} MB. "
              "Elimina algunos archivos por favor.");
    }
    try {
      Get.focusScope!.unfocus();
      await EasyLoading.show(
        dismissOnTap: false,
        status: 'Cargando...',
        maskType: EasyLoadingMaskType.black,
      );
      isLoading.value = true;
      var idCursoParalelo = inSubject
          ? activityController!.subject.idCursoParalelo!
          : curseParalelo[int.parse(curseParaleloSelected.value)]["id"];
      var idClase = inSubject
          ? activityController!.subject.idClase!
          : subjects[int.parse(subjectSelected.value)]["id"];
      var idParcial = inSubject
          ? activityController!.partialSelected.idParcial!
          : modalityPartial[int.parse(modalityPartialSelected.value)]["id"];
      var idParametroCalificacion =
          parameterCalification[int.parse(parameterCalificationSelected.value)]
              ["id"];
      var idModo =
          modeCalification[int.parse(modeCalificationSelected.value)]["id"];
      var showCalendar = showVirtualCalendar.value;
      var sendComunication = this.sendComunication.value;
      var setDeadline = this.setDeadline.value;
      var isCalificable = this.isCalificable.value;
      var nameActivitie = this.nameActivitie.text;
      var file = files.isNotEmpty ? files[0] : null;
      var instructions = this.instructions.value;
      var showCalicationCalendar = this.showCalicationCalendar.value;
      var canUploadFiles = this.canUploadFiles.value;
      var canUploadComment = this.canUploadComment.value;
      var programatedDate = dateProgramatedSelected;

      var response = await ap.createActivitie(
        id: edit?.id,
        estado: state.value,
        filesOld: filesOld,
        idParcial: idParcial,
        modalidad: modalityPartial[int.parse(modalityPartialSelected.value)]
            ["name"],
        idClase: idClase,
        clase: inSubject
            ? activityController!.subject.asignatura!
            : subjects[int.parse(subjectSelected.value)]["name"],
        idCursoParalelo: idCursoParalelo,
        curso: inSubject
            ?
            // find in curseParalelo el map que tengo el idCursoParalelo
            curseParalelo.firstWhere((element) =>
                element["id"] ==
                activityController!.subject.idCursoParalelo!)["name"]
            :
            // activityController!.subject.idCursoParalelo!:
            curseParalelo[int.parse(curseParaleloSelected.value)]["name"],
        idParametroCalificacion: idParametroCalificacion,
        parametro: parameterCalification[
            int.parse(parameterCalificationSelected.value)]["name"],
        idModoCalificacion: isCalificable ? idModo : null,
        mostrarAgenda: showCalendar,
        enviarComunicacion: !showCalendar ? false : sendComunication,
        establecerFechaEntrega: !showCalendar ? false : setDeadline,
        fechaEntrega: !showCalendar
            ? null
            :
            // dateActivitieSelected?.toIso8601String(),
            // unir fecha y hora
            dateActivitieSelected == null || timeActivitieSelected == null
                ? null
                : DateTime(
                    dateActivitieSelected!.year,
                    dateActivitieSelected!.month,
                    dateActivitieSelected!.day,
                    timeActivitieSelected!.hour,
                    timeActivitieSelected!.minute,
                  ).toIso8601String(),
        nombreActividad: nameActivitie,
        archivoInstruccion: file,
        instruccionesActividad: instructions,
        calificar: isCalificable,
        mostrarCalificacion: !showCalendar ? false : showCalicationCalendar,
        archivos: !showCalendar ? false : canUploadFiles,
        comentarios: !showCalendar ? false : canUploadComment,
        programar: programatedDate == null ? false : true,
        fechaProgramacion:
            // programatedDate?.toIso8601String(),
            // unir fecha y hora
            programatedDate == null || timeProgramatedSelected == null
                ? null
                : DateTime(
                    programatedDate.year,
                    programatedDate.month,
                    programatedDate.day,
                    timeProgramatedSelected!.hour,
                    timeProgramatedSelected!.minute,
                  ).toIso8601String(),
        idEstudiantes: studentSelected.value == "0"
            ? null
            : studentsPick
                .where((element) => element.selected.value)
                .map((e) => e.id)
                .toList()
                .join(","), // idEstudiantes
        comunicado: edit?.comunicado,
        idPeriodo: GlobalMemory.to.periodSelected.idperiodo,
        idInstitucion: GlobalMemory.to.institution.idinstitucion,
        token: dashboardController.modules.token,
      );
      if (response.ok ?? false) {
        Get.back();
        if (Get.isRegistered<PersonalActivityController>()) {
          Get.find<PersonalActivityController>().getData();
        }
        showSnackBar(
            response.observacion ??
                "Actividad ${edit != null ? "modificada" : "creada"} correctamente",
            type: TypeSnackBar.success);
      } else {
        if (response.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: response.observacion ?? dontCandoIt);
        } else {
          showSnackBar(
              response.observacion ??
                  "Error al ${edit != null ? "modificar" : "crear"} la actividad",
              type: TypeSnackBar.warning);
        }
      }
      // }
    } catch (e, s) {
      logger.e(e);
      showSnackBar(unexpectedError, type: TypeSnackBar.error);
      saveError(
          action: edit?.id != null ? "put" : "post",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "createActivitie activity personal ",
          token: dashboardController.modules.token);
    }
    isLoading.value = false;
    await EasyLoading.dismiss();
  }

  bool validate() {
    if (!inSubject) {
      if (subjectSelected.value == "0") {
        showModal("Error", "Seleccione una asignatura");
        return false;
      }
      if (curseParaleloSelected.value == "0") {
        showModal("Error", "Seleccione un curso y paralelo");
        return false;
      }
      if (modalityPartialSelected.value == "0") {
        showModal("Error", "Seleccione una modalidad - parcial");
        return false;
      }
    }
    if (parameterCalificationSelected.value == "0") {
      showModal("Error", "Seleccione un parámetro de calificación");
      return false;
    }

    if (nameActivitie.text.isEmpty) {
      showModal("Error", "Ingrese un nombre para la actividad");
      return false;
    }

    if (setDeadline.value) {
      if (dateActivitieSelected == null) {
        showModal("Error", "Ingrese una fecha para la actividad");
        return false;
      }
    }
    if (isCalificable.value) {
      if (modeCalificationSelected.value == "0") {
        showModal("Error", "Seleccione un modo de calificación");
        return false;
      }
    }

    return true;
  }

  int totalWeight = 0;
  int totalWeightOld = 0;
  RxList<File> files = <File>[].obs;
  RxList<MyFiles> filesOldView = <MyFiles>[].obs;
  List<MyFiles> filesOld = <MyFiles>[];

  void pickFilesAction({List<PlatformFile>? result, XFile? imageCamera}) async {
    if (result != null) {
      var listFiles = result
          .map((pickedFile) => pickedFile.path)
          .whereType<String>()
          .map(File.new)
          .toList();
      for (final file in listFiles) {
        files.add(file);
        totalWeight += file.lengthSync();
      }

      if ((totalWeight + totalWeightOld) > maxFileSize) {
        showModal(
            "Error",
            "has superado el peso máximo permitido de ${maxFileSize / 1024 / 1024} MB. "
                "Elimina algunos archivos por favor.");
      }
    }
    if (imageCamera != null) {
      files.add(File(imageCamera.path));
      totalWeight += File(imageCamera.path).lengthSync();
      if ((totalWeight + totalWeightOld) > maxFileSize) {
        showModal(
            "Error",
            "has superado el peso máximo permitido de ${maxFileSize / 1024 / 1024} MB. "
                "Elimina algunos archivos por favor.");
      }
    }
  }

  void removeFile(int index) {
    totalWeight -= files[index].lengthSync();
    files.removeAt(index);
  }

  void remofeFileOld(int index) {
    totalWeightOld -= filesOld[index].size;
    filesOldView.removeAt(index);
    filesOld[index].eliminado = true;
    // totalWeight -= filesOld[index].size;
  }

  void onChangeCurseParalelo(String value) {
    // clean studentPick
    studentsPick.clear();
    // find all subjects by idCursoParalelo
    var idCursoParalelo = curseParalelo[int.parse(value)]["id"];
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

  TextEditingController nameActivitie = TextEditingController();
  // TextEditingController instructions = TextEditingController();
  final instructions = "".obs;
  final fechaActivitie = "".obs;
  DateTime? dateActivitieSelected;
  TimeOfDay? timeActivitieSelected;

  DateTime? dateProgramatedSelected;
  TimeOfDay? timeProgramatedSelected;
  final isProgramated = false.obs;
}
