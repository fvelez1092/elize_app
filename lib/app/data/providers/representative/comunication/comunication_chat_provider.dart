import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/helpers/error_management_helper.dart';
import 'package:elize/app/helpers/api_constants.dart';
import 'package:elize/app/data/models/representative/comunication/representative_comunication_respuestas_response_model.dart';
import 'package:get/get.dart';

/// Provider para gestionar el chat de comunicaciones del módulo Representante
///
/// Responsabilidades:
/// - Obtener historial completo de chat de una comunicación
/// - Enviar nuevas respuestas al chat
/// - Gestionar la comunicación bidireccional Personal ↔ Representante
///
/// Endpoints principales:
/// - GET / - Obtiene historial completo del chat
/// - POST / - Envía nueva respuesta al chat
///
/// Este provider maneja específicamente las funcionalidades de chat
/// en tiempo real para comunicaciones que permiten respuestas interactivas
/// entre el personal docente/administrativo y los representantes.
class ComunicationChatProvider extends GetConnect {
  // ════════════════════════════════════════════════════════════════════════
  // CONFIGURACIÓN INICIAL
  // ════════════════════════════════════════════════════════════════════════

  @override
  void onInit() {
    // Configurar decoder personalizado para respuestas de chat
    httpClient.defaultDecoder = (map) {
      return ComunicationRespuestasResponseModel.fromJson(map);
    };

    // Configurar URL base según el tipo de usuario
    httpClient.baseUrl = GlobalMemory.to.apiUrl +
        (GlobalMemory.to.isStudent
            ? StudentEndpoints.communication
            : RepresentativeEndpoints.communicationChat);
    httpClient.timeout = Duration(seconds: ApiConfig.timeout);
  }

  // ════════════════════════════════════════════════════════════════════════
  // MÉTODOS DE GESTIÓN DE CHAT
  // ════════════════════════════════════════════════════════════════════════

  /// Obtiene el historial completo de chat para una comunicación específica
  ///
  /// [idPeriodo] ID del período académico
  /// [idemisor] ID del emisor original de la comunicación
  /// [idPersonaEstudiante] ID del estudiante representado
  /// [idPersonaRepresentante] ID del representante
  /// [idcomunicacion] ID de la comunicación base del chat
  /// [token] Token de autenticación
  ///
  /// Returns: Historial completo del chat con todas las respuestas
  /// ordenadas cronológicamente, incluyendo información del emisor
  /// de cada mensaje y timestamps.
  Future<ComunicationRespuestasResponseModel> getChatComplete({
    required int idPeriodo,
    required int idemisor,
    required int idPersonaEstudiante,
    required int idPersonaRepresentante,
    required int idcomunicacion,
    int? idPersonaValidacion,
    required String token,
  }) async {
    final url =
        '?periodo=$idPeriodo&idpersona_estudiante=$idPersonaEstudiante&idpersona_validacion=${idPersonaValidacion ?? 0}&idpersona_representante=$idPersonaRepresentante&idcomunicacion=$idcomunicacion&idemisor=$idemisor';

    try {
      final response = await get(url, headers: {"x-access-token": token});
      return response.body;
    } catch (e) {
      ErrorManagementHelper.error(
        "Error obteniendo historial de chat",
        details: "Error: $e",
      );
      return _createErrorResponse("Error obteniendo historial de chat: $e");
    }
  }

  /// Envía una nueva respuesta al chat de una comunicación
  ///
  /// [idPeriodo] ID del período académico
  /// [idPersonaEstudiante] ID del estudiante representado
  /// [idPersonaRepresentante] ID del representante
  /// [idcomunicacion] ID de la comunicación a la que se responde
  /// [idEmisor] ID del emisor de la respuesta (representante)
  /// [comentario] Contenido del mensaje a enviar
  /// [token] Token de autenticación
  ///
  /// Returns: Confirmación del envío y posible actualización del chat
  ///
  /// Nota: El comentario puede contener texto plano o HTML básico
  /// para formato. El sistema valida y sanitiza el contenido antes
  /// de almacenarlo.
  Future<ComunicationRespuestasResponseModel> sendResponseComunication({
    required int idPeriodo,
    required int idPersonaEstudiante,
    required int idPersonaRepresentante,
    required int idcomunicacion,
    required int idEmisor,
    required int? idPersonaValidacion,
    required String comentario,
    required String token,
  }) async {
    var body = {
      "idpersona_estudiante": idPersonaEstudiante,
      "idpersona_representante": idPersonaRepresentante,
      "idcomunicacion": idcomunicacion,
      "idemisor": idEmisor,
      "idperiodo": idPeriodo,
      "comentario": comentario,
      "idPersonaValidacion": idPersonaValidacion,
    };

    try {
      final response = await post('', body, headers: {"x-access-token": token});
      return response.body;
    } catch (e) {
      ErrorManagementHelper.error(
        "Error enviando mensaje de chat",
        details: "Error: $e",
      );
      return _createErrorResponse("Error enviando mensaje: $e");
    }
  }

  // ════════════════════════════════════════════════════════════════════════
  // MÉTODOS AUXILIARES PRIVADOS
  // ════════════════════════════════════════════════════════════════════════

  /// Crea una respuesta de error estándar para manejo de excepciones
  ///
  /// [message] Mensaje de error descriptivo
  ///
  /// Returns: ComunicationRespuestasResponseModel con estado de error
  ComunicationRespuestasResponseModel _createErrorResponse(String message) {
    return ComunicationRespuestasResponseModel(
      ok: false,
      exit: null,
      observacion: message,
      datos: <Respuesta>[],
      verNotas: false,
    );
  }
}
