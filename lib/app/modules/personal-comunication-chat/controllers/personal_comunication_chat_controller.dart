import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/personal/comunication/personal_comunication_response_model.dart';
import 'package:elize/app/data/models/representative/comunication/representative_comunication_respuestas_response_model.dart';
import 'package:elize/app/data/providers/personal/comunication/personal_comunication_chat_provider.dart';
import 'package:elize/app/modules/representative/comunications-detail/widgets/chat_message_widget.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PersonalComunicationChatController extends GetxController {
  final isLoading = true.obs;
  // late TickerProvider tp;
  final idResponseSelected = (-1).obs;
  final messagesWidget = <ChatMessage>[].obs;
  FocusNode fc = FocusNode();

  late PersonalComunicationChatProvider pcp;
  late PersonalComunication comunication;
  List<Respuesta> respuestas = [];

  PersonalComunicationChatController({required this.pcp});

  get isRecibida => comunication.idcategoria == 1;

  @override
  void onInit() {
    comunication = Get.arguments;
    getDetail();
    super.onInit();
  }

  // setearTikker(TickerProvider tp) {
  //   this.tp = tp;
  // }

  void loadHistory() async {
    final history = respuestas.map((m) => ChatMessage(
          isRespondable: !isRecibida,
          // etc: controller.controllerExpantioTile,
          fn: fc,
          subrespuestas: m.subRespuestas!.obs,
          r: m,
          // idMessage: m.id!,
          // nombre: m.nombres ?? "desconocido",
          // text: m.comentario ?? "no se encontro el mensaje",
          idSelected: idResponseSelected,
          isMyMessage: m.respuestaDocente == true ? true : false,
        ));
    // setState(() {
    // messagesWidget.insertAll(0, history);
    for (var element in history) {
      messagesWidget.insert(0, element);
    }
    // });
  }

  Future<void> getDetail() async {
    try {
      isLoading.value = true;

      var response = await pcp.getDetailComunication(
        idEncabezado: comunication.idEncabezado!,
        isPersonal: (comunication.isPersonal ?? false) ? 1 : 0,
        // isPersonal: 0,
        idCategoria: comunication.idcategoria ?? 0,
        idemisor: comunication.idemisor ?? 0,
        token: dashboardController.modules.token,
      );
      if (response.ok) {
        // for (var element in messagesWidget) {
        //   element.animationController?.dispose();
        // }
        messagesWidget.clear();
        respuestas.clear();
        respuestas = response.datos;
        isLoading.value = false;

        loadHistory();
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

  Future<List> sendComunication(String text) async {
    var idRespuestaAux = idResponseSelected.value;
    try {
      if (idResponseSelected.value == -1 && !isRecibida) {
        showSnackBar("debes seleccionar un mensaje para poder responder",
            type: TypeSnackBar.warning);
        return [false, -1];
      }
      idResponseSelected.value = -1;
      if (text.isEmpty) {
        showSnackBar("esribe una respuesta", type: TypeSnackBar.warning);
        return [false];
      }
      final conecction = ConnectionSubscriptionController.to.status.value;
      if (conecction == ConnecctionStatus.offline) {
        showSnackBar('¡No tienes conexión a internet!',
            type: TypeSnackBar.warning);
        return [false];
      }
      // isLoading.value = true;
      // await EasyLoading.show(
      //   dismissOnTap: false,
      //   statusS: 'Cargando...',
      //   maskType: EasyLoadingMaskType.black,
      // );

      // var myResponse = Respuesta(comentario: text);
      // responses.insert(0, myResponse);

      // textResponseController.clear();
      // showTextArea.value = false;

      var resStudenOrRepre = respuestas
          .firstWhereOrNull((element) => element.id == idRespuestaAux);

      var response = await pcp.sendResponseComunication(
          idEmisor: comunication.idemisor!,
          idPediodo: GlobalMemory.to.periodSelected.idperiodo,
          idPersonaEstudiante: resStudenOrRepre?.idPersonaEstudiante ?? 0,
          idPersonaRepresentante: resStudenOrRepre?.idPersonaRepresentante ?? 0,
          token: dashboardController.modules.token,
          idcomunicacion: comunication.idEncabezado!,
          comentario: text,
          idRespuesta: idRespuestaAux);
      if (response.ok) {
        //   // myResponse = Respuesta(
        //   //   id: response.datos!.id,
        //   //   comentario: textResponseController.text,
        //   // );

        //   // showSnackBar(
        //   //     response.observacion ?? "Respuesta registrada correctamente",
        //   //     type: TypeSnackBar.success);
        // idResponseSelected.value = -1;
        return [true];
      } else {
        // responses.removeLast();

        if (response.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: response.observacion);
        } else {
          showSnackBar(response.observacion, type: TypeSnackBar.warning);
        }
        return [false, idRespuestaAux];
      }
    } catch (e, s) {
      if (kDebugMode) {
        print(e);
      }
      // responses.removeLast();
      showSnackBar(unexpectedError, type: TypeSnackBar.error);
      saveError(
          action: "get",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "getDetail comunication detail repre",
          token: dashboardController.modules.token);
      return [false, idRespuestaAux];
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
        isRespondable: !isRecibida,
        subrespuestas: respuesta.subRespuestas!.obs,
        fn: fc,
        idSelected: idResponseSelected,
        r: respuesta,
        // idMessage: respuesta.id!,
        // nombre: respuesta.nombres ?? "desconocido",
        // text: respuesta.comentario ?? "no texto",
        isMyMessage: false,
        // animationController: AnimationController(vsync: tp, duration: const Duration(milliseconds: 300))..forward(),
      ),
    );
  }

  @override
  void onClose() {}
}
