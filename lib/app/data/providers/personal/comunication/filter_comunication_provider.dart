import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/personal/comunication/filter_comunication_response_model.dart';
import 'package:get/get.dart';

/// Provider para gestionar filtros de comunicaciones del personal
///
/// Este provider maneja la obtención de filtros disponibles
/// para la búsqueda y filtrado de comunicaciones en el módulo de personal.
///
/// Los filtros incluyen categorías, tipos, prioridades y otros
/// criterios de búsqueda específicos de la institución.
class FilterComunicationProvider extends GetConnect {
  /// Configuración inicial del cliente HTTP
  @override
  void onInit() {
    // Configurar decodificador por defecto
    httpClient.defaultDecoder = (map) {
      return FilterComunicationResponseModel.fromJson(map);
    };

    // Configurar URL base y timeout
    httpClient.baseUrl = GlobalMemory.to.apiUrl + comunicationPersonalUrl;
    httpClient.timeout = const Duration(seconds: timeout);

    print('[FilterComunicationProvider] Provider inicializado');
  }

  /// Obtiene los filtros disponibles para comunicaciones
  ///
  /// [token] Token de autenticación del usuario
  /// [idinstitucion] ID de la institución para obtener filtros específicos
  ///
  /// Returns [FilterComunicationResponseModel] con los filtros disponibles
  Future<FilterComunicationResponseModel> getFiltros({
    required String token,
    required int idinstitucion,
  }) async {
    try {
      print(
          '[FilterComunicationProvider] Obteniendo filtros para institución: $idinstitucion');

      final response = await get(
        '/filtros?idinstitucion=$idinstitucion',
        headers: {
          "x-access-token": token,
        },
      );

      print('[FilterComunicationProvider] Filtros obtenidos exitosamente');
      return response.body;
    } catch (e) {
      print('[FilterComunicationProvider] Error al obtener filtros: $e');
      rethrow;
    }
  }
}
