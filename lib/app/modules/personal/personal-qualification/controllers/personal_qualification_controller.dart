import 'package:elize/app/data/models/personal/qualification_response_model.dart';
import 'package:elize/app/data/providers/personal/qualification_provider.dart';
import 'package:elize/app/modules/personal/personal-activity/controllers/personal_activity_controller.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PersonalQualificationController extends GetxController {
  final isLoading = true.obs;
  QualificationProvider qp;
  PersonalQualificationController({required this.qp});
  late int idactividad;
  late int idclase;
  late int idparcial;
  QualificationData? data;
  late bool isCuantitative;
  List<TextEditingController> listQualification = [];
  List<RxBool> deliveredQualification = [];

  final allStudents = false.obs;
  String noteAllstudents = "";
  String observationAllstudents = "";

  @override
  void onInit() async {
    super.onInit();
    idactividad = Get.arguments["idactividad"];
    idclase = Get.arguments["idclase"];
    idparcial = Get.arguments["idparcial"];
    isCuantitative = Get.find<PersonalActivitieController>()
            .listActivities
            .firstWhere((element) => element.id == idactividad)
            .modoCalificacion ==
        "CUANTITATIVO";
    await getQualification();
  }

  Future<void> getQualification() async {
    final conecction = ConnectionSubscriptionController.to.status.value;
    if (conecction == ConnecctionStatus.offline) {
      showSnackBar('¡No tienes conexión a internet!', type: TypeSnackBar.warning);
      // refreshController.refreshCompleted();
      return;
    }
    try {
      isLoading.value = true;
      var response = await qp.getData(
        token: dashboardController.modules.token,
        idactividad: idactividad,
      );
      if (response.ok == true) {
        data = response.datos;
        if (isCuantitative) {
          listQualification =
              data!.estudiantes!.map((e) => TextEditingController(text: e.calificacion?.toString())).toList();
        } else {
          deliveredQualification = data!.estudiantes!.map((e) {
            if (e.calificacion == null) {
              return false.obs;
            } else {
              return e.calificacion! == data!.notaMinima ? false.obs : true.obs;
            }
          }).toList();
        }
      } else {
        showSnackBar(response.observacion!, type: TypeSnackBar.error);
      }
    } catch (e) {
      showSnackBar(unexpectedError, type: TypeSnackBar.error);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> saveQualifications() async {
    try {
      final conecction = ConnectionSubscriptionController.to.status.value;
      if (conecction == ConnecctionStatus.offline) {
        showSnackBar('¡No tienes conexión a internet!', type: TypeSnackBar.warning);
        // refreshController.refreshCompleted();
        return;
      }

      // recorrer dotos los estudiantes, y los que esten seleccionados hacer el mach con el de delybered
      for (var element in data!.estudiantes!) {
        if (element.selected) {
          if (isCuantitative) {
            element.calificacion = listQualification[data!.estudiantes!.indexOf(element)].text;
          } else {
            element.calificacion =
                deliveredQualification[data!.estudiantes!.indexOf(element)].value ? data!.notaMaxima : data!.notaMinima;
          }
        }
      }
      isLoading.value = true;
      // filtrar los estudiantes que esten seleccionados
      var notas = data!.estudiantes!.where((element) => element.selected).toList().map((e) => e.toNotas()).toList();
      var response = await qp.postData(
        token: dashboardController.modules.token,
        idactividad: idactividad,
        idclase: idclase,
        idparcial: idparcial,
        notas: notas,
      );
      if (response.ok == true) {
        // limpiar lista de notas
        listQualification.clear();
        deliveredQualification.clear();
        showSnackBar(response.observacion, type: TypeSnackBar.success);
        await getQualification();
        // await getQualification();
      } else {
        showSnackBar(response.observacion!, type: TypeSnackBar.error);
      }
    } catch (e) {
      showSnackBar(unexpectedError, type: TypeSnackBar.error);
    } finally {
      isLoading.value = false;
    }
  }
}
