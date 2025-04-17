import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/representative/comunication_response_model.dart';
import 'package:elize/app/data/providers/representative/comunication_provider.dart';
import 'package:elize/app/modules/representative/comunications/controllers/comunications_controller.dart';
import 'package:elize/app/modules/representative/home/controllers/home_controller.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';

class ComunicationDetailController extends GetxController {
  late Comunication comunication;
  List files = [];
  late ComunicationProvider cp;
  final isLoading = true.obs;

  final textResponseController = TextEditingController();

  @override
  void onInit() async {
    cp = Get.find();

    comunication = Get.arguments;

    await getDetail();
    super.onInit();
  }

  Future<void> getDetail() async {
    // await GlobalMemory.to.removeNotification();
    try {
      final conecction = ConnectionSubscriptionController.to.status.value;
      if (conecction == ConnecctionStatus.offline) {
        showSnackBar('¡No tienes conexión a internet!',
            type: TypeSnackBar.warning);
        return;
      }
      // isloading.value = true;
      await EasyLoading.show(
        dismissOnTap: false,
        status: 'Cargando...',
        maskType: EasyLoadingMaskType.black,
      );
      var detail = await cp.getDetalle(
          idPediodo: dashboardController.representativeSelected!.idperiodo,
          idPersonaEstudiante:
              dashboardController.representativeSelected!.idpersonaEstudiante,
          idPersonaRepresentante: GlobalMemory.to.institution.idpersona,
          token: dashboardController.modules.token,
          idcomunicacion: comunication.id);
      if (detail.ok) {
        comunication.emisor = detail.datos![0].emisor;
        comunication.detalle = detail.datos![0].detalle;
        files = detail.datos![0].archivos;
        comunication.idEmisor = detail.datos![0].idEmisor;
        comunication.respuestas = detail.datos![0].respuestas;
        //  hacer esto luego de 5 seg

        // Future.delayed(const Duration(seconds: 3), () {
        var comunicationToRemove = Get.find<HomeController>()
            .dontReadComunications
            .firstWhereOrNull((element) => element.id == comunication.id);
        if (comunicationToRemove != null) {
          Get.find<HomeController>()
              .dontReadComunications
              .remove(comunicationToRemove);
        }

        var comunicationComunicationToRemove =
            Get.find<ComunicationsController>()
                .coonicationsDontRead
                .firstWhereOrNull((element) => element.id == comunication.id);
        if (comunicationComunicationToRemove != null) {
          Get.find<ComunicationsController>()
              .coonicationsDontRead
              .remove(comunicationComunicationToRemove);
        }
        // });

        // Get.find<ComunicationsController>().coonicationsDontRead.refresh();
      } else {
        if (detail.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: detail.observacion);
        } else {
          showSnackBar(detail.observacion, type: TypeSnackBar.warning);
        }
      }
    } catch (e, s) {
      if (kDebugMode) {
        print(e);
      }
      showSnackBar(unexpectedError, type: TypeSnackBar.error);
      saveError(
          action: "get",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "getDetail comunication detail repre",
          token: dashboardController.modules.token);
    } finally {
      isLoading.value = false;
      await EasyLoading.dismiss();
    }
  }

  Future<void> sentComunication() async {
    try {
      if(textResponseController.text.isEmpty){
        return showSnackBar("esribe una respuesta", type: TypeSnackBar.warning);
      }
      final conecction = ConnectionSubscriptionController.to.status.value;
      if (conecction == ConnecctionStatus.offline) {
        showSnackBar('¡No tienes conexión a internet!',
            type: TypeSnackBar.warning);
        return;
      }
      // isloading.value = true;
      await EasyLoading.show(
        dismissOnTap: false,
        status: 'Cargando...',
        maskType: EasyLoadingMaskType.black,
      );
      var response = await cp.sendResponseComunication(
        idEmisor: comunication.idEmisor!,
        idPediodo: dashboardController.representativeSelected!.idperiodo,
        idPersonaEstudiante:
            dashboardController.representativeSelected!.idpersonaEstudiante,
        idPersonaRepresentante: GlobalMemory.to.institution.idpersona,
        token: dashboardController.modules.token,
        idcomunicacion: comunication.id,
        comentario: textResponseController.text
      );
      if (response.ok) {
        showSnackBar(
            response.observacion ?? "Respuesta registrada correctamente",
            type: TypeSnackBar.success);
      } else {
        if (response.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: response.observacion);
        } else {
          showSnackBar(response.observacion, type: TypeSnackBar.warning);
        }
      }
    } catch (e, s) {
      if (kDebugMode) {
        print(e);
      }
      showSnackBar(unexpectedError, type: TypeSnackBar.error);
      saveError(
          action: "get",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "getDetail comunication detail repre",
          token: dashboardController.modules.token);
    } finally {
      isLoading.value = false;
      await EasyLoading.dismiss();
    }
  }
}
