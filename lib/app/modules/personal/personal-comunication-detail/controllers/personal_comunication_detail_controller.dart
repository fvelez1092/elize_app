import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/personal/comunication/personal_comunication_response_model.dart';
import 'package:elize/app/data/models/representative/comunication_response_model.dart';
import 'package:elize/app/data/providers/personal/comunication/personal_comunication_provider.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:get/get.dart';

class PersonalComunicationDetailController extends GetxController {
  final isLoading = true.obs;
  late PersonalComunication comunication;
  late bool isPersonal;
  PersonalComunicationProvider pp;

  PersonalComunication get getComunication => comunication;

  final responses = <Respuesta>[].obs;

  PersonalComunicationDetailController({required this.pp});

  @override
  void onInit() {
    comunication = Get.arguments["comunication"];
    isPersonal = Get.arguments["isPersonal"];
    // getDetail();
    super.onInit(); 
  }

  Future<void> getDetail(Function callback) async {
    try {
      isLoading.value = true;
      var response = await pp.getDetailComunication(
          idEncabezado: comunication.idEncabezado!,
          isPersonal: isPersonal ? 1 : 0,
          idCategoria: comunication.idcategoria ?? 0,
          token: dashboardController.modules.token);
      if (response.ok ?? false) {
        comunication = comunication.copyWith(communication: response.datos![0]);
        if (comunication.respuesta ?? false) {
          for (var r in comunication.respuestas!) {
            responses.insert(0, r);
          }
          responses.refresh();
          // llamar al callback
          callback();
        }
        // for (var r in comunication.respuestas) {
        //   responses.insert(0, r);
        // }
        // responses.refresh();
        // llamar al callback
        // callback();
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
          proceso: "fetchDetail comunication_detail personal",
          token: dashboardController.modules.token);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> sendComunication(String text) async {
    try {
      if (text.isEmpty) {
        return showSnackBar("esribe una respuesta", type: TypeSnackBar.warning);
      }
      final conecction = ConnectionSubscriptionController.to.status.value;
      if (conecction == ConnecctionStatus.offline) {
        showSnackBar('¡No tienes conexión a internet!',
            type: TypeSnackBar.warning);
        return;
      }
      // isLoading.value = true;
      // await EasyLoading.show(
      //   dismissOnTap: false,
      //   status: 'Cargando...',
      //   maskType: EasyLoadingMaskType.black,
      // );

      var myResponse = Respuesta(comentario: text);
      responses.insert(0, myResponse);
      // textResponseController.clear();
      // showTextArea.value = false;

      // var response = await cp.sendResponseComunication(
      //     idEmisor: comunication.idEmisor!,
      //     idPediodo: dashboardController.representativeSelected!.idperiodo,
      //     idPersonaEstudiante:
      //         dashboardController.representativeSelected!.idpersonaEstudiante,
      //     idPersonaRepresentante: GlobalMemory.to.institution.idpersona,
      //     token: dashboardController.modules.token,
      //     idcomunicacion: comunication.id,
      //     comentario: text);
      // if (response.ok) {
      //   // myResponse = Respuesta(
      //   //   id: response.datos!.id,
      //   //   comentario: textResponseController.text,
      //   // );

      //   // showSnackBar(
      //   //     response.observacion ?? "Respuesta registrada correctamente",
      //   //     type: TypeSnackBar.success);
      // } else {
      //   responses.removeLast();

      //   if (response.exit == true && GlobalMemory.to.isLogout == false) {
      //     logout(text: response.observacion);
      //   } else {
      //     showSnackBar(response.observacion, type: TypeSnackBar.warning);
      //   }
      // }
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
      // await EasyLoading.dismiss();
    }
  }
}
