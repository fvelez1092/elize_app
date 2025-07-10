import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/helper.dart';
import 'package:elize/app/data/models/personal/comunication/filter_comunication_response_model.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';

/// Provider para gestionar filtros de comunicaciones del personal
///
/// Este provider maneja la obtención de filtros disponibles
/// para la búsqueda y filtrado de comunicaciones en el módulo de personal.
///
/// Los filtros incluyen categorías, tipos, prioridades y otros
/// criterios de búsqueda específicos de la institución.
class FilterComunicationProvider extends GetConnect {
  // Logger para debug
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
      return FilterComunicationResponseModel.fromJson(map);
    };

    // Configurar URL base y timeout
    _configureBaseUrl();
    httpClient.timeout = const Duration(seconds: timeout);

    // Log de configuración inicial
    _logger.i('🔧 FilterComunicationProvider inicializado');
    _logger.i('🌐 Base URL: ${httpClient.baseUrl}');
  }

  /// Configura la URL base del cliente HTTP
  void _configureBaseUrl() {
    final apiUrl = GlobalMemory.to.apiUrl;
    if (apiUrl.isEmpty) {
      _logger.w(
          '⚠️ GlobalMemory.apiUrl está vacío al configurar FilterComunicationProvider');
      // Usar URL por defecto como fallback
      httpClient.baseUrl = 'https://api.elize.com.ec$comunicationPersonalUrl';
    } else {
      httpClient.baseUrl = apiUrl + comunicationPersonalUrl;
    }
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
      _logger.d('🔍 Obteniendo filtros para institución: $idinstitucion');

      final response = await get(
        '/filtros?idinstitucion=$idinstitucion',
        headers: {
          "x-access-token": token,
        },
      );

      // Validar código de estado HTTP
      if (response.statusCode == null ||
          response.statusCode! < 200 ||
          response.statusCode! >= 300) {
        _logger.e('❌ Error HTTP en getFiltros: Status ${response.statusCode}');
        _logger.e('📄 Response body: ${response.body}');
        throw Exception(
            'Error HTTP ${response.statusCode}: ${response.statusText}');
      }

      // Validar que el response.body no sea null
      if (response.body == null) {
        _logger.e('❌ Response body es null en getFiltros');
        throw Exception('Response body es null');
      }

      _logger.d('✅ Filtros obtenidos exitosamente');
      return response.body;
    } catch (e) {
      _logger.e('❌ Error al obtener filtros: $e');
      rethrow;
    }
  }
}
