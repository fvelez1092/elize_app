import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/representative/comunication/representative_comunication_response_model.dart';
import 'package:elize/app/data/providers/representative/comunication/comunication_provider.dart';
import 'package:elize/app/modules/representative/comunications/controllers/comunications_controller.dart';
import 'package:elize/app/modules/representative/home/controllers/home_controller.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:get/get.dart';

class ComunicationDetailController extends GetxController {
  late Comunication comunication;
  List files = [];
  late ComunicationProvider rComunicationProvider;
  final isLoading = true.obs;

  // final responses = <Respuesta>[].obs;

  // FocusNode fn = FocusNode();
  // final messagesWidget = <ChatMessage>[].obs;
  // TickerProvider tp;

  // ComunicationDetailController({required this.tp});

  // ExpansionTileController controllerExpantioTile = ExpansionTileController();

  @override
  void onInit() async {
    rComunicationProvider = Get.find();

    comunication = Get.arguments;

    await getDetail();
    super.onInit();
  }

  @override
  void onReady() {
    // var gotoChat = Get.arguments["goToChat"];
    // if (gotoChat ?? false) {
    //   Get.toNamed(
    //     Routes.COMUNICATION_CHAT,
    //   );
    // }
    super.onReady();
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
      isLoading.value = true;

      // await EasyLoading.show(
      //   dismissOnTap: false,
      //   status: 'Cargando...',
      //   maskType: EasyLoadingMaskType.black,
      // );

      var detail = await rComunicationProvider.getDetalle(
          idPediodo: dashboardController.representativeSelected!.idperiodo,
          idPersonaEstudiante:
              dashboardController.representativeSelected!.idpersonaEstudiante,
          idPersonaRepresentante: GlobalMemory.to.institution.idpersona,
          // idemisor: comunication.idEmisor!,
          token: dashboardController.modules.token,
          idcomunicacion: comunication.id!);
      if (detail.ok) {
        comunication.emisor = detail.datos![0].emisor;
        comunication.detalle = detail.datos![0].detalle;
        files = detail.datos![0].archivos;
        comunication.idEmisor = detail.datos![0].idEmisor;
        // comunication.respuestas = detail.datos![0].respuestas;
        // comunication.respuesta = detail.datos![0].respuesta;

        // if (comunication.respuestas?.isNotEmpty ?? false) {
        //   controllerExpantioTile.collapse();
        // }

        // for (var r in comunication.respuestas) {
        //   responses.insert(0, r);
        // }
        // responses.refresh();
        // llamar al callback
        // callback();
        // callback();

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

        var comunicationComunicationToUpdate =
            Get.find<ComunicationsController>()
                .allComunications
                .firstWhereOrNull((element) => element.id == comunication.id);
        if (comunicationComunicationToUpdate != null) {
          // Marcar como leída en lugar de eliminar
          comunicationComunicationToUpdate.visto = true;
          // Refrescar la lista para actualizar la UI
          Get.find<ComunicationsController>().allComunications.refresh();
        }

        // Get.find<ComunicationsController>().comunicationsDontRead.refresh();
      } else {
        if (detail.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: detail.observacion);
        } else {
          showSnackBar(detail.observacion, type: TypeSnackBar.warning);
        }
      }
    } catch (e, s) {
      if (kDebugMode) {
        print(s);
      }
      showSnackBar(unexpectedError, type: TypeSnackBar.error);
      saveError(
          action: "get",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "getDetail comunication detail",
          token: dashboardController.modules.token);
    } finally {
      isLoading.value = false;
      // await EasyLoading.dismiss();
    }
  }
}
