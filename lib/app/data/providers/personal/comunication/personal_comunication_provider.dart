import 'dart:convert';
import 'dart:io';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/personal/comunication/chat_individual_response_model.dart';
import 'package:elize/app/helper.dart';
import 'package:elize/app/data/models/personal/comunication/personal_comunication_response_model.dart';
import 'package:elize/app/data/models/personal/comunication/individual_chat_response_model.dart';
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
    // 🛠️ FIX: Configurar decodificador con manejo robusto de tipos
    httpClient.defaultDecoder = (map) {
      try {
        // Si es un Map, procesarlo normalmente
        if (map is Map<String, dynamic>) {
          return PersonalComunicationResponseModel.fromJson(map);
        }
        // Si es una List, devolver respuesta por defecto (esto no debería pasar para este provider)
        else if (map is List) {
          return PersonalComunicationResponseModel(
            ok: false,
            observacion: 'Respuesta en formato de lista no esperada',
            datos: [],
          );
        }
        // Para otros tipos, crear respuesta de error
        else {
          return PersonalComunicationResponseModel(
            ok: false,
            observacion: 'Formato de respuesta no reconocido',
            datos: [],
          );
        }
      } catch (e) {
        return PersonalComunicationResponseModel(
          ok: false,
          observacion: 'Error decodificando respuesta: $e',
          datos: [],
        );
      }
    };

    // Configurar URL base y timeout
    _configureBaseUrl();
    httpClient.timeout = const Duration(seconds: timeout);
  }

  /// Configura la URL base del cliente HTTP
  void _configureBaseUrl() {
    final apiUrl = GlobalMemory.to.apiUrl;
    if (apiUrl.isEmpty) {
      // Usar URL por defecto como fallback
      httpClient.baseUrl = 'https://api.elize.com.ec$comunicationPersonalUrl';
    } else {
      httpClient.baseUrl = apiUrl + comunicationPersonalUrl;
    }
  }

  /// Reconfigura la URL base del cliente HTTP (útil si apiUrl cambia dinámicamente)
  void reconfigureBaseUrl() {
    _configureBaseUrl();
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

      final response = await get(endpoint, headers: {"x-access-token": token});

      // Validar código de estado HTTP
      if (response.statusCode == null ||
          response.statusCode! < 200 ||
          response.statusCode! >= 300) {
        final statusCode = response.statusCode ?? 0;
        _logger.e('❌ Error HTTP: Status $statusCode');
        _logger.e('📄 Response body: ${response.body}');
        throw Exception(
          'Error HTTP $statusCode: ${response.statusText}',
        );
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
      final url = '/detalle?idEncabezado=$idEncabezado&isPersonal=$isPersonal&idCategoria=$idCategoria&idemisor=$idemisor';
      _logger.w("La url que se envía: $url");
      final response = await get(
        url,
        headers: {"x-access-token": token},
      );

      // Validar código de estado HTTP
      if (response.statusCode == null ||
          response.statusCode! < 200 ||
          response.statusCode! >= 300) {
        _logger.e(
          '❌ Error HTTP en getDetailComunication: Status ${response.statusCode}',
        );
        _logger.e('📄 Response body: ${response.bodyString}');
        throw Exception(
          'Error HTTP ${response.statusCode}: ${response.statusText}',
        );
      }
      // Validar que el response.body no sea null
      if (response.body == null) {
        _logger.e('❌ Response body es null en getDetailComunication');
        throw Exception('Response body es null');
      }

      _logger.w("Todo bien, mensaje: ${response.body}");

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
        "fechaCaducidad": fechaCaducidad?.toIso8601String(),
        // tipoRespuesta eliminado  todas las respuestas son individuales por defecto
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

      var response = await post("", form, headers: {"x-access-token": token});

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
        "idrespuesta": idRespuesta,
      };

      final response = await post(
        '/respuestas',
        body,
        headers: {"x-access-token": token},
      );

      return response.body;
    } catch (e) {
      rethrow;
    }
  }

  /// Obtiene la lista de chats individuales para comunicaciones con respuestas individuales
  ///
  /// Este endpoint retorna las comunicaciones que tienen habilitadas las respuestas
  /// individuales, donde cada representante tiene su propio chat privado con el personal.
  ///
  /// Parámetros:
  /// * [idEmisor] ID de la persona que solicita los chats
  /// * [idPeriodo] ID del período académico
  /// * [token] Token de autenticación
  /// * [idComunicacion] ID de una comunicación específica para obtener sus chats (OBLIGATORIO)
  ///
  /// Returns: Lista de comunicaciones individuales agrupadas por representante
  Future<PersonalComunicationResponseModel> getIndividualChats({
    required int idEmisor,
    required int idPeriodo,
    required String token,
    required int idComunicacion,
    required int idPersonaEstudiante,
  }) async {
    try {
      var queryParams = {
        "idEmisor": idEmisor.toString(),
        "idperiodo": idPeriodo.toString(),
        "idComunicacion": idComunicacion.toString(),
        "idPersonaEstudiante": idPersonaEstudiante.toString(),
      };

      final response = await get(
        '/chats-individuales',
        query: queryParams,
        headers: {"x-access-token": token},
      );

      logger.i('🔍 [PersonalComunicationProvider] response.body: ${response.body}');

      return response.body;
    } catch (e) {
      _logger.e('❌ Error obteniendo chats individuales: $e');
      rethrow;
    }
  }

  /// Obtiene la lista de mensajes de un chat individual
  ///
  /// [idComunicacion] ID de la comunicación
  /// [idPersonaEstudiante] ID del estudiante específico (puede ser idRepresentative)
  /// [idEmisor] ID del emisor (docente/personal)
  /// [token] Token de autenticación
  ///
  /// Returns: Respuesta con los mensajes del chat individual
  Future<ChatIndividualResponse> getChatIndividual({
    required int idComunicacion,
    required int idPersonaEstudiante,
    required int? idPersonaRepresentante,
    required int idEmisor,
    required int idPersonaValidacion,
    required String token,
  }) async {
    try {
      var queryParams = {
        "idComunicacion": idComunicacion.toString(),
        "idPersonaEstudiante": idPersonaEstudiante.toString(),
        "idPersonaValidacion": idPersonaValidacion.toString(),
        "idPersonaRepresentante": idPersonaRepresentante?.toString() ?? '',
        "idEmisor": idEmisor.toString(),
      };

      final response = await get(
        '/respuestas',
        query: queryParams,
        headers: {"x-access-token": token},
      );

      // Validar respuesta HTTP
      if (response.statusCode != 200) {
        _logger.e(
            '❌ Error HTTP en getChatIndividual: Status ${response.statusCode}');
        throw Exception(
            'Error HTTP ${response.statusCode}: ${response.statusText}');
      }

      // Validar que el response.body no sea null
      if (response.body == null) {
        _logger.e('❌ Response body es null en getChatIndividual');
        throw Exception('Response body está vacío');
      }

      try {
        final rawJson = response.bodyString;
        if (rawJson == null || rawJson.isEmpty) {
          throw Exception('Response body está vacío');
        }

        final jsonMap = json.decode(rawJson) as Map<String, dynamic>;

        final chatResponse = ChatIndividualResponse.fromJson(jsonMap);

        return chatResponse;
      } catch (parseError) {
        _logger
            .e('❌ Error parseando respuesta de chat individual: $parseError');
        throw Exception(
            'Error parseando respuesta de chat individual: $parseError');
      }
    } catch (e) {
      _logger.e('❌ Error obteniendo chat individual: $e');
      rethrow;
    }
  }

  // Future<>

  /// Obtiene la lista de chats individuales usando el modelo correcto
  ///
  /// NUEVA IMPLEMENTACIÓN que parsea correctamente la respuesta del backend
  /// sin interferir con el decodificador automático de PersonalComunicationResponseModel
  ///
  /// [idPersonaEstudiante] ID del estudiante específico (opcional para ver todos)
  ///
  /// Returns: Lista de comunicaciones individuales parseadas correctamente
  Future<IndividualChatResponseModel> getIndividualChatsNew({
    required int idEmisor,
    required int idPeriodo,
    required String token,
    required int idComunicacion,
    int? idPersonaEstudiante, // Parámetro opcional para estudiante específico
  }) async {
    try {
      var queryParams = {
        "idEmisor": idEmisor.toString(),
        "idperiodo": idPeriodo.toString(),
        "idComunicacion": idComunicacion.toString(),
      };

      final response = await httpClient.get(
        '/chats-individuales',
        query: queryParams,
        headers: {"x-access-token": token},
      );

      // Validar respuesta HTTP
      if (response.statusCode != 200) {
        throw Exception(
            'Error HTTP ${response.statusCode}: ${response.statusText}');
      }

      try {
        final rawJson = response.bodyString;
        if (rawJson == null || rawJson.isEmpty) {
          throw Exception('Response body está vacío');
        }
        final jsonMap = json.decode(rawJson) as Map<String, dynamic>;
        final individualChatResponse =
            IndividualChatResponseModel.fromJson(jsonMap);

        return individualChatResponse;
      } catch (parseError) {
        _logger.e('❌ Error parseando con modelo específico: $parseError');
        throw Exception(
            'Error parseando respuesta de chats individuales: $parseError');
      }
    } catch (e) {
      _logger.e('❌ Error obteniendo chats individuales: $e');
      rethrow;
    }
  }
}
