import 'package:elize/app/helper.dart';
import 'package:elize/app/data/models/personal/qualification_response_model.dart';
import 'package:elize/app/data/providers/personal/qualification_provider.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';

final Logger _logger = Logger(
  printer: PrettyPrinter(
    methodCount: 0,
    errorMethodCount: 0,
    lineLength: 120,
    colors: true,
    printEmojis: true,
  ),
);

class PersonalQualificationController extends GetxController {
  final isLoading = true.obs;
  final canPop = true.obs;
  final totales = Totales().obs;
  QualificationProvider qp;
  PersonalQualificationController({required this.qp});
  late int idactividad;
  late int idclase;
  late int idparcial;
  late int idcursoparalelo;
  late bool activa;
  late bool entrego;
  QualificationData? data;
  late bool isCuantitative;
  List<TextEditingController> listQualification = [];
  List<RxBool> deliveredQualification = [];
  List<RxBool> studentsSelected = [];

  final allStudents = false.obs;
  String noteAllstudents = "";
  String observationAllstudents = "";

  final filestotal = 0.obs;
  final commentstotal = 0.obs;

  @override
  void onInit() async {
    super.onInit();
    idactividad = Get.arguments["idactividad"];
    idclase = Get.arguments["idclase"];
    idparcial = Get.arguments["idparcial"];
    idcursoparalelo = Get.arguments["idcursoparalelo"];
    isCuantitative = Get.arguments["isCuantitative"];
    activa = Get.arguments["activa"];
    entrego = Get.arguments["entrego"];
    await getQualification();
  }

