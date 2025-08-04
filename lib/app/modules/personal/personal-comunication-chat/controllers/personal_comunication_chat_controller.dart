import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/helper.dart';
import 'package:elize/app/data/models/personal/comunication/personal_comunication_response_model.dart';
import 'package:elize/app/data/models/representative/comunication/representative_comunication_respuestas_response_model.dart';
import 'package:elize/app/data/providers/personal/comunication/personal_comunication_provider.dart';
import 'package:elize/app/modules/personal/individual-chats-list/controllers/individual_chats_controller.dart';
import 'package:elize/app/modules/widgets/chat_widgets/chat_message_widget.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';

Logger logger = Logger();

/// Controlador simplificado para chat de comunicaciones personales
///
/// FIX: Eliminada toda lógica extra de nombres anteriores, separadores y manejo complejo
/// Maneja intercambio de mensajes entre docentes/administrativos y estudiantes/representantes
class PersonalComunicationChatController extends GetxController {
  // Estados reactivos
  final isLoading = true.obs;
  final isSending = false.obs;
  final idResponseSelected = (-1).obs;
  final messagesWidget = <ChatMessage>[].obs;
  final partnerName = "".obs;

  List<Respuesta> respuestas = [];

  // Dependencias y datos
  late PersonalComunicationProvider pcp;

  /// Comunicación actual
  late PersonalComunication comunication;

  /// ID del estudiante actual
  late int idPersonaEstudiante;

  /// ID del representante actual
  late int idPersonaRepresentante;

  bool _isIdPersonaEstudianteInitialized = false;
  bool _isIdPersonaRepresentanteInitialized = false;
  bool _isPartnerNameInitialized = false;
  bool _isComunicationInitialized = false;

  // Controllers de UI
  final _inputHeight = 55.0.obs;
  final scrollController = ScrollController();
  FocusNode fc = FocusNode();

  PersonalComunicationChatController({required this.pcp});

  void _setComunication(PersonalComunication comunication) {
    if (!_isComunicationInitialized) {
      this.comunication = comunication;
      _isComunicationInitialized = true;
    }
  }

  void _setIdPersonaEstudiante(int value) {
    if (!_isIdPersonaEstudianteInitialized) {
      idPersonaEstudiante = value;
      _isIdPersonaEstudianteInitialized = true;
    }
  }

  void _setIdPersonaRepresentante(int value) {
    if (!_isIdPersonaRepresentanteInitialized) {
      idPersonaRepresentante = value;
      _isIdPersonaRepresentanteInitialized = true;
    }
  }

