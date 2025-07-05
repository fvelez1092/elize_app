import 'dart:convert';
import 'dart:io';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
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
    // Configurar URL base según el tipo de usuario (Estudiante vs Representante)
    httpClient.baseUrl = GlobalMemory.to.apiUrl +
        (GlobalMemory.to.isStudent ? studentComunicationUrl : comunicationUrl);
    httpClient.timeout = const Duration(seconds: timeout);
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
    final response = await get(
      '/no-leidas?idpersona_estudiante=$idPersonaEstudiante&idpersona_representante=$idPersonaRepresentante',
      headers: {"x-access-token": token},
    );

    try {
      return ComunicationResponse.fromJson(response.body);
    } catch (e) {
      print("🚨 [GET_DONT_READ] Error parsing: $e");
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
      print(
          "🚀 [GET_COMUNICATIONS] Raw response from backend: ${response.body}");

      var parsedResponse = ComunicationResponse.fromJson(response.body);

      // Debug detallado de las comunicaciones recibidas
      _debugCommunications(parsedResponse);

      print(
          "🚀 [GET_COMUNICATIONS] Parsed successfully with ${parsedResponse.datos?.length ?? 0} items");
      return parsedResponse;
    } catch (e) {
      print("🚨 [GET_COMUNICATIONS] Error parsing: $e");
      return _createErrorResponse("Error parsing response: $e");
    }
  }

  /// Obtiene el detalle completo de una comunicación específica
  ///
  /// [idPediodo] ID del período académico
  /// [idPersonaEstudiante] ID del estudiante representado
  /// [idPersonaRepresentante] ID del representante
  /// [idcomunicacion] ID de la comunicación a consultar
  /// [token] Token de autenticación
  ///
  /// Returns: Detalle completo de la comunicación con archivos y respuestas
  Future<ComunicationResponse> getDetalle({
    required int idPediodo,
    required int idPersonaEstudiante,
    required int idPersonaRepresentante,
    required int idcomunicacion,
    required String token,
  }) async {
    final response = await get(
      '/ver-detalle-comunicacion?periodo=$idPediodo&idpersona_estudiante=$idPersonaEstudiante&idpersona_representante=$idPersonaRepresentante&idcomunicacion=$idcomunicacion',
      headers: {"x-access-token": token},
    );

    try {
      print("🚀 [GET_DETALLE] Raw response from backend: ${response.body}");

      var parsedResponse = ComunicationResponse.fromJson(response.body);

      // Debug: Información específica del detalle
      if (parsedResponse.datos?.isNotEmpty == true) {
        var detalle = parsedResponse.datos!.first;
        print("🔍 [GET_DETALLE] Communication detail:");
        print("   ID: ${detalle.id}");
        print("   Asunto: '${detalle.asunto}'");
        print("   respuesta: ${detalle.respuesta}");
        print("   enviarRespuesta: ${detalle.enviarRespuesta}");
        print("   visto: ${detalle.visto}");
        print("   ---");
      }

      return parsedResponse;
    } catch (e) {
      print("🚨 [GET_DETALLE] Error parsing: $e");
      return _createErrorResponse("Error parsing response: $e");
    }
  }

  // ════════════════════════════════════════════════════════════════════════
  // MÉTODOS DE ENVÍO DE DATOS
  // ════════════════════════════════════════════════════════════════════════

  /// Envía una respuesta a una comunicación existente
  ///
  /// [idPediodo] ID del período académico
  /// [idPersonaEstudiante] ID del estudiante representado
  /// [idPersonaRepresentante] ID del representante
  /// [idcomunicacion] ID de la comunicación a responder
  /// [idEmisor] ID del emisor original
  /// [comentario] Texto de la respuesta
  /// [token] Token de autenticación
  ///
  /// Returns: Confirmación del envío de la respuesta
  Future<ComunicationResponse> sendResponseComunication({
    required int idPediodo,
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
      "idperiodo": idPediodo,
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
      print("🚨 [SEND_RESPONSE] Error parsing: $e");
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
    // Preparar datos JSON
    final data = jsonEncode({
      "personas": personas,
      "asunto": asunto,
      "detalle": detalle,
      "idperiodo": idPEriodo
    });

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

    var response = await post(
      "/registrar?idpersona_estudiante=$idPersonaEstudiante&idpersona_representante=$idPersonaRepresentante",
      form,
      headers: {"x-access-token": token},
    );

    try {
      return ComunicationResponse.fromJson(response.body);
    } catch (e) {
      print("🚨 [POST_COMUNICATION] Error parsing: $e");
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
      return url + '&$filterName=$value';
    }
    return url;
  }

  /// Imprime información de debug detallada sobre las comunicaciones
  ///
  /// [response] Respuesta parseada del backend
  void _debugCommunications(ComunicationResponse response) {
    if (response.datos?.isNotEmpty == true) {
      // Información de la primera comunicación
      var firstCom = response.datos!.first;
      print("🔍 [DEBUG] First communication:");
      print("   ID: ${firstCom.id}");
      print("   Asunto: '${firstCom.asunto}'");
      print("   idcategoria: ${firstCom.idcategoria}");
      print("   categoria: '${firstCom.categoria}'");
      print("   visto: ${firstCom.visto}");
      print("   respuesta: ${firstCom.respuesta}");
      print("   enviarRespuesta: ${firstCom.enviarRespuesta}");
      print("   emisor: '${firstCom.emisor}'");
      print("   ---");

      // Buscar comunicaciones con respuesta habilitada
      var comunicacionesConRespuesta =
          response.datos!.where((com) => com.respuesta == true).toList();

      if (comunicacionesConRespuesta.isNotEmpty) {
        print(
            "🔥 [DEBUG] COMUNICACIONES CON RESPUESTA=TRUE (${comunicacionesConRespuesta.length}):");
        for (var com in comunicacionesConRespuesta.take(3)) {
          print(
              "   📝 ${com.asunto} -> respuesta: ${com.respuesta}, enviarRespuesta: ${com.enviarRespuesta}");
        }
      } else {
        print("⚠️ [DEBUG] NO se encontraron comunicaciones con respuesta=true");
      }
    }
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
