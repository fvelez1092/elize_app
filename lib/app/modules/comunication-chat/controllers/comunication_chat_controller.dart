import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/representative/comunication/representative_comunication_response_model.dart';
import 'package:elize/app/data/models/representative/comunication/representative_comunication_respuestas_response_model.dart';
import 'package:elize/app/data/providers/representative/comunication/comunication_chat_provider.dart';
import 'package:elize/app/modules/representative/comunications-detail/widgets/chat_message_widget.dart';
import 'package:elize/app/modules/representative/comunications/controllers/comunications_controller.dart';
import 'package:elize/app/modules/representative/home/controllers/home_controller.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ComunicationChatController extends GetxController {
  final isLoading = true.obs;

  FocusNode fn = FocusNode();
  final messagesWidget = <ChatMessage>[].obs;
  late TickerProvider tp;
  ComunicationChatProvider ccp;

  late Comunication comunication;
  List<Respuesta> respuestas = [];

  ComunicationChatController({required this.ccp});

  final count = 0.obs;
  @override
  void onInit() {
    comunication = Get.arguments;
    getDetail();
    super.onInit();
  }

  void setearTickerProvider(TickerProvider tp) {
    this.tp = tp;
  }

  void loadHistory() async {
    // si estoy montado
    // if (!mounted) return;
    final history = respuestas.map((m) => ChatMessage(
          isRespondable: false,
          fn: fn,
          // idMessage: m.id!,
          // nombre: m.nombres ?? "desconocido",
          // text: m.comentario ?? "no se encontro el mensaje",
          r: m,
          isMyMessage: m.respuestaDocente == true ? false : true,
        ));
    // setState(() {
    // messagesWidget.insertAll(0, history);
    for (var element in history) {
      messagesWidget.insert(0, element);
    }
    // });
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

      var detail = await ccp.getChatComplete(
          idPediodo: dashboardController.representativeSelected!.idperiodo,
          idPersonaEstudiante:
              dashboardController.representativeSelected!.idpersonaEstudiante,
          idPersonaRepresentante: GlobalMemory.to.institution.idpersona,
          idemisor: comunication.idEmisor ?? 0,
          token: dashboardController.modules.token,
          idcomunicacion: comunication.id!);
      if (detail.ok) {
        // eliminar los animations contrller de meesagewidget
        for (var element in messagesWidget) {
          element.animationController?.dispose();
        }
        messagesWidget.clear();
        respuestas.clear();
        respuestas = detail.datos;

        isLoading.value = false;
        loadHistory();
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
        print(s);
      }
      showSnackBar(unexpectedError, type: TypeSnackBar.error);
      // saveError(
      //     action: "get",
      //     error: e.toString(),
      //     stackTrace: s.toString(),
      //     proceso: "getDetail comunication detail repre",
      //     token: dashboardController.modules.token);
    } finally {
      isLoading.value = false;
      // await EasyLoading.dismiss();
    }
  }

  Future<bool> sendComunication(String text) async {
    try {
      if (text.isEmpty) {
        showSnackBar("esribe una respuesta", type: TypeSnackBar.warning);
        return false;
      }
      final conecction = ConnectionSubscriptionController.to.status.value;
      if (conecction == ConnecctionStatus.offline) {
        showSnackBar('¡No tienes conexión a internet!',
            type: TypeSnackBar.warning);
        return false;
      }
      // isLoading.value = true;
      // await EasyLoading.show(
      //   dismissOnTap: false,
      //   status: 'Cargando...',
      //   maskType: EasyLoadingMaskType.black,
      // );

      // var myResponse = Respuesta(comentario: text, subRespuestas: []);
      // responses.insert(0, myResponse);
      // textResponseController.clear();
      // showTextArea.value = false;

      var response = await ccp.sendResponseComunication(
          idEmisor: comunication.idEmisor!,
          idPediodo: dashboardController.representativeSelected!.idperiodo,
          idPersonaEstudiante:
              dashboardController.representativeSelected!.idpersonaEstudiante,
          idPersonaRepresentante: GlobalMemory.to.institution.idpersona,
          token: dashboardController.modules.token,
          idcomunicacion: comunication.id!,
          comentario: text);
      if (response.ok) {
        // myResponse = Respuesta(
        //   id: response.datos!.id,
        //   comentario: textResponseController.text,
        // );

        // showSnackBar(
        //     response.observacion ?? "Respuesta registrada correctamente",
        //     type: TypeSnackBar.success);
        return true;
      } else {
        // responses.removeLast();

        if (response.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: response.observacion);
        } else {
          showSnackBar(response.observacion, type: TypeSnackBar.warning);
        }
        return false;
      }
    } catch (e, s) {
      // responses.removeLast();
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
      return false;
    } finally {
      // isLoading.value = false;
      // await EasyLoading.dismiss();
    }
  }

  void encolarResponse(Respuesta respuesta) {
    respuestas.add(respuesta);
    messagesWidget.insert(
      0,
      ChatMessage(
        isRespondable: false,
        fn: fn,
        // idMessage: respuesta.id!,
        // nombre: respuesta.nombres ?? "desconocido",
        // text: respuesta.comentario ?? "no texto",
        r: respuesta,
        isMyMessage: respuesta.respuestaDocente! ? false : true,
      ),
    );
  }

  @override
  void onClose() {}
}
