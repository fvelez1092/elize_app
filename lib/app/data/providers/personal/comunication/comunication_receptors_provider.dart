import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/global/receptors_comunication_response_model.dart';
import 'package:get/get.dart';

/// Provider para gestionar receptores de comunicaciones del personal
///
/// Este provider maneja las siguientes operaciones:
/// - Obtención de receptores disponibles para comunicaciones
/// - Obtención de personal específico para comunicaciones
///
/// Utiliza el endpoint de comunicaciones del personal para obtener
/// los datos de estudiantes y representantes disponibles como receptores.
class ComunicationReceptorsProvider extends GetConnect {
  /// Configuración inicial del cliente HTTP
  @override
  void onInit() {
    // Configurar decodificador por defecto
    httpClient.defaultDecoder = (map) {
      return ReceptorsStudentResponseModel.fromJson(map);
    };

    // Configurar URL base y timeout
    httpClient.baseUrl = GlobalMemory.to.apiUrl;
    httpClient.timeout = const Duration(seconds: timeout);

    print('[ComunicationReceptorsProvider] Provider inicializado');
  }

  /// Obtiene la lista de receptores disponibles para comunicaciones
  ///
  /// [token] Token de autenticación del usuario
  /// [idperiodo] ID del periodo académico
  /// [idpersona] ID de la persona que consulta
  /// [idinstitucion] ID de la institución
  /// [isPersonal] Indicador si es personal (1) o no (0)
  ///
  /// Returns [ReceptorsStudentResponseModel] con la lista de receptores
  Future<ReceptorsStudentResponseModel> getReceptorsApi({
    required String token,
    required int idperiodo,
    required int idpersona,
    required int idinstitucion,
    required int isPersonal,
  }) async {
    try {
      print(
          '[ComunicationReceptorsProvider] Obteniendo receptores para persona: $idpersona');

      final response = await get(
        '$comunicationPersonalUrl/receptores?idperiodo=$idperiodo&idpersona=$idpersona&idinstitucion=$idinstitucion&isPersonal=$isPersonal',
        headers: {
          "x-access-token": token,
        },
      );

      print('[ComunicationReceptorsProvider] Respuesta obtenida exitosamente');
      return response.body;
    } catch (e) {
      print('[ComunicationReceptorsProvider] Error al obtener receptores: $e');
      rethrow;
    }
  }

  /// Obtiene información específica del personal para comunicaciones
  ///
  /// [token] Token de autenticación del usuario
  /// [idperiodo] ID del periodo académico
  /// [idinstitucion] ID de la institución
  /// [idPersonaEstudiante] ID del estudiante
  /// [idPersonaRepresentante] ID del representante
  ///
  /// Returns [ReceptorsStudentResponseModel] con la información del personal
  Future<ReceptorsStudentResponseModel> getPersonalApi({
    required String token,
    required int idperiodo,
    required int idinstitucion,
    required int idPersonaEstudiante,
    required int idPersonaRepresentante,
  }) async {
    try {
      print(
          '[ComunicationReceptorsProvider] Obteniendo personal para estudiante: $idPersonaEstudiante, representante: $idPersonaRepresentante');

      final response = await get(
        '$comunicationReceptorsPersonalUrl?idperiodo=$idperiodo&idinstitucion=$idinstitucion&idpersona_representante=$idPersonaRepresentante&idpersona_estudiante=$idPersonaEstudiante',
        headers: {
          "x-access-token": token,
        },
      );

      print(
          '[ComunicationReceptorsProvider] Información del personal obtenida exitosamente');
      return response.body;
    } catch (e) {
      print(
          '[ComunicationReceptorsProvider] Error al obtener información del personal: $e');
      rethrow;
    }
  }
}