  void _setPartnerName(String value) {
    if (!_isPartnerNameInitialized) {
      partnerName.value = value;
      _isPartnerNameInitialized = true;
    }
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

  /// Determina si la comunicación es de tipo "recibida" (categoría 1)
  get isRecibida => comunication.idcategoria == 1;

  @override
  void onInit() {
    // FIX: Manejo simplificado de argumentos
    final arguments = Get.arguments;

    logger.i('''
    🔍 [PersonalComunicationChatController] Inicializando:
     • Tipo argumento: ${arguments.runtimeType}
    ''');

    if (arguments is ComunicationChatData) {
      _setComunication(arguments.comunicacion);
      _setIdPersonaEstudiante(arguments.idPersonaEstudiante);
      _setIdPersonaRepresentante(arguments.idPersonaRepresentante);
      _setPartnerName(arguments.nombreChatPartner ?? "");
    } else if (arguments is PersonalComunication) {
      _setComunication(arguments);
      // Extraer idPersonaEstudiante de forma simplificada
      final comunicacionesDetalle = comunication.comunicacionesDetalle ?? [];
      ComunicacionesDetalle? validDestination;

      if (comunicacionesDetalle.isNotEmpty) {
        try {
          validDestination = comunicacionesDetalle.firstWhere(
            (detalle) =>
                detalle.idreceptor2 != null && detalle.idreceptor2! > 0,
          );
        } catch (e) {
          validDestination = comunicacionesDetalle.first;
        }
      }
      _setIdPersonaEstudiante(
          validDestination?.idreceptor2 ?? comunication.idemisor ?? 0);
    } else if (arguments is Map && arguments.containsKey('comunicacion')) {
      _setComunication(arguments['comunicacion'] as PersonalComunication);
      _setIdPersonaEstudiante(arguments['idpersonaEstudiante'] as int? ?? 0);
      _setIdPersonaRepresentante(arguments['idpersonaEstudiante'] as int? ?? 0);
      _setPartnerName(arguments['nombreChatPartner'] as String? ?? "");
    } else {
      logger.e('❌ Tipo de argumento no soportado: ${arguments.runtimeType}');
      showSnackBar('Error: Datos de comunicación inválidos',
          type: TypeSnackBar.error);
      Get.back();
      return;
    }

    logger.i('''
    📨 [PersonalComunicationChatController] Inicializado:
     • idEncabezado: ${comunication.idEncabezado}
     • idPersonaEstudiante: $idPersonaEstudiante
     • idPersonaRepresentante: $idPersonaRepresentante
     • partnerName: $partnerName
    ''');

    // Determinar método de carga simplificado
    if (idPersonaEstudiante > 0) {
      logger.i(' Chat individual - usando loadChatMessages()');
      loadChatMessages();
    } else {
      logger.i('• Comunicación normal - usando getDetail()');
      getDetail();
    }
    super.onInit();
  }

  Future<void> updateComunication(ComunicationChatData arguments) async {
    // Actualizar datos
    _isIdPersonaEstudianteInitialized = false;
    _isIdPersonaRepresentanteInitialized = false;
    _isPartnerNameInitialized = false;
    _isComunicationInitialized = false;

    _setComunication(arguments.comunicacion);
    _setIdPersonaEstudiante(arguments.idPersonaEstudiante);
    _setIdPersonaRepresentante(arguments.idPersonaRepresentante);
    _setPartnerName(arguments.nombreChatPartner ?? "");

    // Recargar datos del chat
    await loadChatMessages();

    // Actualizar UI
    update();
  }

  /// Historial simplificado - solo conversión directa de respuestas a widgets
  /// Eliminada toda lógica de nombres anteriores, separadores y manejo complejo
  void loadHistory() async {
    logger.i('''
    🔄 [PersonalComunicationChatController] Cargando historial simplificado:
     • Total respuestas: ${respuestas.length}
    ''');

    final history = <ChatMessage>[];

    // FIX: Conversión directa sin lógica extra
    for (int i = 0; i < respuestas.length; i++) {
      final respuesta = respuestas[i];
      final isMyMsg = respuesta.respuestaDocente == true ? true : false;

      final chatMessage = ChatMessage(
        subrespuestas: respuesta.subRespuestas!.obs,
        r: respuesta,
        isMyMessage: isMyMsg,
      );

      history.add(chatMessage);
    }

    messagesWidget.value = history;
    _scrollToBottom(); // Asegurar que el scroll esté en la posición correcta
  }

  /// Carga los mensajes del chat individual usando el endpoint /respuestas
  Future<void> loadChatMessages() async {
    try {
      isLoading.value = true;
      final idEmisor = GlobalMemory.to.institution.idpersona;

      logger.i('''
      🔍 [PersonalComunicationChatController] Cargando mensajes del chat:
       • idEncabezado: ${comunication.idEncabezado}
       • idPersonaEstudiante: $idPersonaEstudiante 
       • idPersonaRepresentante: $idPersonaRepresentante
       • idEmisor: $idEmisor
      ''');

      final chatResponse = await pcp.getChatIndividual(
        idComunicacion: comunication.idEncabezado!,
        idPersonaEstudiante: idPersonaEstudiante,
        idPersonaValidacion: comunication.idPersonaValidacion ?? 0,
        idPersonaRepresentante: idPersonaRepresentante,
        idEmisor: idEmisor,
        token: dashboardController.modules.token,
      );

      if (chatResponse.ok == true) {
        messagesWidget.clear();
        respuestas.clear();

        // FIX: Conversión simplificada de ChatIndividual a Respuesta
        if (chatResponse.datos?.isNotEmpty == true) {
          respuestas = chatResponse.datos!.map((chatItem) {
            return Respuesta(
              id: chatItem.id,
              foto: chatItem.foto,
              comentario: chatItem.comentario,
              fechaCreacion: chatItem.fechaCreacion,
              nombres: chatItem.respuestaDocente
                  ? chatItem.nombresDocente
                  : chatItem.nombres,
              respuestaDocente: chatItem.respuestaDocente,
              idPersonaRepresentante: chatItem.idPersonaRepresentante,
              subRespuestas: chatItem.subRespuestas.map((subResp) {
                return Respuesta(
                  id: subResp.id,
                  comentario: subResp.comentario,
                  fechaCreacion: subResp.fechaCreacion,
                  nombres: subResp.nombres,
                  respuestaDocente: subResp.respuestaDocente,
                  subRespuestas: [],
                );
              }).toList(),
            );
          }).toList();
        }

        logger.i('''
        📊 [PersonalComunicationChat] Mensajes cargados:
         • Total mensajes: ${respuestas.length}
        ''');

        loadHistory();
      } else {
        logger
            .e('❌ Error en la respuesta del chat: ${chatResponse.observacion}');
        showSnackBar(chatResponse.observacion ?? 'Error al cargar los mensajes',
            type: TypeSnackBar.warning);
      }
    } catch (e, s) {
      logger.e('''
      ❌ [PersonalComunicationChatController] Error cargando mensajes:
       • Error: $e
       • Stack: $s
      ''');
      if (kDebugMode) {
        print(e);
      }
      showSnackBar(unexpectedError, type: TypeSnackBar.error);
      saveError(
          action: "loadChatMessages",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "loadChatMessages personal chat",
          token: dashboardController.modules.token);
    } finally {
      isLoading.value = false;
    }
  }

  /// Método legacy - usa endpoint /detalle
  Future<void> getDetail() async {
    try {
      isLoading.value = true;

      logger.i('''
      🔍 [PersonalComunicationChatController] Iniciando getDetail:
       • idEncabezado: ${comunication.idEncabezado}
       • isPersonal: ${(comunication.isPersonal ?? false) ? 1 : 0}
       • idCategoria: ${comunication.idcategoria}
      ''');

      var response = await pcp.getDetailComunication(
        idEncabezado: comunication.idEncabezado!,
        isPersonal: (comunication.isPersonal ?? false) ? 1 : 0,
        idCategoria: comunication.idcategoria ?? 0,
        idemisor: comunication.idemisor ?? 0,
        token: dashboardController.modules.token,
      );

      if (response.ok == true) {
        messagesWidget.clear();
        respuestas.clear();

        // Extracción simplificada de respuestas
        if (response.datos?.isNotEmpty == true) {
          respuestas = response.datos!.first.respuestas ?? [];
        }

        logger.i('''
        📊 [PersonalComunicationChat] Detalle cargado:
         • Total elementos: ${response.datos?.length ?? 0}
         • Total respuestas: ${respuestas.length}
        ''');

        loadHistory();
      } else {
        if (response.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: response.observacion);
        } else {
          showSnackBar(response.observacion, type: TypeSnackBar.warning);
        }
      }
    } catch (e, s) {
      logger.e('''
      ❌ [PersonalComunicationChatController] Error en getDetail:
       • Error: $e
       • Stack: $s
      ''');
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

  /// Envío de respuesta simplificado
  Future<List> sendComunication(String text) async {
    var idRespuestaAux = idResponseSelected.value;
    try {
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

      isSending.value = true;

      final idEmisor =
          comunication.idemisor ?? GlobalMemory.to.institution.idpersona;

      logger.i('''
      📤 [PersonalComunicationChatController] Enviando mensaje:
       • Mensaje: $text
       • idEmisor: $idEmisor
       
       • idPersonaRepresentante: ${comunication.idemisor ?? 0}
       • idPersonaEstudiante: $idPersonaEstudiante
       • idComunicacion: ${comunication.idEncabezado}
       • idRespuesta: $idRespuestaAux
      ''');

      var response = await pcp.sendResponseComunication(
          idEmisor: idEmisor,
          idPeriodo: GlobalMemory.to.periodSelected.idperiodo,
          idPersonaEstudiante: idPersonaEstudiante,
          idPersonaRepresentante: idPersonaRepresentante,
          token: dashboardController.modules.token,
          idcomunicacion: comunication.idEncabezado!,
          comentario: text,
          idRespuesta: idRespuestaAux);

      if (response.ok == true) {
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
      logger.e('''
      ❌ [PersonalComunicationChatController] Error enviando mensaje:
       • Error: $e
       • Stack: $s
      ''');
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
        subrespuestas: respuesta.subRespuestas!.obs,
        r: respuesta,
        isMyMessage: false, //
      ),
    );
    scrollToTop();
  }

  /// Auto-scroll hacia el mensaje más reciente
  void scrollToTop() {
    try {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          0.0,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    } catch (e) {
      // ScrollController destruido, ignorar
      logger.w('ScrollController destruido en scrollToTop: $e');
    }
  }

  @override
  void onClose() {
    scrollController.dispose();
    fc.dispose();
    super.onClose();
  }
}
