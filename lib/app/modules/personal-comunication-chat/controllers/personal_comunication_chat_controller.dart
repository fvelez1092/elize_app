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

/// Controller para la gestión del chat de comunicaciones personales.
/// Maneja el intercambio de mensajes entre docentes/administrativos y estudiantes/representantes.
///
/// Funcionalidades principales:
/// - Carga de historial de mensajes
/// - Envío de respuestas
/// - Auto-scroll y gestión de UI reactiva
/// - Estados de carga y validaciones
class PersonalComunicationChatController extends GetxController {
  // Estados reactivos
  /// Indica si el chat está cargando datos iniciales
  final isLoading = true.obs;

  /// Indica si se está enviando un mensaje actualmente
  final isSending = false.obs;

  /// ID del mensaje seleccionado para responder (-1 = ninguno seleccionado)
  final idResponseSelected = (-1).obs;

  /// Lista reactiva de widgets de mensajes para mostrar en el chat
  final messagesWidget = <ChatMessage>[].obs;

  // Controllers de UI
  /// Controller para auto-scroll del ListView de mensajes
  final scrollController = ScrollController();

  /// FocusNode para el campo de texto de entrada
  FocusNode fc = FocusNode();

  // Dependencias y datos
  /// Provider para las operaciones de chat
  late PersonalComunicationChatProvider pcp;

  /// Comunicación actual en el chat
  late PersonalComunication comunication;

  /// Lista de respuestas cargadas desde el servidor
  List<Respuesta> respuestas = [];

  PersonalComunicationChatController({required this.pcp});

  /// Determina si la comunicación es de tipo "recibida" (categoría 1)
  /// Las comunicaciones recibidas permiten responder sin seleccionar mensaje previo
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

  /// Convierte las respuestas del servidor en widgets de chat y los agrega a la lista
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

  /// Carga el historial de mensajes de la comunicación actual desde el servidor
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

  /// Envía una respuesta al chat actual
  ///
  /// [text] Contenido del mensaje a enviar
  ///
  /// Returns: [List] con [bool success, int? messageId]
  /// - [0]: true si se envió correctamente, false en caso de error
  /// - [1]: ID del mensaje (solo si hay error para restaurar selección)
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
        showSnackBar("escribe una respuesta", type: TypeSnackBar.warning);
        return [false];
      }
      final conecction = ConnectionSubscriptionController.to.status.value;
      if (conecction == ConnecctionStatus.offline) {
        showSnackBar('¡No tienes conexión a internet!',
            type: TypeSnackBar.warning);
        return [false];
      }

      // Indicar que se está enviando
      isSending.value = true;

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
        // Auto-scroll después de enviar exitosamente
        scrollToTop();
        return [true];
      } else {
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
      showSnackBar(unexpectedError, type: TypeSnackBar.error);
      saveError(
          action: "send",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "sendResponse comunication chat personal",
          token: dashboardController.modules.token);
      return [false, idRespuestaAux];
    } finally {
      isSending.value = false;
    }
  }

  /// Agrega una nueva respuesta recibida en tiempo real al chat
  /// Utilizado para notificaciones push o actualizaciones automáticas
  ///
  /// [respuesta] Nueva respuesta a mostrar en el chat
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
        isMyMessage: false,
      ),
    );
    scrollToTop();
  }

  /// Hace scroll automático hacia el mensaje más reciente (parte superior)
  /// Se ejecuta después de enviar mensajes o recibir nuevas respuestas
  void scrollToTop() {
    if (scrollController.hasClients) {
      scrollController.animateTo(
        0.0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  void onClose() {
    scrollController.dispose();
    fc.dispose();
    super.onClose();
  }
}
