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
import 'package:elize/app/helpers/logger_profile.dart';

final logger = getLogger('ComunicationChatController');

/// Controlador simplificado para chat de comunicaciones de representantes
///
/// FIX: Eliminada toda lógica extra de nombres anteriores y separadores
/// Usa directamente los datos del modelo Respuesta
class ComunicationChatController extends GetxController {
  final isLoading = true.obs;
  final messagesWidget = <ChatMessage>[].obs;
  ComunicationChatProvider ccp;

  late Comunication comunication;
  List<Respuesta> respuestas = [];

  // honestamente no sé por qué se usan estas, pero las dejo por si acaso
  final count = 0.obs;
  late TickerProvider tp;

  // Controllers de UI
  final _inputHeight = 55.0.obs;
  final scrollController = ScrollController();
  FocusNode fn = FocusNode();

  ComunicationChatController({required this.ccp});

  @override
  void onInit() {
    comunication = Get.arguments;
    getDetail();
    super.onInit();
  }

  void setearTickerProvider(TickerProvider tp) {
    this.tp = tp;
  }

  /// Maneja cambios en la altura del input y ajusta el scroll
  void handleInputHeightChanged(double height) {
    if (height != _inputHeight.value) {
      _inputHeight.value = height;
      // Dar tiempo para que el layout se actualice
      Future.delayed(const Duration(milliseconds: 50), () {
        try {
          if (scrollController.hasClients) {
            scrollController.animateTo(
              scrollController.position.maxScrollExtent,
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOut,
            );
          }
        } catch (e) {
          // ScrollController destruido, ignorar
          logger
              .w('ScrollController destruido en handleInputHeightChanged: $e');
        }
      });
    }
  }

  /// Asegura que el scroll esté en la posición correcta después de cargar mensajes
  void _scrollToBottom() {
    try {
      if (scrollController.hasClients) {
        Future.delayed(const Duration(milliseconds: 100), () {
          try {
            scrollController.animateTo(
              scrollController.position.maxScrollExtent,
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOut,
            );
          } catch (e) {
            // ScrollController destruido durante el delay, ignorar
            logger
                .w('ScrollController destruido en _scrollToBottom delayed: $e');
          }
        });
      }
    } catch (e) {
      // ScrollController destruido, ignorar
      logger.w('ScrollController destruido en _scrollToBottom: $e');
    }
  }

  /// FIX: Historial simplificado - solo conversión directa de respuestas a widgets
  /// Eliminada toda lógica de nombres anteriores, separadores y manejo complejo
  void loadHistory() async {
    logger.i('''
    🔄 [ComunicationChatController] Cargando historial simplificado:
     • Total respuestas: ${respuestas.length}
    ''');

    final history = <ChatMessage>[];

    // FIX: Conversión directa sin lógica extra
    for (int i = 0; i < respuestas.length; i++) {
      final respuesta = respuestas[i];
      final isMyMsg = respuesta.respuestaDocente == true ? false : true;

      final chatMessage = ChatMessage(
        r: respuesta,
        isMyMessage: isMyMsg,
      );

      history.add(chatMessage);
    }

    messagesWidget.value = history;
    _scrollToBottom(); // Asegurar que el scroll esté en la posición correcta
  }

