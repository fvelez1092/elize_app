import 'package:elize/app/data/models/personal/comunication/personal_comunication_response_model.dart';
import 'package:get/get.dart';
import 'package:elize/app/data/providers/personal/comunication/personal_comunication_provider.dart';
import 'package:elize/app/data/models/personal/comunication/individual_chat_response_model.dart';
import 'package:elize/app/modules/global/dashboard/controllers/dashboard_controller.dart';
import 'package:elize/app/modules/personal/personal-comunication/controllers/personal_comunication_controller.dart';
import 'package:elize/app/data/global_memory.dart';
import 'package:logger/logger.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:flutter/foundation.dart';
import 'package:elize/app/routes/app_pages.dart';

// Logger para debug y seguimiento
final Logger _logger = Logger(
  printer: PrettyPrinter(
    methodCount: 2,
    errorMethodCount: 8,
    lineLength: 120,
    colors: true,
    printEmojis: true,
    printTime: false,
  ),
);

class ComunicationChatData {
  final PersonalComunication comunicacion;
  final int idPersonaEstudiante;
  final int idPersonaRepresentante;
  final String? nombreChatPartner;

  ComunicationChatData({
    required this.comunicacion,
    required this.idPersonaEstudiante,
    required this.idPersonaRepresentante,
    this.nombreChatPartner,
  });
}

/// Controlador para manejar chats individuales organizados por comunicación 
class IndividualChatsController extends GetxController {
  late final PersonalComunicationProvider _provider;
  late final DashboardController _dashboardController;

  // Estados reactivos
  final isLoading = false.obs;
  final chats = <IndividualChatItem>[].obs;
  final currentComunicacionId = 0.obs;
  final mensajeAdicional = ''.obs; // Mensaje adicional del backend
  // 'notification', 'communication_detail', 'active_chats'
  final accessFlow = ''.obs;
  final comunicacionBase = Rxn<PersonalComunication>();

  IndividualChatsController(this._provider);

  @override
  void onInit() {
    super.onInit();
    _dashboardController = Get.find<DashboardController>();
    _logger.i('🚀 IndividualChatsController initialized');
    _processArguments();
  }

  /// Procesa los argumentos recibidos para determinar el flujo de acceso
  void _processArguments() {
    try {
      final arguments = Get.arguments;

      if (arguments != null && arguments is Map<String, dynamic>) {
        // Flujo desde notificación -> chat directo
        if (arguments.containsKey('notification_chat_id')) {
          accessFlow.value = 'notification';
          currentComunicacionId.value = arguments['comunicacion_id'] ?? 0;

          _loadDirectChat(arguments['notification_chat_id'], arguments['nombreChatPartner'] ?? "");
          return;
        }

        // Flujo desde active-chats -> lista estudiantes 
        if (arguments.containsKey('source') &&
            arguments['source'] == 'active-chats') {
          accessFlow.value = 'active-chats';
          // Se asigna la comunicación a comunicaciónBase
          comunicacionBase.value = arguments['comunicacion'];

          if (comunicacionBase.value != null) {
            currentComunicacionId.value =
                comunicacionBase.value!.idEncabezado ?? 0;

            final idComunicacion = comunicacionBase.value?.idEncabezado ?? 0;

            if (idComunicacion == 0 && kDebugMode) {
              showSnackBar(
                'Debug Error: No se ha especificado una comunicación válida',
                type: TypeSnackBar.error,
              );
              _logger.e('❌ Error: Comunicación no válida (ID 0)');
              return;
            }
            loadIndividualChats(comunicacionId: idComunicacion);
            return;
          }
        }

        // Flujo desde detalle de comunicación -> lista estudiantes
        if (arguments.containsKey('source') &&
            arguments['source'] == 'communication_detail') {
          accessFlow.value = 'communication_detail';

          // USAR COMUNICACIÓN COMPLETA si está disponible
          if (arguments.containsKey('comunicacion')) {
            comunicacionBase.value = arguments['comunicacion'];
            currentComunicacionId.value =
                comunicacionBase.value?.idEncabezado ?? 0;
          } else if (arguments.containsKey('comunicacion_id')) {
            currentComunicacionId.value = arguments['comunicacion_id'];
          }

          if (currentComunicacionId.value > 0) {
            loadIndividualChats(comunicacionId: currentComunicacionId.value);
          } else {
            throw Exception('ID de comunicación no válido');
          }
          return;
        }

        // Flujo legacy - mantener compatibilidad
        if (arguments.containsKey('comunicacion_id')) {
          accessFlow.value = 'communication_detail';
          currentComunicacionId.value = arguments['comunicacion_id'];
          _logger.i(
              '📋 Access flow: Legacy communication detail -> Chats individuales');
          loadIndividualChats(comunicacionId: arguments['comunicacion_id']);
          return;
        }
      }

      // Flujo por defecto: chats activos -> lista estudiantes
      accessFlow.value = 'active_chats';
      throw Exception(
          'Se requiere una comunicación específica para acceder a los chats individuales');
    } catch (e, stackTrace) {
      _logger.e('❌ Error processing arguments: $e');
      _logError('_processArguments', e, stackTrace);
      accessFlow.value = 'active_chats';
      // ERROR: No se puede acceder sin una comunicación específica
      showSnackBar(
        'Error: Se requiere una comunicación específica',
        type: TypeSnackBar.error,
      );
    }
  }

