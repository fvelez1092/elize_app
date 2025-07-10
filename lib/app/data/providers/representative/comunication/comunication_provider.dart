import 'dart:convert';
import 'dart:io';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/helpers/error_management_helper.dart';
import 'package:elize/app/helpers/api_constants.dart';
import 'package:elize/app/helper.dart';
import 'package:elize/app/data/models/representative/comunication/representative_comunication_response_model.dart';
import 'package:get/get.dart';
import 'package:mime/mime.dart';

/// Provider para gestionar las comunicaciones del módulo Representante
///
/// Responsabilidades:
/// - Obtener comunicaciones no leídas
/// - Listar comunicaciones con filtros y paginación
/// - Obtener detalles de comunicaciones específicas
/// - Enviar respuestas a comunicaciones
/// - Crear nuevas comunicaciones
///
/// Endpoints principales:
/// - GET /no-leidas - Comunicaciones no leídas
/// - GET /mostrar - Lista de comunicaciones con filtros
/// - GET /ver-detalle-comunicacion - Detalle específico
/// - POST /respuesta - Enviar respuesta
/// - POST /registrar - Crear comunicación
class ComunicationProvider extends GetConnect {
  // ════════════════════════════════════════════════════════════════════════
  // CONFIGURACIÓN INICIAL
  // ════════════════════════════════════════════════════════════════════════

