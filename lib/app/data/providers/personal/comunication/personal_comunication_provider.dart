import 'dart:convert';
import 'dart:io';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/personal/comunication/personal_comunication_response_model.dart';
import 'package:get/get.dart';
import 'package:mime/mime.dart';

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
  /// Configuración inicial del cliente HTTP
  @override
  void onInit() {
    // Configurar decodificador por defecto
    httpClient.defaultDecoder = (map) {
      return PersonalComunicationResponseModel.fromJson(map);
    };

    // Configurar URL base y timeout
    httpClient.baseUrl = GlobalMemory.to.apiUrl + comunicationPersonalUrl;
    httpClient.timeout = const Duration(seconds: timeout);

    print('[PersonalComunicationProvider] Provider inicializado');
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
      print(
          '[PersonalComunicationProvider] Obteniendo comunicaciones - página: $page, búsqueda: "$search"');

      final response = await get(
        '?idperiodo=$idperiodo&idpersona=$idpersona&idinstitucion=$idinstitucion&isPersonal=$isPersonal&categoria=$categoria&tipo=$tipo&prioridad=$prioridad&archivo=$archivo&pagina=$page&dato=$search&fecha=${fecha ?? ""}',
        headers: {
          "x-access-token": token,
        },
      );

      print(
          '[PersonalComunicationProvider] Comunicaciones obtenidas exitosamente');
      return response.body;
    } catch (e) {
      print(
          '[PersonalComunicationProvider] Error al obtener comunicaciones: $e');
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
      print(
          '[PersonalComunicationProvider] Obteniendo detalle de comunicación: $idEncabezado');

      final response = await get(
        '/detalle?idEncabezado=$idEncabezado&isPersonal=$isPersonal&idCategoria=$idCategoria&idemisor=$idemisor',
        headers: {
          "x-access-token": token,
        },
      );

      print(
          '[PersonalComunicationProvider] Detalle de comunicación obtenido exitosamente');
      return response.body;
    } catch (e) {
      print(
          '[PersonalComunicationProvider] Error al obtener detalle de comunicación: $e');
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
      print(
          '[PersonalComunicationProvider] Creando nueva comunicación: "$asunto"');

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
        print(
            '[PersonalComunicationProvider] Procesando ${files.length} archivos adjuntos');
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

      print('[PersonalComunicationProvider] Comunicación creada exitosamente');
      return response.body;
    } catch (e) {
      print('[PersonalComunicationProvider] Error al crear comunicación: $e');
      rethrow;
    }
  }

  /// Envía una respuesta a una comunicación existente
  ///
  /// [idPediodo] ID del periodo académico (nota: typo en parámetro original)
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
    required int idPediodo,
    required int idcomunicacion,
    required int idEmisor,
    required String comentario,
    required int idRespuesta,
    required int idPersonaEstudiante,
    required int idPersonaRepresentante,
    required String token,
  }) async {
    try {
      print(
          '[PersonalComunicationProvider] Enviando respuesta a comunicación: $idcomunicacion');

      var body = {
        "idcomunicacion": idcomunicacion,
        "idemisor": idEmisor,
        "idPersonaEstudiante": idPersonaEstudiante,
        "idPersonaRepresentante": idPersonaRepresentante,
        "idperiodo": idPediodo,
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

      print('[PersonalComunicationProvider] Respuesta enviada exitosamente');
      return response.body;
    } catch (e) {
      print('[PersonalComunicationProvider] Error al enviar respuesta: $e');
      rethrow;
    }
  }
}
