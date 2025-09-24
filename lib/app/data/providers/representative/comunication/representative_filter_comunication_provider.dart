import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/representative/comunication/representative_filter_comunication_response_model.dart';
import 'package:elize/app/helpers/api_constants.dart';
import 'package:elize/app/helpers/error_management_helper.dart';
// import 'package:elize/app/helpers/error_management_helper.dart';
// import 'package:elize/app/helpers/api_constants.dart';
import 'package:get/get.dart';

/// Provider para gestionar los filtros de comunicaciones del módulo Representante
///
/// Responsabilidades:
/// - Obtener filtros disponibles para comunicaciones
/// - Gestionar categorías, tipos, prioridades y estados
/// - Proporcionar opciones de filtrado dinámicas
///
/// Endpoints:
/// - GET /filtros - Obtiene todos los filtros disponibles
///
/// Este provider es específico para el representante y maneja
/// los filtros que permiten organizar y buscar comunicaciones
/// de manera eficiente.
class RepresentativeFilterComunicationProvider extends GetConnect {
  // ════════════════════════════════════════════════════════════════════════
  // CONFIGURACIÓN INICIAL
  // ════════════════════════════════════════════════════════════════════════

  @override
  void onInit() {
    // Configurar URL base específica para filtros de representante
    httpClient.baseUrl =
        GlobalMemory.to.apiUrl + RepresentativeEndpoints.communication;
    httpClient.timeout = Duration(seconds: ApiConfig.timeout);
  }

  // ════════════════════════════════════════════════════════════════════════
  // MÉTODOS DE OBTENCIÓN DE FILTROS
  // ════════════════════════════════════════════════════════════════════════

  /// Obtiene todos los filtros disponibles para las comunicaciones del representante
  ///
  /// [token] Token de autenticación del usuario
  /// [idPersonaEstudiante] ID del estudiante representado
  /// [idPersonaRepresentante] ID del representante
  ///
  /// Returns: Objeto con todos los filtros disponibles:
  /// - Categorías (Recibido, Enviado, Borrador, etc.)
  /// - Tipos de comunicación (General, Disciplinario, etc.)
  /// - Prioridades (Normal, Preocupante, Urgente)
  /// - Estados (Leído, No leído, etc.)
  /// - Opciones de archivos (Con archivos, Sin archivos)
  ///
  /// Los filtros se obtienen dinámicamente del backend y pueden
  /// variar según la institución y configuración del sistema.
  Future<FilterComunicationResponseModel> getFiltros({
    required String token,
    required int idPersonaEstudiante,
    required int idPersonaRepresentante,
  }) async {
    final url =
        '/filtros?idpersona_estudiante=$idPersonaEstudiante&idpersona_representante=$idPersonaRepresentante';

    try {
      final response = await get(url, headers: {"x-access-token": token});
      return FilterComunicationResponseModel.fromJson(response.body);
    } catch (e) {
      ErrorManagementHelper.error(
        "Error obteniendo filtros de comunicación",
        details: "Error: $e",
      );
      return _createErrorResponse("Error obteniendo filtros: $e");
    }
  }

  // ════════════════════════════════════════════════════════════════════════
  // MÉTODOS AUXILIARES PRIVADOS
  // ════════════════════════════════════════════════════════════════════════

  /// Crea una respuesta de error estándar para manejo de excepciones
  ///
  /// [message] Mensaje de error descriptivo
  ///
  /// Returns: FilterComunicationResponseModel con estado de error
  FilterComunicationResponseModel _createErrorResponse(String message) {
    return FilterComunicationResponseModel(
      ok: false,
      observacion: message,
      datos: null,
    );
  }
}