  @override
  void onInit() {
    // Configurar URL base específica para representantes
    // Este provider SIEMPRE debe usar el endpoint de representantes
    httpClient.baseUrl = GlobalMemory.to.apiUrl + comunicationRepresentanteUrl;
    httpClient.timeout = Duration(seconds: ApiConfig.timeout);
    super.onInit();

    // 🐛 DEBUG: Verificar configuración
    print('🔧 ComunicationProvider (REPRESENTANTE) configurado');
    print('🌐 Base URL: ${httpClient.baseUrl}');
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
  Future<ComunicationResponse> getDontReadComunication({
    required int idPersonaEstudiante,
    required int idPersonaRepresentante,
    required String token,
  }) async {
    try {
      String url =
          '/no-leidas?idpersona_estudiante=$idPersonaEstudiante&idpersona_representante=$idPersonaRepresentante';

      final response = await get(
        url,
        headers: {"x-access-token": token},
      );

      var parsedResponse = ComunicationResponse.fromJson(response.body);
      return parsedResponse;
    } catch (e) {
      ErrorManagementHelper.error(
        "Error al obtener comunicaciones no leídas",
        details: "Error parsing response: $e",
      );

      return _createErrorResponse("Error parsing response: $e");
    }
  }

  /// Obtiene lista de comunicaciones con filtros y paginación
  ///
  /// [idPersonaEstudiante] ID del estudiante representado
  /// [idPersonaRepresentante] ID del representante
  /// [page] Número de página para paginación
  /// [search] Término de búsqueda (opcional)
  /// [categoria] Filtro por categoría (opcional)
  /// [tipo] Filtro por tipo de comunicación (opcional)
  /// [prioridad] Filtro por prioridad (opcional)
  /// [archivo] Filtro por existencia de archivos (opcional)
  /// [estado] Filtro por estado (opcional)
  /// [idPeriodo] ID del período académico
  /// [token] Token de autenticación
  ///
  /// Returns: Lista paginada de comunicaciones con debug info
  Future<ComunicationResponse> getComunications({
    required int idPersonaEstudiante,
    required int idPersonaRepresentante,
    required int page,
    String search = '',
    int? categoria,
    int? tipo,
    int? prioridad,
    int? archivo,
    int? estado,
    int? idPeriodo,
    required String token,
  }) async {
    // Construir URL con parámetros base
    String url =
        '/mostrar?idpersona_estudiante=$idPersonaEstudiante&idpersona_representante=$idPersonaRepresentante&idperiodo=$idPeriodo&pagina=$page';

    // Agregar filtros opcionales (solo si no son nulos o cero)
    url = _addOptionalFilter(url, 'categoria', categoria);
    url = _addOptionalFilter(url, 'tipo', tipo);
    url = _addOptionalFilter(url, 'prioridad', prioridad);
    url = _addOptionalFilter(url, 'archivo', archivo);
    url = _addOptionalFilter(url, 'estado', estado);

    if (search.isNotEmpty) {
      url += '&dato=$search';
    }

    final response = await get(url, headers: {"x-access-token": token});

    try {
      var parsedResponse = ComunicationResponse.fromJson(response.body);
      return parsedResponse;
    } catch (e) {
      return _createErrorResponse("Error parsing response: $e");
    }
  }

  /// Obtiene el detalle completo de una comunicación específica
  ///
  /// [idPeriodo] ID del período académico
  /// [idPersonaEstudiante] ID del estudiante representado
  /// [idPersonaRepresentante] ID del representante
  /// [idcomunicacion] ID de la comunicación a consultar
  /// [token] Token de autenticación
  ///
  /// Returns: Detalle completo de la comunicación con archivos y respuestas
  Future<ComunicationResponse> getDetalle({
    required int idPeriodo,
    required int idPersonaEstudiante,
    required int idPersonaRepresentante,
    required int idcomunicacion,
    required String token,
    int? idPersonaValidacion,
  }) async {
    // Construir URL con parámetros consistentes
    String url =
        '/ver-detalle-comunicacion?idperiodo=$idPeriodo&idpersona_estudiante=$idPersonaEstudiante&idpersona_representante=$idPersonaRepresentante&idcomunicacion=$idcomunicacion';

    // Añadir idPersonaValidacion si está disponible
    if (idPersonaValidacion != null) {
      url += '&idPersonaValidacion=$idPersonaValidacion';
    }

    // 🐛 DEBUG: Parámetros de obtención de detalle
    print('🔍 OBTENER DETALLE COMUNICACIÓN - PARÁMETROS:');
    print('   • idPeriodo: $idPeriodo');
    print('   • idPersonaEstudiante: $idPersonaEstudiante');
    print('   • idPersonaRepresentante: $idPersonaRepresentante');
    print('   • idcomunicacion: $idcomunicacion');
    print(
        '   • idPersonaValidacion: ${idPersonaValidacion ?? "No proporcionado"}');
    print('🌐 URL DETALLE: $url');

    final response = await get(
      url,
      headers: {"x-access-token": token},
    );

    // 🐛 DEBUG: Respuesta del servidor
    print('📨 DETALLE RESPONSE STATUS: ${response.statusCode}');
    print(
        '📄 DETALLE RESPONSE BODY: ${response.body.toString().substring(0, response.body.toString().length > 500 ? 500 : response.body.toString().length)}...');

    try {
      var parsedResponse = ComunicationResponse.fromJson(response.body);
      print('✅ DETALLE PARSEADO CORRECTAMENTE - ok: ${parsedResponse.ok}');
      return parsedResponse;
    } catch (e) {
      print('❌ ERROR PARSING DETALLE RESPONSE: $e');
      return _createErrorResponse("Error parsing response: $e");
    }
  }

  // ════════════════════════════════════════════════════════════════════════
  // MÉTODOS DE ENVÍO DE DATOS
  // ════════════════════════════════════════════════════════════════════════

  /// Envía una respuesta a una comunicación existente
  ///
  /// [idPeriodo] ID del período académico
  /// [idPersonaEstudiante] ID del estudiante representado
  /// [idPersonaRepresentante] ID del representante
  /// [idcomunicacion] ID de la comunicación a responder
  /// [idEmisor] ID del emisor original
  /// [comentario] Texto de la respuesta
  /// [token] Token de autenticación
  ///
  /// Returns: Confirmación del envío de la respuesta
  Future<ComunicationResponse> sendResponseComunication({
    required int idPeriodo,
    required int idPersonaEstudiante,
    required int idPersonaRepresentante,
    required int idcomunicacion,
    required int idEmisor,
    required String comentario,
    required String token,
  }) async {
    var body = {
      "idpersona_estudiante": idPersonaEstudiante,
      "idpersona_representante": idPersonaRepresentante,
      "idcomunicacion": idcomunicacion,
      "idemisor": idEmisor,
      "idperiodo": idPeriodo,
      "comentario": comentario
    };

    final response = await post(
      '/respuesta',
      body,
      headers: {"x-access-token": token},
    );

    try {
      return ComunicationResponse.fromJson(response.body);
    } catch (e) {
      return _createErrorResponse("Error parsing response: $e");
    }
  }

  /// Crea una nueva comunicación con archivos adjuntos
  ///
  /// [personas] Lista de destinatarios con sus IDs
  /// [asunto] Asunto de la comunicación
  /// [detalle] Contenido detallado (puede incluir HTML)
  /// [files] Lista de archivos adjuntos
  /// [idPersonaEstudiante] ID del estudiante representado
  /// [idPersonaRepresentante] ID del representante
  /// [idPEriodo] ID del período académico
  /// [token] Token de autenticación
  ///
  /// Returns: Confirmación de la creación de la comunicación
  Future<ComunicationResponse> postComunication({
    required List<Map<String, int>> personas,
    required String asunto,
    required String detalle,
    required List<File> files,
    required int idPersonaEstudiante,
    required int idPersonaRepresentante,
    required int idPEriodo,
    required String token,
  }) async {
    // 🐛 DEBUG: Parámetros de creación de comunicación
    print('🏗️ CREAR COMUNICACIÓN - PARÁMETROS:');
    print('   • idPersonaEstudiante: $idPersonaEstudiante');
    print('   • idPersonaRepresentante: $idPersonaRepresentante');
    print('   • idPEriodo: $idPEriodo');
    print('   • asunto: $asunto');
    print('   • personas count: ${personas.length}');
    print('   • files count: ${files.length}');

    // Preparar datos JSON
    final data = jsonEncode({
      "personas": personas,
      "asunto": asunto,
      "detalle": detalle,
      "idperiodo": idPEriodo
    });

    // 🐛 DEBUG: Datos JSON
    print('📦 DATA JSON: $data');

    // Procesar archivos adjuntos
    List<MultipartFile> multipartImageList = <MultipartFile>[];
    if (files.isNotEmpty) {
      for (var i = 0; i < files.length; i++) {
        multipartImageList.add(
          MultipartFile(
            files[i],
            filename: files[i].path,
            contentType: lookupMimeType(files[i].path)!,
          ),
        );
      }
    }

    // Crear FormData
    FormData form = FormData({});
    form.fields.add(MapEntry("data", data));
    for (var element in multipartImageList) {
      form.files.add(MapEntry("files", element));
    }

    final endpoint =
        "/registrar?idpersona_estudiante=$idPersonaEstudiante&idpersona_representante=$idPersonaRepresentante";

    // 🐛 DEBUG: URL completa del endpoint
    print('🌐 ENDPOINT COMPLETO: $endpoint');

    var response = await post(
      endpoint,
      form,
      headers: {"x-access-token": token},
    );

    // 🐛 DEBUG: Respuesta del servidor
    print('📨 RESPONSE STATUS: ${response.statusCode}');
    print('📄 RESPONSE BODY: ${response.body}');

    try {
      return ComunicationResponse.fromJson(response.body);
    } catch (e) {
      print('❌ ERROR PARSING RESPONSE: $e');
      return _createErrorResponse("Error parsing response: $e");
    }
  }

  // ════════════════════════════════════════════════════════════════════════
  // MÉTODOS AUXILIARES PRIVADOS
  // ════════════════════════════════════════════════════════════════════════

  /// Agrega un filtro opcional a la URL si el valor no es nulo o cero
  ///
  /// [url] URL base a la que agregar el filtro
  /// [filterName] Nombre del parámetro de filtro
  /// [value] Valor del filtro (puede ser null)
  ///
  /// Returns: URL con el filtro agregado si procede
  String _addOptionalFilter(String url, String filterName, int? value) {
    if (value != null && value != 0) {
      return '$url&$filterName=$value';
    }
    return url;
  }

  /// Crea una respuesta de error estándar para manejo de excepciones
  ///
  /// [message] Mensaje de error descriptivo
  ///
  /// Returns: ComunicationResponse con estado de error
  ComunicationResponse _createErrorResponse(String message) {
    return ComunicationResponse(
      ok: false,
      exit: null,
      observacion: message,
      datos: [],
      verNotas: false,
      showButtonCreateComunication: false,
    );
  }
}
