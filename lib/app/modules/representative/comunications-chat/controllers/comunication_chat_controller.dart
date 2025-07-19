import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/helper.dart';
import 'package:elize/app/data/models/representative/comunication/representative_comunication_response_model.dart';
import 'package:elize/app/data/models/representative/comunication/representative_comunication_respuestas_response_model.dart';
import 'package:elize/app/data/providers/representative/comunication/comunication_chat_provider.dart';
import 'package:elize/app/modules/widgets/chat_widgets/chat_message_widget.dart';
import 'package:elize/app/modules/representative/comunications/controllers/comunications_controller.dart';
import 'package:elize/app/modules/representative/home/controllers/home_controller.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';

Logger _logger = Logger();

/// Controlador simplificado para chat de comunicaciones de representantes
/// 
/// FIX: Eliminada toda lógica extra de nombres anteriores y separadores
/// Usa directamente los datos del modelo Respuesta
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

  /// FIX: Historial simplificado - solo conversión directa de respuestas a widgets
  /// Eliminada toda lógica de nombres anteriores, separadores y manejo complejo
  void loadHistory() async {
    _logger.i('''
    🔄 [ComunicationChatController] Cargando historial simplificado:
     • Total respuestas: ${respuestas.length}
    ''');

    final history = <ChatMessage>[];

    // FIX: Conversión directa sin lógica extra
    for (int i = 0; i < respuestas.length; i++) {
      final respuesta = respuestas[i];
      final isMyMsg = respuesta.respuestaDocente == true ? false : true;

      final chatMessage = ChatMessage(
        isRespondable: !isMyMsg,
        fn: fn,
        r: respuesta,
        isMyMessage: isMyMsg,
      );

      history.add(chatMessage);
    }

    // FIX: Insertar mensajes en orden directo
    messagesWidget.clear();
    for (var element in history) {
      messagesWidget.add(element);
    }

    _logger.i('''
    ✅ [ComunicationChatController] Historial cargado:
     • Widgets creados: ${messagesWidget.length}
    ''');
  }

  /// Obtiene el detalle completo de la comunicación desde el servidor
  Future<void> getDetail() async {
    try {
      final conecction = ConnectionSubscriptionController.to.status.value;
      if (conecction == ConnecctionStatus.offline) {
        showSnackBar('¡No tienes conexión a internet!',
            type: TypeSnackBar.warning);
        return;
      }
      isLoading.value = true;

      var detail = await ccp.getChatComplete(
          idPeriodo: dashboardController.representativeSelected!.idperiodo,
          idPersonaEstudiante: dashboardController.representativeSelected!.idpersonaEstudiante,
          idPersonaRepresentante: GlobalMemory.to.institution.idpersona,
          idemisor: comunication.idEmisor ?? 0,
          token: dashboardController.modules.token,
          idPersonaValidacion: comunication.idPersonaValidacion,
          idcomunicacion: comunication.id!);

      _logger.w(
          "El idPersonaValidacion: ${comunication.idPersonaValidacion} pero al obtener el chat completo!");
      
      if (detail.ok) {
        // FIX: Limpieza simplificada
        for (var element in messagesWidget) {
          element.animationController?.dispose();
        }
        messagesWidget.clear();
        respuestas.clear();
        respuestas = detail.datos;

        isLoading.value = false;
        loadHistory();

        // FIX: Actualización de estado de comunicación simplificada
        _updateCommunicationStatus();
      } else {
        if (detail.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: detail.observacion);
        } else {
          showSnackBar(detail.observacion, type: TypeSnackBar.warning);
        }
      }
    } catch (e, s) {
      _logger.e('''
      ❌ [ComunicationChatController] Error en getDetail:
       • Error: $e
       • Stack: $s
      ''');
      showSnackBar(unexpectedError, type: TypeSnackBar.error);
      saveError(
          action: "get",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "getDetail comunication detail repre",
          token: dashboardController.modules.token);
    } finally {
      isLoading.value = false;
    }
  }

  /// FIX: Actualización simplificada del estado de comunicación
  void _updateCommunicationStatus() {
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
      var updatedComunication =
          comunicationComunicationToUpdate.copyWith(visto: true);

      int index = Get.find<ComunicationsController>()
          .allComunications
          .indexWhere((element) => element.id == comunication.id);

      if (index != -1) {
        Get.find<ComunicationsController>().allComunications[index] =
            updatedComunication;
        Get.find<ComunicationsController>().allComunications.refresh();
      }
    }
  }

  /// Envía un nuevo mensaje al chat
  Future<bool> sendComunication(String text) async {
    try {
      if (text.isEmpty) {
        showSnackBar("escribe una respuesta", type: TypeSnackBar.warning);
        return false;
      }
      final conecction = ConnectionSubscriptionController.to.status.value;
      if (conecction == ConnecctionStatus.offline) {
        showSnackBar('¡No tienes conexión a internet!',
            type: TypeSnackBar.warning);
        return false;
      }

      var response = await ccp.sendResponseComunication(
          idEmisor: comunication.idEmisor!,
          idPeriodo: dashboardController.representativeSelected!.idperiodo,
          idPersonaEstudiante:
              dashboardController.representativeSelected!.idpersonaEstudiante,
          idPersonaRepresentante: GlobalMemory.to.institution.idpersona,
          token: dashboardController.modules.token,
          idcomunicacion: comunication.id!,
          idPersonaValidacion: comunication.idPersonaValidacion,
          comentario: text);

      _logger.w("El idPersonaValidacion: ${comunication.idPersonaValidacion} | en sendComunication del representante.");

      if(response.ok) {
        return true;
      } else{
        if (response.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: response.observacion);
        } else {
          showSnackBar(response.observacion, type: TypeSnackBar.warning);
        }
        return false;
      }
    } catch (e, s) {
      _logger.e('''
      ❌ [ComunicationChatController] Error enviando mensaje:
       • Error: $e
       • Stack: $s
      ''');
      showSnackBar(unexpectedError, type: TypeSnackBar.error);
      saveError(
          action: "send",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "sendComunication representante",
          token: dashboardController.modules.token);
      return false;
    }
  }

  /// FIX: Encolar respuesta simplificado - solo agregar y mostrar
  /// Eliminada lógica compleja de nombres anteriores
  void encolarResponse(Respuesta respuesta) {
    respuestas.add(respuesta);

    final isMyMsg = respuesta.respuestaDocente! ? false : true;

    // FIX: Insertar mensaje simplificado
    messagesWidget.insert(
      0,
      ChatMessage(
        isRespondable: !isMyMsg,
        fn: fn,
        r: respuesta,
        isMyMessage: isMyMsg,
      ),
    );

    // FIX: Actualizar comunicación en controlador principal
    _updateCommunicationInController(respuesta);
  }

  /// FIX: Actualización simplificada de comunicación en controlador principal
  void _updateCommunicationInController(Respuesta respuesta) {
    if (Get.isRegistered<ComunicationsController>()) {
      var comunicationsController = Get.find<ComunicationsController>();
      var comunicationIndex = comunicationsController.allComunications
          .indexWhere((element) => element.id == comunication.id);

      if (comunicationIndex != -1) {
        var comunicationToUpdate =
            comunicationsController.allComunications[comunicationIndex];

        List<Respuesta> nuevasRespuestas =
            List.from(comunicationToUpdate.respuestas ?? []);
        nuevasRespuestas.add(respuesta);

        var updatedComunication = comunicationToUpdate.copyWith(
          respuestas: nuevasRespuestas,
        );

        comunicationsController.allComunications[comunicationIndex] =
            updatedComunication;

        comunication = updatedComunication;
        comunicationsController.allComunications.refresh();

        _logger.i('''
        🔥 [CHAT SYNC] Comunicación actualizada:
         📧 ID: ${comunication.id}
         💬 Total respuestas: ${comunication.respuestas?.length ?? 0}
        ''');
      }
    }
  }

  /// Refresca los mensajes del chat en tiempo real
  Future<void> refreshMessages() async {
    try {
      _logger.i('🔥 [CHAT REFRESH] Refrescando mensajes...');

      final conecction = ConnectionSubscriptionController.to.status.value;
      if (conecction == ConnecctionStatus.offline) {
        _logger.e('❌ [CHAT REFRESH] Sin conexión a internet');
        return;
      }

      var detail = await ccp.getChatComplete(
          idPeriodo: dashboardController.representativeSelected!.idperiodo,
          idPersonaEstudiante:
              dashboardController.representativeSelected!.idpersonaEstudiante,
          idPersonaRepresentante: GlobalMemory.to.institution.idpersona,
          idemisor: comunication.idEmisor ?? 0,
          token: dashboardController.modules.token,
          idcomunicacion: comunication.id!);

      if (detail.ok) {
        // FIX: Limpieza simplificada
        for (var element in messagesWidget) {
          element.animationController?.dispose();
        }
        messagesWidget.clear();
        respuestas.clear();

        respuestas = detail.datos;
        loadHistory();

        _logger.i('''
        ✅ [CHAT REFRESH] Mensajes actualizados:
         💬 Total mensajes: ${respuestas.length}
        ''');
      } else {
        _logger.e('❌ [CHAT REFRESH] Error: ${detail.observacion}');
      }
    } catch (e) {
      _logger.e('❌ [CHAT REFRESH] Excepción: $e');
    }
  }

  @override
  void onClose() {}
}
