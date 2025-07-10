import 'dart:convert';
import 'dart:io';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/helper.dart';
import 'package:elize/app/data/models/personal/comunication/personal_comunication_response_model.dart';
import 'package:get/get.dart';
import 'package:mime/mime.dart';
import 'package:logger/logger.dart';

/// Provider principal para gestionar comunicaciones del personal
///
/// Este provider maneja las siguientes operaciones principales:
/// - Obtención de comunicaciones con filtros avanzados
/// - Obtención de detalles de una comunicación específica
/// - Creación de nuevas comunicaciones con archivos adjuntos
/// - Envío de respuestas a comunicaciones existentes
///
/// Todas las operaciones están dirigidas al personal de la institución
/// y manejan tanto comunicaciones recibidas como enviadas.
class PersonalComunicationProvider extends GetConnect {
  // Logger para debug de comunicaciones
  final Logger _logger = Logger(
    printer: PrettyPrinter(
      methodCount: 0,
      errorMethodCount: 3,
      lineLength: 80,
      colors: true,
      printEmojis: true,
      printTime: true,
    ),
  );

  /// Configuración inicial del cliente HTTP
  @override
  void onInit() {
    // Configurar decodificador por defecto
    httpClient.defaultDecoder = (map) {
      return PersonalComunicationResponseModel.fromJson(map);
    };

    // Configurar URL base y timeout
    _configureBaseUrl();
    httpClient.timeout = const Duration(seconds: timeout);

    // Log de configuración inicial
    _logger.i('🔧 PersonalComunicationProvider inicializado');
    _logger.i('🌐 Base URL: ${httpClient.baseUrl}');
    _logger.i('⏱️ Timeout: ${httpClient.timeout}');
  }

  /// Configura la URL base del cliente HTTP
  void _configureBaseUrl() {
    final apiUrl = GlobalMemory.to.apiUrl;
    if (apiUrl.isEmpty) {
      _logger.w(
          '⚠️ GlobalMemory.apiUrl está vacío al configurar PersonalComunicationProvider');
      // Usar URL por defecto como fallback
      httpClient.baseUrl = 'https://api.elize.com.ec$comunicationPersonalUrl';
    } else {
      httpClient.baseUrl = apiUrl + comunicationPersonalUrl;
    }
  }

  /// Reconfigura la URL base del cliente HTTP (útil si apiUrl cambia dinámicamente)
  void reconfigureBaseUrl() {
    _configureBaseUrl();
    _logger.i('🔄 URL base reconfigurada: ${httpClient.baseUrl}');
  }

  /// Obtiene la lista de comunicaciones con filtros aplicados
  ///
  /// [token] Token de autenticación del usuario
  /// [idperiodo] ID del periodo académico
  /// [idpersona] ID de la persona que consulta
  /// [idinstitucion] ID de la institución
  /// [isPersonal] Indicador si es personal (1) o no (0)
  /// [categoria] Filtro por categoría de comunicación
  /// [tipo] Filtro por tipo de comunicación
  /// [prioridad] Filtro por prioridad
  /// [archivo] Filtro por archivos adjuntos
  /// [page] Número de página para paginación
  /// [search] Término de búsqueda
  /// [fecha] Filtro opcional por fecha
  ///
  /// Returns [PersonalComunicationResponseModel] con las comunicaciones filtradas
  Future<PersonalComunicationResponseModel> getComunications({
    required String token,
    required int idperiodo,
    required int idpersona,
    required int idinstitucion,
    required int isPersonal,
    required int categoria,
    required int tipo,
    required int prioridad,
    required int archivo,
    required int page,
    required String search,
    int? fecha,
  }) async {
    try {
      final endpoint =
          '?idperiodo=$idperiodo&idpersona=$idpersona&idinstitucion=$idinstitucion&isPersonal=$isPersonal&categoria=$categoria&tipo=$tipo&prioridad=$prioridad&archivo=$archivo&pagina=$page&dato=$search&fecha=${fecha ?? ""}';
      final fullUrl =
          '${GlobalMemory.to.apiUrl}$comunicationPersonalUrl$endpoint';

      // 🐛 DEBUG: URL completa y parámetros de la petición HTTP
      _logger.w('🌐 HTTP REQUEST COMUNICACIONES');
      _logger.w('🔗 URL: $fullUrl');
      _logger.w('🔑 TOKEN: $token');
      _logger.w('📊 PARÁMETROS:');
      _logger.w('   • idperiodo: $idperiodo');
      _logger.w('   • idpersona: $idpersona');
      _logger.w('   • idinstitucion: $idinstitucion');
      _logger.w('   • isPersonal: $isPersonal');
      _logger.w('   • categoria: $categoria');
      _logger.w('   • tipo: $tipo');
      _logger.w('   • prioridad: $prioridad');
      _logger.w('   • archivo: $archivo');
      _logger.w('   • pagina: $page');
      _logger.w('   • dato: "$search"');
      _logger.w('   • fecha: ${fecha ?? ""}');

      final response = await get(
        endpoint,
        headers: {
          "x-access-token": token,
        },
      );

      // 🐛 DEBUG: Respuesta HTTP del servidor
      _logger.w('📨 HTTP RESPONSE');
      _logger.w('🔢 Status: ${response.statusCode}');
      _logger.w(
          '📄 Body (primeros 500 chars): ${response.body.toString().substring(0, response.body.toString().length > 500 ? 500 : response.body.toString().length)}...');

      // Validar código de estado HTTP
      if (response.statusCode == null ||
          response.statusCode! < 200 ||
          response.statusCode! >= 300) {
        _logger.e('❌ Error HTTP: Status ${response.statusCode}');
        _logger.e('📄 Response body: ${response.body}');
        throw Exception(
            'Error HTTP ${response.statusCode}: ${response.statusText}');
      }

      // Validar que el response.body no sea null
      if (response.body == null) {
        _logger.e('❌ Response body es null');
        throw Exception('Response body es null');
      }

      return response.body;
    } catch (e) {
      rethrow;
    }
  }