  /// Obtiene el detalle completo del chat desde el servidor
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
          idPersonaEstudiante:
              dashboardController.representativeSelected!.idpersonaEstudiante,
          idPersonaRepresentante: GlobalMemory.to.institution.idpersona,
          idemisor: comunication.idEmisor ?? 0,
          token: dashboardController.modules.token,
          idPersonaValidacion: comunication.idPersonaValidacion,
          idcomunicacion: comunication.id!);

      logger.w(
          "El idPersonaValidacion: ${comunication.idPersonaValidacion} pero al obtener el chat completo!");

      if (detail.ok) {
        for (var element in messagesWidget) {
          element.animationController?.dispose();
        }

        messagesWidget.clear();
        respuestas.clear();
        respuestas = detail.datos;

        isLoading.value = false;
        loadHistory();

        _updateCommunicationStatus();
      } else {
        if (detail.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: detail.observacion);
        } else {
          showSnackBar(detail.observacion, type: TypeSnackBar.warning);
        }
      }
    } catch (e, s) {
      logger.e('''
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

  /// Actualiza la comunicación del chat actual con una nueva comunicación
  ///
  /// Permite reutilizar el controlador existente sin crear uno nuevo,
  /// evitando conflictos de navegación y mejorando la experiencia del usuario.
  ///
  /// [newComunication] - La nueva comunicación a cargar
  Future<void> updateComunication(Comunication newComunication) async {
    try {
      logger.i('''
      🔄 [CHAT UPDATE] Actualizando comunicación:
       • Anterior ID: ${comunication.id}
       • Nueva ID: ${newComunication.id}
       • Anterior Emisor: ${comunication.idEmisor}
       • Nuevo Emisor: ${newComunication.idEmisor}
      ''');

      // Limpiar estado actual
      isLoading.value = true;

      // Limpiar mensajes y animaciones existentes
      for (var element in messagesWidget) {
        element.animationController?.dispose();
      }
      messagesWidget.clear();
      respuestas.clear();

      // Actualizar con la nueva comunicación
      comunication = newComunication;

      // Recargar datos del chat
      await getDetail();

      logger.i('✅ [CHAT UPDATE] Comunicación actualizada exitosamente');
    } catch (e, s) {
      logger.e('''
      ❌ [CHAT UPDATE] Error actualizando comunicación:
       • Error: $e
       • Stack: $s
      ''');

      // En caso de error, intentar recargar la comunicación original
      showSnackBar('Error actualizando el chat', type: TypeSnackBar.error);
      saveError(
        action: "update",
        error: e.toString(),
        stackTrace: s.toString(),
        proceso: "updateComunication representante",
        token: dashboardController.modules.token,
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// FIX: Actualización simplificada del estado de comunicación
  /// Elimina una comunicación específica de la lista de "no leídas" (dontReadComunications).
  /// Marca esa misma comunicación como vista (visto: true) en la lista
  ///  general de comunicaciones (allComunications).
  void _updateCommunicationStatus() {
    var comunicationToRemove = Get.find<HomeController>()
        .dontReadComunications
        .firstWhereOrNull((element) => element.id == comunication.id);
    if (comunicationToRemove != null) {
      Get.find<HomeController>()
          .dontReadComunications
          .remove(comunicationToRemove);
    }

    var comunicationComunicationToUpdate = Get.find<ComunicationsController>()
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

      logger.w("El idemisor es: ${comunication.idEmisor}");

      var response = await ccp.sendResponseComunication(
          idPeriodo: dashboardController.representativeSelected!.idperiodo,
          idPersonaEstudiante:
              dashboardController.representativeSelected!.idpersonaEstudiante,
          idPersonaRepresentante: GlobalMemory.to.institution.idpersona,
          idEmisor: comunication.idEmisor!,
          token: dashboardController.modules.token,
          idcomunicacion: comunication.id!,
          idPersonaValidacion: comunication.idPersonaValidacion,
          comentario: text);

      logger.w(
          "El idPersonaValidacion: ${comunication.idPersonaValidacion} | en sendComunication del representante.");

      if (response.ok) {
        return true;
      } else {
        if (response.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: response.observacion);
        } else {
          showSnackBar(response.observacion, type: TypeSnackBar.warning);
        }
        return false;
      }
    } catch (e, s) {
      logger.e('''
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

        logger.i('''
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
      final conecction = ConnectionSubscriptionController.to.status.value;
      if (conecction == ConnecctionStatus.offline) {
        logger.e('❌ [CHAT REFRESH] Sin conexión a internet');
        return;
      }

      var detail = await ccp.getChatComplete(
          idPeriodo: dashboardController.representativeSelected!.idperiodo,
          idPersonaEstudiante:
              dashboardController.representativeSelected!.idpersonaEstudiante,
          idPersonaRepresentante: GlobalMemory.to.institution.idpersona,
          idemisor: comunication.idEmisor ?? 0,
          token: dashboardController.modules.token,
          idPersonaValidacion: comunication.idPersonaValidacion,
          idcomunicacion: comunication.id!);

      if (detail.ok) {
        for (var element in messagesWidget) {
          element.animationController?.dispose();
        }
        messagesWidget.clear();
        respuestas.clear();

        respuestas = detail.datos;
        loadHistory();
      } else {
        logger.e('❌ [CHAT REFRESH] Error: ${detail.observacion}');
      }
    } catch (e) {
      logger.e('❌ [CHAT REFRESH] Excepción: $e');
    }
  }

  @override
  void onClose() {
    // Temporalmente comentar dispose de scrollController para prevenir referencias obsoletas
    // durante recreación de controladores en cambio de representado
    // scrollController.dispose();
    fn.dispose();
    super.onClose();
  }
}