  List<Map<String, dynamic>> studentsChangedNote() {
    List<Map<String, dynamic>> students = [];
    if (data == null) return [];
    if (isCuantitative) {
      for (var i = 0; i < data!.estudiantes!.length; i++) {
        if ((data!.estudiantes![i].calificacion ?? "") !=
            listQualification[i].text) {
          var studentNotas = data!.estudiantes![i].toNotas();
          studentNotas["nota"] = listQualification[i].text;
          students.add(studentNotas);
        }
      }
    } else {
      for (var i = 0; i < data!.estudiantes!.length; i++) {
        // if (data!.estudiantes![i].calificacion != null) {
        // si la nota del estudiante es nota minima quiere decil que es false
        // entonces si es diferente a la nota que tiene en deliveredQualification es porque cambio y debo agregarlo
        if ((data!.estudiantes![i].calificacion ?? data!.notaMinima) ==
            data!.notaMinima) {
          if (deliveredQualification[i].value) {
            var studentNotas = data!.estudiantes![i].toNotas();
            studentNotas["nota"] = data!.notaMaxima;
            students.add(studentNotas);
          }
        } else {
          if (!deliveredQualification[i].value) {
            var studentNotas = data!.estudiantes![i].toNotas();
            studentNotas["nota"] = data!.notaMinima;
            students.add(studentNotas);
          }
        }
        // }
      }
    }
    // ahora guardar tambien todos los studiantes que tengan la propiedad de changeModal en true
    for (var element in data!.estudiantes!) {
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
    allStudents.value = false;
    try {
      isLoading.value = true;
      data = null;
      studentsSelected.clear();
      listQualification.clear();
      deliveredQualification.clear();
      var response = await qp.getData(
        token: dashboardController.modules.token,
        idactividad: idactividad,
        idcursoparalelo: idcursoparalelo,
      );
      _logger.w("Response de calificaciones: ${response.datos?.toJson()}");
      if (response.ok == true) {
        data = response.datos;
        commentstotal.value = data!.estudiantes!
            .where((element) => element.comentarioIcono ?? false)
            .length;
        filestotal.value = data!.estudiantes!
            .where((element) => element.archivoIcono ?? false)
            .length;
        totales.value = data!.totales!;
        if (isCuantitative) {
          listQualification = data!.estudiantes!
              .map((e) =>
                  TextEditingController(text: e.calificacion?.toString()))
              .toList();
        } else {
          deliveredQualification = data!.estudiantes!.map((e) {
            if (e.calificacion == null) {
              return false.obs;
            } else {
              return e.calificacion! == data!.notaMinima ? false.obs : true.obs;
            }
          }).toList();
        }
        studentsSelected = data!.estudiantes!.map((e) => false.obs).toList();
      } else {
        showSnackBar(response.observacion!, type: TypeSnackBar.error);
      }
    } catch (e, s) {
      if (kDebugMode) logger.e(e);
      showSnackBar(unexpectedError, type: TypeSnackBar.error);
      saveError(
          action: "get",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "getQualification qualification personal",
          token: dashboardController.modules.token);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> saveQualifications() async {
    try {
      final conecction = ConnectionSubscriptionController.to.status.value;
      if (conecction == ConnecctionStatus.offline) {
        showSnackBar('¡No tienes conexión a internet!',
            type: TypeSnackBar.warning);
        // refreshController.refreshCompleted();
        return;
      }
      if (allStudents.value && noteAllstudents.isNotEmpty) {
        for (var element in data!.estudiantes!) {
          if (isCuantitative) {
            element.calificacion = noteAllstudents;
          } else {
            element.calificacion =
                deliveredQualification[data!.estudiantes!.indexOf(element)]
                        .value
                    ? data!.notaMaxima
                    : data!.notaMinima;
          }
        }
      }

      var studentAlter = studentsChangedNote();
      if (studentAlter.isEmpty) {
        showSnackBar("No hay notas modificadas", type: TypeSnackBar.warning);
        return;
      }
      isLoading.value = true;
      // filtrar los estudiantes que esten seleccionados
      var response = await qp.postData(
        token: dashboardController.modules.token,
        idactividad: idactividad,
        idclase: idclase,
        idparcial: idparcial,
        notas: studentAlter,
      );
      if (response.ok == true) {
        // limpiar lista de notas
        data = null;
        listQualification.clear();
        deliveredQualification.clear();
        studentsSelected.clear();
        showSnackBar(response.observacion, type: TypeSnackBar.success);
        await getQualification();
        // await getQualification();
      } else {
        showSnackBar(response.observacion!, type: TypeSnackBar.error);
      }
    } catch (e, s) {
      showSnackBar(unexpectedError, type: TypeSnackBar.error);
      saveError(
          action: "post",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "saveQualifications qualification personal",
          token: dashboardController.modules.token);
    } finally {
      isLoading.value = false;
    }
  }

  void onSelectAllStudents(bool value) {
    allStudents.value = value;

    // seleccionar todos los estudiantes
    for (var element in studentsSelected) {
      element.value = value;
    }
  }

  void putNoteAllStudents(
    dynamic note,
    String observation,
  ) {
    // noteAllstudents = note;
    // observationAllstudents = observation;
    // ahora poner nota a todos los estudiantes seleccionados
    for (var element in data!.estudiantes!) {
      if (studentsSelected[data!.estudiantes!.indexOf(element)].value) {
        if (isCuantitative) {
          listQualification[data!.estudiantes!.indexOf(element)].text = note;
        } else {
          // element.calificacion = note == data!.notaMaxima ? data!.notaMaxima : data!.notaMinima;
          deliveredQualification[data!.estudiantes!.indexOf(element)].value =
              note;
        }
        element.observacion = observation;
      }
    }
    allStudents.value = false;
  }

  // function for put habilitarDeber habilitar p[lazo extendido]
  void putHabilitarDeber(bool habilitarDeber, bool habilitarPlazoExtendido,
      DateTime? fechaPlazoExtendido, TimeOfDay? time) {
    for (var element in data!.estudiantes!) {
      if (studentsSelected[data!.estudiantes!.indexOf(element)].value) {
        // si son diferentes habilitarDeber, habilitarPlazoExtendido, fechaPlazoExtendido, changeModal = true
        if ((element.habilitarDeber ?? false) != habilitarDeber ||
            (element.habilitarPlazoExtendido ?? false) !=
                habilitarPlazoExtendido ||
            element.fechaDeberExtendido != fechaPlazoExtendido) {
          element.changeModal = true;
        }
        element.habilitarDeber = habilitarDeber;
        element.habilitarPlazoExtendido = habilitarPlazoExtendido;
        element.fechaDeberExtendido = habilitarPlazoExtendido
            ? DateTime(fechaPlazoExtendido!.year, fechaPlazoExtendido.month,
                fechaPlazoExtendido.day, time!.hour, time.minute)
            : null;
      }
    }
  }
}