  /// Obtiene los detalles de una comunicación específica
  ///
  /// [idEncabezado] ID del encabezado de la comunicación
  /// [isPersonal] Indicador si es personal (1) o no (0)
  /// [idemisor] ID del emisor de la comunicación
  /// [idCategoria] ID de la categoría de la comunicación
  /// [token] Token de autenticación del usuario
  ///
  /// Returns [PersonalComunicationResponseModel] con los detalles de la comunicación
  Future<PersonalComunicationResponseModel> getDetailComunication({
    required int idEncabezado,
    required int isPersonal,
    required int idemisor,
    required int idCategoria,
    required String token,
  }) async {
    try {
      final response = await get(
        '/detalle?idEncabezado=$idEncabezado&isPersonal=$isPersonal&idCategoria=$idCategoria&idemisor=$idemisor',
        headers: {
          "x-access-token": token,
        },
      );

      // Validar código de estado HTTP
      if (response.statusCode == null ||
          response.statusCode! < 200 ||
          response.statusCode! >= 300) {
        _logger.e(
            '❌ Error HTTP en getDetailComunication: Status ${response.statusCode}');
        _logger.e('📄 Response body: ${response.body}');
        throw Exception(
            'Error HTTP ${response.statusCode}: ${response.statusText}');
      }

      // Validar que el response.body no sea null
      if (response.body == null) {
        _logger.e('❌ Response body es null en getDetailComunication');
        throw Exception('Response body es null');
      }

      return response.body;
    } catch (e) {
      rethrow;
    }
  }

  /// Crea una nueva comunicación con archivos adjuntos opcionales
  ///
  /// [idTipo] ID del tipo de comunicación
  /// [personas] Lista de personas destinatarias con sus IDs
  /// [idPrioridad] ID de la prioridad de la comunicación
  /// [asunto] Asunto de la comunicación
  /// [detalle] Contenido detallado de la comunicación
  /// [files] Lista de archivos adjuntos
  /// [isPersonal] Indicador si es personal (1) o no (0)
  /// [respuesta] Si permite respuestas
  /// [fechaCaducidad] Fecha opcional de caducidad
  /// [token] Token de autenticación del usuario
  ///
  /// Returns [PersonalComunicationResponseModel] con el resultado de la creación
  Future<PersonalComunicationResponseModel> postComunication({
    required int idTipo,
    required List<Map<String, int>> personas,
    required int idPrioridad,
    required String asunto,
    required String detalle,
    required List<File> files,
    required int isPersonal,
    required bool respuesta,
    required DateTime? fechaCaducidad,
    required String token,
  }) async {
    try {
      final data = jsonEncode({
        "idTipo": idTipo,
        "personas": personas,
        "idPrioridad": idPrioridad,
        "asunto": asunto,
        "detalle": detalle,
        "respuesta": respuesta,
        "isPersonal": isPersonal,
        "fechaCaducidad": fechaCaducidad?.toIso8601String()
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
        "",
        form,
        headers: {
          "x-access-token": token,
        },
      );

      return response.body;
    } catch (e) {
      rethrow;
    }
  }

  /// Envía una respuesta a una comunicación existente
  ///
  /// [idPeriodo] ID del periodo académico (nota: typo en parámetro original)
  /// [idcomunicacion] ID de la comunicación a responder
  /// [idEmisor] ID del emisor de la respuesta
  /// [comentario] Contenido de la respuesta
  /// [idRespuesta] ID del tipo de respuesta
  /// [idPersonaEstudiante] ID del estudiante relacionado
  /// [idPersonaRepresentante] ID del representante relacionado
  /// [token] Token de autenticación del usuario
  ///
  /// Returns [PersonalComunicationResponseModel] con el resultado del envío
  Future<PersonalComunicationResponseModel> sendResponseComunication({
    required int idPeriodo,
    required int idcomunicacion,
    required int idEmisor,
    required String comentario,
    required int idRespuesta,
    required int idPersonaEstudiante,
    required int idPersonaRepresentante,
    required String token,
  }) async {
    try {
      var body = {
        "idcomunicacion": idcomunicacion,
        "idemisor": idEmisor,
        "idPersonaEstudiante": idPersonaEstudiante,
        "idPersonaRepresentante": idPersonaRepresentante,
        "idperiodo": idPeriodo,
        "comentario": comentario,
        "idrespuesta": idRespuesta
      };

      final response = await post(
        '/respuesta',
        body,
        headers: {
          "x-access-token": token,
        },
      );

      return response.body;
    } catch (e) {
      rethrow;
    }
  }
}