  /// Carga la lista de chats individuales para una comunicación específica
  ///
  /// DIFERENCIACIÓN DEL PARÁMETRO idPersonaEstudiante:
  /// - accessFlow 'notification': Envía idPersonaEstudiante específico (filtrar un solo chat)
  /// - accessFlow 'active-chats' o 'communication_detail': NO envía idPersonaEstudiante (mostrar todos los chats)
  Future<void> loadIndividualChats({required int comunicacionId}) async {
    try {
      isLoading.value = true;

      final targetComunicacionId = comunicacionId;

      if (targetComunicacionId <= 0) {
        throw Exception(
            'ID de comunicación no válido: $targetComunicacionId. Debe especificar una comunicación específica.');
      }

      // ASEGURAR que tenemos la comunicación base antes de continuar
      await _loadComunicacionBaseFromId(targetComunicacionId);

      // Determinar si enviar idPersonaEstudiante
      int? idPersonaEstudianteParam;
      if (accessFlow.value == 'notification') {
        // Para notificaciones: enviar ID específico para mostrar solo ese chat
        final arguments = Get.arguments;
        if (arguments != null && arguments is Map<String, dynamic>) {
          idPersonaEstudianteParam = arguments['notification_chat_id'];
        }
      } else {
        // Para active-chats y communication_detail: NO enviar idPersonaEstudiante (mostrar todos)
        _logger.i(
            '📋 [${accessFlow.value.toUpperCase()}] Mostrando todos los estudiantes (sin filtro)');
      }

      // Llamadas al provider usando nuevo método con diferenciación inteligente
      final chatResponse = await _provider.getIndividualChatsNew(
        idEmisor: GlobalMemory.to.institution.idpersona,
        idPeriodo: GlobalMemory.to.periodSelected.idperiodo,
        idComunicacion: targetComunicacionId,
        token: _dashboardController.modules.token,
        idPersonaEstudiante:
            idPersonaEstudianteParam, // 🎯 Parámetro diferenciado
      );

      if (chatResponse.ok != true) {
        final exception =
            '❌ Error obteniendo chats individuales: ${chatResponse.observacion}';
        _logger.e(exception);
        throw Exception(exception);
      }

      mensajeAdicional.value = chatResponse.mensajeAdicional ?? '';
      chats.value = chatResponse.datos ?? [];

      _logger.w(''' Datos asignados correctamente:
         • Mensaje adicional final: "${mensajeAdicional.value}
         • Total chats cargados: ${chats.length}''');
    } catch (e, stackTrace) {
      _logger.e('❌ Error loading individual chats: $e');
      _logError('loadIndividualChats', e, stackTrace);
      showSnackBar(
        'Error al cargar los chats individuales',
        type: TypeSnackBar.error,
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// Carga un chat directo específico (flujo desde notificación)
  Future<void> _loadDirectChat(int chatId, String? nombreChatPartner) async {
    try {
      isLoading.value = true;
      _logger.i('💬 Loading direct chat: $chatId');

      // Obtener idPersonaEstudiante de los argumentos para notificaciones
      final arguments = Get.arguments as Map<String, dynamic>;
      final idPersonaEstudiante = arguments['idPersonaEstudiante'] ?? 0;
      final idPersonaRepresentante = arguments['idPersonaRepresentante'] ?? 0;
      final comunicacionId = arguments['comunicacion_id'] ?? 0;
      // Nc  

      if (idPersonaEstudiante == 0 || comunicacionId == 0) {
        _logger
            .e('❌ Datos insuficientes para abrir el chat desde notificación');
        throw Exception(
            'Datos insuficientes para abrir el chat desde notificación');
      }

      // Crear comunicación temporal para navegación directa
      final comunicacionTemp = PersonalComunication(
        idEncabezado: comunicacionId,
        asunto: 'Chat desde notificación',
        detalle: 'Conversación iniciada desde notificación',
        idemisor: GlobalMemory.to.institution.idpersona,
        isPersonal: true,
        enviarRespuesta: true,
      );

      // Navegar directamente al chat específico
      Get.toNamed(Routes.personalComunicationChat,
          arguments: ComunicationChatData(
            comunicacion: comunicacionTemp,
            idPersonaEstudiante: idPersonaEstudiante,
            idPersonaRepresentante: idPersonaRepresentante,
            nombreChatPartner: nombreChatPartner ??"",
          ));

      _logger.i(' Direct chat loaded successfully');
    } catch (e, stackTrace) {
      _logger.e('❌ Error loading direct chat: $e');
      _logError('_loadDirectChat', e, stackTrace);
      showSnackBar(
        'Error al acceder al chat desde notificación',
        type: TypeSnackBar.error,
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// Refresca la lista de chats
  Future<void> refreshChats() async {
    _logger.i('🔄 Refreshing chats...');
    // Usar el ID actual si está disponible, si no usar 0 para obtener todos
    final comunicacionId =
        currentComunicacionId.value > 0 ? currentComunicacionId.value : 0;
    await loadIndividualChats(comunicacionId: comunicacionId);
  }

  /// Carga la comunicación completa si solo tenemos el ID
  /// Esto es necesario para mantener compatibilidad con navegación legacy
  Future<void> _loadComunicacionBaseFromId(int comunicacionId) async {
    try {
      // Usar PersonalComunicationController para buscar la comunicación
      if (Get.isRegistered<PersonalComunicationController>()) {
        final personalController = Get.find<PersonalComunicationController>();

        // Buscar en comunicaciones de representante primero
        PersonalComunication? foundComunication = personalController
            .comunicationsRepre
            .firstWhereOrNull((c) => c.idEncabezado == comunicacionId);

        // Si no se encuentra, buscar en comunicaciones personales
        foundComunication ??= personalController.comunicationsPerso
            .firstWhereOrNull((c) => c.idEncabezado == comunicacionId);

        if (foundComunication != null) {
          comunicacionBase.value = foundComunication;
        } else {
          // Crear comunicación mínima para evitar errores
          comunicacionBase.value = PersonalComunication(
            idEncabezado: comunicacionId,
            asunto: 'La comunicación no se receptó adecuadamente',
            detalle: 'Comunicación cargada desde ID',
            enviarRespuesta: true,
          );
        }
      } else {
        _logger.e('❌ PersonalComunicationController no está registrado');
        throw Exception('No se puede cargar la comunicación');
      }
    } catch (e, stackTrace) {
      _logger.e('❌ Error cargando comunicación base: $e');
      _logError('_loadComunicacionBaseFromId', e, stackTrace);
      rethrow;
    }
  }

  // TODO: Función para marca un chat como leído

  /// Registra errores para debugging y análisis
  void _logError(String action, dynamic error, StackTrace stackTrace) {
    if (kDebugMode) {
      _logger.e('Error in $action: $error');
      _logger.e('StackTrace: $stackTrace');
    }

    // TODO: Integrar con sistema de logging existente
    // saveError(
    //   action: action,
    //   error: error.toString(),
    //   stackTrace: stackTrace.toString(),
    //   proceso: "IndividualChatsController - $action",
    //   token: _dashboardController.modules.token,
    // );
  }

  /// Getters para facilitar el acceso a datos
  bool get hasChats => chats.isNotEmpty;
  bool get isFromNotification => accessFlow.value == 'notification';
  bool get isFromCommunicationDetail => accessFlow.value == 'communication_detail';
  bool get isFromActiveChats => accessFlow.value == 'active_chats';

  // Getters para compatibilidad con la vista
  List<IndividualChatItem> get chatsIndividuales => chats;

  // Map<String, dynamic> get estadistics => {
  //       'total': chats.length,
  //       'unread': chats.fold(0, (sum, chat) => sum + (chat['unread_count'] as int? ?? 0)),
  //       'active': chats.where((chat) => chat['estado'] == 'active').length,
  //     };

  /// Métodos de utilidad para la vista con datos reales del backend
  String getNombreRepresentante(IndividualChatItem chat) {
    String? nombres = chat.representante?.nombres;
    if (nombres == null) {
      _logger.e('❌ Nombres del representante: $nombres / Vista Chats individuales');
      return 'Sin representante';
    }
    return nombres;
  }

  String getNombreEstudiante(IndividualChatItem chat) {
      String? nombres = chat.estudiante?.nombres;
      if (nombres == null) {
      _logger.e('❌ Nombres del estudiante: $nombres / Vista Chats individuales');
      return 'Sin estudiante';
    }
    return nombres;
  }

  String getCursoParalelo(IndividualChatItem chat) {
    String? curso = chat.estudiante?.curso;
    if (curso == null) {
      _logger.e('❌ Curso del estudiante: $curso / Vista Chats individuales');
      return 'Sin curso';
    }
    return curso;
  }

  String getUltimoMensaje(IndividualChatItem chat) {
    String? ultimoMensaje = chat.ultimoMensaje?.comentario;
    if (ultimoMensaje == null) {
      _logger.e('❌ Último mensaje: $ultimoMensaje');
    }
    return chat.ultimoMensaje?.comentario ?? 'Sin mensajes';
  }

  DateTime? getFechaUltimoMensaje(IndividualChatItem chat) {
    DateTime? fecha = chat.ultimoMensaje?.fechaCreacion;
    if (fecha == null) {
      _logger.e('❌ Fecha del último mensaje: $fecha / Vista Chats individuales');
      return null;
    }
    return fecha;
  }

  // bool isVisto(IndividualChatItem chat) {
  //   return chat.estadisticas.visto ?? false;
  // }

  // String? getVistoPlataforma(Map<String, dynamic> chat) {
  //   return chat['visto_plataforma'];
  // }

  /// Abre un chat individual específico
  void navigateToIndividualChat(IndividualChatItem chat) {
    try {
      // VALIDACIÓN: Verificar que tenemos todos los datos necesarios
      if (comunicacionBase.value == null) {
        _logger.e(
            '❌ comunicacionBase.value es null - no se puede navegar al chat');
        showSnackBar(
          'Error: Información de comunicación no disponible',
          type: TypeSnackBar.error,
        );
        return;
      }

      if (chat.estudiante?.idPersonaEstudiante == null) {
        _logger.e('❌ ID del estudiante es null - no se puede navegar al chat');
        showSnackBar(
          'Error: Información del estudiante no disponible',
          type: TypeSnackBar.error,
        );
        return;
      }


      if (chat.representante?.idPersonaRepresentante == null) {
        _logger.e('❌ ID del representante es null - no se puede navegar al chat');
        showSnackBar(
          'Error: Información del representante no disponible',
          type: TypeSnackBar.error,
        );
        return;
      }

      final comunicacion = comunicacionBase.value!; 
      final idPersonaEstudiante = chat.estudiante!.idPersonaEstudiante!;
      final idPersonaRepresentante = chat.representante!.idPersonaRepresentante!;
      final nombreChatPartner = chat.estudiante?.nombres ?? "Nombre desconocido";

      logger.w("Los nombres del estudiante $nombreChatPartner");

      Get.toNamed(Routes.personalComunicationChat,
          arguments: ComunicationChatData(
              comunicacion: comunicacion,
              idPersonaEstudiante: idPersonaEstudiante,
              idPersonaRepresentante: idPersonaRepresentante,
              nombreChatPartner: nombreChatPartner,
              ));
    } catch (e, stackTrace) {
      _logger.e('❌ Error navegando a chat individual: $e');
      _logError('navigateToIndividualChat', e, stackTrace);
      showSnackBar(
        'Error al abrir el chat individual',
        type: TypeSnackBar.error,
      );
    }
  }

  @override
  void onClose() {
    _logger.i('🔚 IndividualChatsController disposed');
    super.onClose();
  }
}
