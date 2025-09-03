//import 'package:elize/app/helper.dart';
import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/student/comunications/student_comunications_response_model.dart';
import 'package:get/get.dart';
import 'package:elize/app/helpers/logger_profile.dart';
import 'package:elize/app/helpers/api_constants.dart';
import 'package:elize/app/helpers/error_management_helper.dart';

final logger = getLogger('StudentComunicationProvider');

/// Provider para gestionar las comunicaciones del módulo Estudiante
///
/// Responsabilidades:
/// - Obtener comunicaciones no leídas
/// - Listar comunicaciones
/// - Obtener detalles de comunicaciones específicas
///
/// Endpoints principales:
/// - GET /no-leidas - Comunicaciones no leídas
/// - GET /todas - Lista de comunicaciones
/// - GET /ver-detalle-comunicacion - Detalle específico

class StudentComunicationProvider extends GetConnect {
  // ════════════════════════════════════════════════════════════════════════
  // CONFIGURACIÓN INICIAL
  // ════════════════════════════════════════════════════════════════════════

  @override
  void onInit() {
    //httpClient.baseUrl = GlobalMemory.to.apiUrl + studentComunicationUrl;
    httpClient.baseUrl = GlobalMemory.to.apiUrl + StudentEndpoints.communication;
    //httpClient.baseUrl = UrlBuilder.buildProductionUrl(StudentEndpoints.communication);
    httpClient.timeout = Duration(seconds: ApiConfig.timeout);
    super.onInit();
  }

  // ════════════════════════════════════════════════════════════════════════
  // MÉTODOS DE OBTENCIÓN DE DATOS
  // ════════════════════════════════════════════════════════════════════════

  /// Obtiene las comunicaciones no leídas para un representante
  ///
  /// [idPersonaEstudiante] ID del estudiante representado
  /// [idPersonaRepresentante] ID del representante
  /// [token] Token de autenticación
  ///
  /// Returns: Lista de comunicaciones no leídas
  Future<StudentComunicationResponse> getDontReadComunication({
    required int idPersonaEstudiante,
    required int idPersonaRepresentante,
    required String token,
  }) async {
    try {
      String url =
          '/no-leidas?idpersona_estudiante=$idPersonaEstudiante&idpersona_representante=$idPersonaRepresentante';

      final response = await get(url, headers: {"x-access-token": token});

      var parsedResponse = StudentComunicationResponse.fromJson(response.body);
      return parsedResponse;
    } catch (e) {
      ErrorManagementHelper.error(
        "Error al obtener comunicaciones no leídas",
        details: "Error parsing response: $e",
      );

      return _createErrorResponse("Error parsing response: $e");
    }
  }

  /// Obtiene lista de comunicaciones
  ///
  /// [idPersonaEstudiante] ID del estudiante representado
  /// [idPersonaRepresentante] ID del representante
  /// [page] Número de página para paginación
  /// [tipo] Filtro por tipo de comunicación (opcional)
  /// [search] Término de búsqueda (opcional)
  /// [token] Token de autenticación
  ///
  /// Returns: Lista paginada de comunicaciones con debug info
  Future<StudentComunicationResponse> getComunications({
    required int idPersonaEstudiante,
    required int idPersonaRepresentante,
    required int page,
    required int tipo,
    String search = '',
    required String token,
  }) async {
    ////print(body);
    final response = await get(
      '/todas?&idpersona_estudiante=$idPersonaEstudiante&idpersona_representante=$idPersonaRepresentante&pagina=$page&tipo=$tipo&dato=$search',
      headers: {"x-access-token": token},
    );
    return StudentComunicationResponse.fromJson(response.body);
  }

  /// Obtiene el detalle completo de una comunicación específica
  ///
  /// [idPeriodo] ID del período académico
  /// [idPersonaEstudiante] ID del estudiante
  /// [idPersonaRepresentante] ID del representante
  /// [idcomunicacion] ID de la comunicación a consultar
  /// [token] Token de autenticación
  ///
  /// Returns: Detalle completo de la comunicación con archivos y respuestas
  ///
  /// Este endpoint ahora devuelve "puedeResponder" directamente desde el backend.
  /// El modelo ya fue actualizado para mapear este campo correctamente.
  Future<StudentComunicationResponse> getDetalle({
    required int idPeriodo,
    required int idPersonaEstudiante,
    required int idPersonaRepresentante,
    required int idcomunicacion,
    required String token,
  }) async {
    String url =
        '/ver-detalle-comunicacion?idperiodo=$idPeriodo&idpersona_estudiante=$idPersonaEstudiante&idpersona_representante=$idPersonaRepresentante&idcomunicacion=$idcomunicacion';
    final response = await get(url, headers: {"x-access-token": token});
    logger.w("$url  y token: $token");
    try {
      var parsedResponse = StudentComunicationResponse.fromJson(response.body);
      return parsedResponse;
    } catch (e) {
      logger.e("Error parsing response: $e, con el valor ${response.body}");
      return _createErrorResponse("Error parsing response: $e");
    }
  }

  /// Crea una respuesta de error estándar para manejo de excepciones
  ///
  /// [message] Mensaje de error descriptivo
  ///
  /// Returns: ComunicationResponse con estado de error
  StudentComunicationResponse _createErrorResponse(String message) {
    return StudentComunicationResponse(
      ok: false,
      exit: null,
      observacion: message,
      datos: [],
      verNotas: false,
      showButtonCreateComunication: false,
    );
  }
}
