import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/representative/comunication/representative_comunication_respuestas_response_model.dart';
import 'package:get/get.dart';

/// Provider para gestionar el chat/respuestas de comunicaciones del personal
///
/// Este provider maneja las siguientes operaciones:
/// - Obtención de detalles de comunicaciones para el chat
/// - Envío de respuestas en el chat de comunicaciones
///
/// Se especializa en el manejo de conversaciones bidireccionales
/// entre personal y estudiantes/representantes.
class PersonalComunicationChatProvider extends GetConnect {
  /// Configuración inicial del cliente HTTP
  @override
  void onInit() {
    // Configurar decodificador por defecto
    httpClient.defaultDecoder = (map) {
      return ComunicationRespuestasResponseModel.fromJson(map);
    };

    // Configurar URL base y timeout
    httpClient.baseUrl = GlobalMemory.to.apiUrl + comunicationChatPersonalUrl;
    httpClient.timeout = const Duration(seconds: timeout);

    print('[PersonalComunicationChatProvider] Provider inicializado');
  }

  /// Obtiene los detalles de una comunicación para el chat
  ///
  /// [idEncabezado] ID del encabezado de la comunicación
  /// [isPersonal] Indicador si es personal (1) o no (0)
  /// [idemisor] ID del emisor de la comunicación
  /// [idCategoria] ID de la categoría de la comunicación
  /// [token] Token de autenticación del usuario
  ///
  /// Returns [ComunicationRespuestasResponseModel] con los detalles del chat
  Future<ComunicationRespuestasResponseModel> getDetailComunication({
    required int idEncabezado,
    required int isPersonal,
    required int idemisor,
    required int idCategoria,
    required String token,
  }) async {
    try {
      print(
          '[PersonalComunicationChatProvider] Obteniendo detalle de chat: $idEncabezado');

      final response = await get(
        '?idEncabezado=$idEncabezado&isPersonal=$isPersonal&idCategoria=$idCategoria&idemisor=$idemisor',
        headers: {
          "x-access-token": token,
        },
      );

      print(
          '[PersonalComunicationChatProvider] Detalle de chat obtenido exitosamente');
      return response.body;
    } catch (e) {
      print(
          '[PersonalComunicationChatProvider] Error al obtener detalle de chat: $e');
      rethrow;
    }
  }

  /// Envía una respuesta en el chat de una comunicación
  ///
  /// [idPediodo] ID del periodo académico (nota: typo en parámetro original)
  /// [idcomunicacion] ID de la comunicación a responder
  /// [idEmisor] ID del emisor de la respuesta
  /// [comentario] Contenido de la respuesta en el chat
  /// [idRespuesta] ID del tipo de respuesta
  /// [idPersonaEstudiante] ID del estudiante relacionado
  /// [idPersonaRepresentante] ID del representante relacionado
  /// [token] Token de autenticación del usuario
  ///
  /// Returns [ComunicationRespuestasResponseModel] con el resultado del envío
  Future<ComunicationRespuestasResponseModel> sendResponseComunication({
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
          '[PersonalComunicationChatProvider] Enviando respuesta en chat: $idcomunicacion');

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
        '',
        body,
        headers: {
          "x-access-token": token,
        },
      );

      print(
          '[PersonalComunicationChatProvider] Respuesta en chat enviada exitosamente');
      return response.body;
    } catch (e) {
      print(
          '[PersonalComunicationChatProvider] Error al enviar respuesta en chat: $e');
      rethrow;
    }
  }
}
