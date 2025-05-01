import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/personal/comunication/personal_comunication_response_model.dart';
import 'package:elize/app/data/providers/personal/comunication/personal_comunication_provider.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PersonalComunicationDetailController extends GetxController {
  final isLoading = true.obs;
  final isLoadingChat = false.obs;
  late PersonalComunication comunication;
  late bool isPersonal;
  PersonalComunicationProvider pp;

  PersonalComunication get getComunication => comunication;

  // final responses = <Respuesta>[].obs;

  ExpansionTileController controllerExpantioTile = ExpansionTileController();

  PersonalComunicationDetailController({
    required this.pp,
  });

  @override
  void onInit() {
    comunication = Get.arguments["comunication"];
    isPersonal = Get.arguments["isPersonal"];
    // var gotoChat = Get.arguments["gotoChat"];
    getDetail();
    super.onInit();
  }

  @override
  onReady() {
    var gotoChat = Get.arguments["gotoChat"];
    if (gotoChat ?? false) {
      Get.toNamed(
        Routes.PERSONAL_COMUNICATION_CHAT,
      );
    }
    super.onReady();
  }

  Future<void> getDetail({Function? callback}) async {
    try {
      if (callback == null) {
        isLoading.value = true;
      } else {
        isLoadingChat.value = true;
      }
      var response = await pp.getDetailComunication(
        idEncabezado: comunication.idEncabezado!,
        isPersonal: isPersonal ? 1 : 0,
        idCategoria: comunication.idcategoria ?? 0,
        idemisor: comunication.idemisor ?? 0,
        token: dashboardController.modules.token,
      );
      if (response.ok ?? false) {
        comunication = comunication.copyWith(communication: response.datos![0]);
        if (comunication.respuesta ?? false) {
          // for (var r in comunication.respuestas!) {
          //   responses.insert(0, r);
          // }
          // responses.refresh();
          // llamar al callback
          // if (comunication.respuestas?.isNotEmpty ?? false) {
          //   controllerExpantioTile.collapse();
          // }
          if (callback != null) {
            callback();
          }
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
      if (callback == null) {
        isLoading.value = false;
      } else {
        isLoadingChat.value = false;
      }
    }
  }
}
