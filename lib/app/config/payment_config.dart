/// Configuración centralizada de ambientes para la pasarela de pagos
/// 
/// Este archivo permite alternar fácilmente entre entorno de pruebas y producción
/// modificando una única variable.
/// 
/// IMPORTANTE:
/// - TESTING: Cambia [currentEnvironment] a [PaymentEnvironment.testing]
/// - PRODUCCIÓN: Cambia [currentEnvironment] a [PaymentEnvironment.production]
/// 
/// USO:
/// ```dart
/// // En cualquier parte del código
/// final config = PaymentConfig.current;
/// final url = config.baseUrl;
/// final headers = config.headers;
/// final merchantId = config.merchantId;
/// ```

/// Enumeración de ambientes disponibles
enum PaymentEnvironment {
  /// Ambiente de pruebas/desarrollo
  testing,
  
  /// Ambiente de producción
  production,
}

/// Clase de configuración para un ambiente específico
class EnvironmentConfig {
  /// Nombre descriptivo del ambiente
  final String name;
  
  /// URL base de la API de pagos
  final String baseUrl;
  
  /// Puerto de la API (null para URLs externas con puerto estándar)
  final int? port;
  
  /// Headers HTTP requeridos por la API
  final Map<String, String> headers;
  
  /// Merchant ID para DataWeb
  final String dataWebMerchantId;
  
  /// Usuario para autenticación DataWeb
  final String dataWebUsername;
  
  /// Contraseña para autenticación DataWeb
  final String dataWebPassword;
  
  /// Merchant ID para TIA
  final String tiaMerchantId;
  
  /// Usuario para autenticación TIA
  final String tiaUsername;
  
  /// Contraseña para autenticación TIA
  final String tiaPassword;
  
  /// Indica si es ambiente de pruebas
  final bool isTesting;

  const EnvironmentConfig({
    required this.name,
    required this.baseUrl,
    this.port,
    required this.headers,
    required this.dataWebMerchantId,
    required this.dataWebUsername,
    required this.dataWebPassword,
    required this.tiaMerchantId,
    required this.tiaUsername,
    required this.tiaPassword,
    required this.isTesting,
  });
}

/// Configuración centralizada de la pasarela de pagos
class PaymentConfig {
  // ══════════════════════════════════════════════════════════════════════════
  // ⚠️ CONFIGURACIÓN PRINCIPAL - CAMBIAR AQUÍ PARA ALTERNAR AMBIENTES ⚠️
  // ══════════════════════════════════════════════════════════════════════════
  
  /// ⚠️ CAMBIAR ESTE VALOR PARA ALTERNAR ENTRE AMBIENTES
  /// 
  /// - [PaymentEnvironment.testing] → Ambiente de pruebas
  /// - [PaymentEnvironment.production] → Ambiente de producción
  static const PaymentEnvironment currentEnvironment = PaymentEnvironment.testing;
  
  // ══════════════════════════════════════════════════════════════════════════
  // CONFIGURACIONES POR AMBIENTE
  // ══════════════════════════════════════════════════════════════════════════
  
  /// Configuración para ambiente de TESTING/DESARROLLO
  static const EnvironmentConfig _testingConfig = EnvironmentConfig(
    name: 'Testing/Desarrollo',
    baseUrl: '192.168.100.129', // O 'dev-api-uplink.tia.com.ec'
    port: 3100,
    headers: {
      "apiKey": "tTGyqLsR0BLtyHfHdhnjyzKMRHarFY1G",
      "Content-type": "application/json",
      "Authorization":
          "Bearer eyJhbGciOiJFUzUxMiIsInR5cCI6IkpXVCJ9.eyJpZCI6MTU4NSwiZnVsbG5hbWUiOiJDcmlzdGhpYW4gUnVpeiIsInVzZXJuYW1lIjoiY3Jpc3RoaWFuam9hb0BvdXRsb29rLmNvbSIsInVzZXJJc093bmVyIjpmYWxzZSwiZW1haWwiOiJjcmlzdGhpYW5qb2FvQG91dGxvb2suY29tIiwiY29tcGFueUlkIjoxOSwiY29tcGFueUVtYWlsIjoibm8tcmVwbHlAb3JkZW5lcy50aWEuY29tLmVjIiwiY29tcGFueVNhYVNPd25lciI6ZmFsc2UsImlzUGFyZW50Q29tcGFueSI6dHJ1ZSwiaXNDdXN0b21lciI6dHJ1ZSwiY29tcGFueU1vZHVsZXMiOlt7ImlkIjoyLCJuYW1lIjoicHJvZHVjdHMiLCJ0ZXh0IjoiUHJvZHVjdG9zIiwidXJpIjoicHJvZHVjdHMiLCJpY29uIjoic2hvcHBpbmdfYmFnIn0seyJpZCI6NiwibmFtZSI6InNoaXBwaW5ncyIsInRleHQiOiLDk3JkZW5lcyIsInVyaSI6InNoaXBwaW5ncyIsImljb24iOiJsb2NhbF9zaGlwcGluZyJ9LHsiaWQiOjksIm5hbWUiOiJjdXN0b21lclNhbGVPcmRlciIsInRleHQiOiJDbGllbnRlcyIsInVyaSI6ImN1c3RvbWVyc1NhbGVPcmRlciIsImljb24iOiJwZXJzb25fb3V0bGluZVxuIn0seyJpZCI6MTEsIm5hbWUiOiJ1c2VycyIsInRleHQiOiJVc3VhcmlvcyIsInVyaSI6InVzZXJzIiwiaWNvbiI6Imdyb3VwcyJ9LHsiaWQiOjEyLCJuYW1lIjoicm9sZXMiLCJ0ZXh0IjoiUm9sZXMiLCJ1cmkiOiJyb2xlcyIsImljb24iOiJ2ZXJpZmllZF91c2VyIn0seyJpZCI6MTQsIm5hbWUiOiJjb21wYW5pZXMiLCJ0ZXh0IjoiU3VjdXJzYWxlcyIsInVyaSI6ImNvbXBhbmllcyIsImljb24iOiJwbGFjZSJ9LHsiaWQiOjE3LCJuYW1lIjoiYXBwbm90aWZpY2F0aW9ucyIsInRleHQiOiJOb3RpZmljYWNpb25lcyIsInVyaSI6ImFwcG5vdGlmaWNhdGlvbnMiLCJpY29uIjoibm90aWZpY2F0aW9ucyJ9LHsiaWQiOjE4LCJuYW1lIjoicGF5bWVudEdhdGV3YXkiLCJ0ZXh0IjoiUGFzYXJlbGEgZGUgUGFnb3MiLCJ1cmkiOiJwYXltZW50R2F0ZXdheSIsImljb24iOiJwYXltZW50In0seyJpZCI6MTksIm5hbWUiOiJhZHMiLCJ0ZXh0IjoiUHVibGljaWRhZCBEaWdpdGFsIiwidXJpIjoiYWRzIiwiaWNvbiI6ImFkc19jbGljayJ9XSwicmVwb3J0c0J5VXNlciI6W10sInBhcmFtcyI6bnVsbCwiZmlyZWJhc2VJZCI6bnVsbCwidXNlck1vZHVsZXMiOnt9LCJjdXN0b21lcklkIjo5NDUsImlhdCI6MTY3NjQ3OTQ2NSwiZXhwIjoxNjg0MzQxODY1fQ.AYrh4b-FXywtWwfj1xgwZjCEW6dshueAHtjUWt4DTomiID9e2lw4cosVhECkFx6B81947V0-CV9sfb5FuavxqmO_AQAoZU2mYC9B0pcHsOpBUoLFCPREotplArQrQJbgSITIf_wlZKF9EC-Ck3gMWK9bwKSmMQd-v2ZPOy9SD1gMK6c_"
    },
    // Credenciales DataWeb para TESTING
    dataWebMerchantId: '1000000505',
    dataWebUsername: 'usuariows',
    dataWebPassword: 'R3d@p0l0',
    // Credenciales TIA para TESTING
    tiaMerchantId: '1015146',
    tiaUsername: 'APOLOMOBILE',
    tiaPassword: '68lA4ytm',
    isTesting: true,
  );

  /// Configuración para ambiente de PRODUCCIÓN
  static const EnvironmentConfig _productionConfig = EnvironmentConfig(
    name: 'Producción',
    baseUrl: 'api-uplink.tia.com.ec',
    port: null, // Puerto estándar HTTPS
    headers: {
      "apiKey": "1USbqdllOP7gImFXIAnxPtyGzLXAc9ZN",
      "Content-type": "application/json",
      "Authorization":
          "Bearer eyJhbGciOiJFUzUxMiIsInR5cCI6IkpXVCJ9.eyJpZCI6MzYxMiwiZnVsbG5hbWUiOiJQcnVlYmEgUHJvZHVjY2nDs24gVXN1YXJpbyBwcnVlYmEgUUEiLCJ1c2VybmFtZSI6InBydWViYXByb2RAbWFpbGluYXRvci5jb20iLCJ1c2VySXNPd25lciI6ZmFsc2UsImVtYWlsIjoicHJ1ZWJhcHJvZEBtYWlsaW5hdG9yLmNvbSIsImNvbXBhbnlJZCI6MTcsImNvbXBhbnlFbWFpbCI6Im5vLXJlcGx5QG9yZGVuZXMudGlhLmNvbS5lYyIsImNvbXBhbnlTYWFTT3duZXIiOmZhbHNlLCJpc1BhcmVudENvbXBhbnkiOnRydWUsImlzQ3VzdG9tZXIiOnRydWUsImNvbXBhbnlNb2R1bGVzIjpbeyJpZCI6MiwibmFtZSI6InByb2R1Y3RzIiwidGV4dCI6IlByb2R1Y3RvcyIsInVyaSI6InByb2R1Y3RzIiwiaWNvbiI6InNob3BwaW5nX2Jhc2tldCJ9LHsiaWQiOjYsIm5hbWUiOiJzaGlwcGluZ3MiLCJ0ZXh0Ijoiw5NyZGVuZXMiLCJ1cmkiOiJzaGlwcGluZ3MiLCJpY29uIjoibG9jYWxfc2hpcHBpbmcifSx7ImlkIjo5LCJuYW1lIjoiY3VzdG9tZXJTYWxlT3JkZXIiLCJ0ZXh0IjoiQ2xpZW50ZXMiLCJ1cmkiOiJjdXN0b21lcnNTYWxlT3JkZXIiLCJpY29uIjoiYWNjb3VudF9jaXJjbGUifSx7ImlkIjoxMSwibmFtZSI6InVzZXJzIiwidGV4dCI6IlVzdWFyaW9zIiwidXJpIjoidXNlcnMiLCJpY29uIjoic3VwZXJ2aXNlZF91c2VyX2NpcmNsZSJ9LHsiaWQiOjEyLCJuYW1lIjoicm9sZXMiLCJ0ZXh0IjoiUm9sZXMiLCJ1cmkiOiJyb2xlcyIsImljb24iOiJzZWN1cml0eSJ9LHsiaWQiOjE0LCJuYW1lIjoiY29tcGFuaWVzIiwidGV4dCI6IlN1Y3Vyc2FsZXMiLCJ1cmkiOiJjb21wYW5pZXMiLCJpY29uIjoic3RvcmUifSx7ImlkIjoxNywibmFtZSI6ImFwcG5vdGlmaWNhdGlvbnMiLCJ0ZXh0IjoiTm90aWZpY2FjaW9uZXMiLCJ1cmkiOiJhcHBub3RpZmljYXRpb25zIiwiaWNvbiI6InBob25lbGlua19yaW5nIn0seyJpZCI6MTgsIm5hbWUiOiJwYXltZW50R2F0ZXdheSIsInRleHQiOiJQYXNhcmVsYSBkZSBQYWdvcyIsInVyaSI6InBheW1lbnRHYXRld2F5IiwiaWNvbiI6InBheW1lbnQifSx7ImlkIjoxOSwibmFtZSI6ImFkcyIsInRleHQiOiJQdWJsaWNpZGFkIERpZ2l0YWwiLCJ1cmkiOiJhZHMiLCJpY29uIjoiZXZlbnQifV0sInJlcG9ydHNCeVVzZXIiOltdLCJwYXJhbXMiOm51bGwsImZpcmViYXNlSWQiOm51bGwsInVzZXJNb2R1bGVzIjp7fSwiY3VzdG9tZXJJZCI6MTI2MDMwLCJpYXQiOjE2NzY0Nzc1NzAsImV4cCI6MTY4NDMzOTk3MH0.AHCHj_RiOU3iYwV0ixk7IOVmRMd1gQNJQ4T555l5E-uKpq_CtBqRpezU87xq0sDk7xoS3ilHUITNdYIHO37enA6dAMY_3g7vpYd-boWnneupwY5htgGunPSCtKmSoawX7byCDJEv47Oe37Wi9aBZRiIGC6e0Xybv1FDEHPFE4MlrDz4r"
    },
    // ⚠️ CREDENCIALES DE PRODUCCIÓN - REEMPLAZAR CON VALORES REALES
    dataWebMerchantId: 'PROD_MERCHANT_ID', // TODO: Reemplazar
    dataWebUsername: 'PROD_USERNAME', // TODO: Reemplazar
    dataWebPassword: 'PROD_PASSWORD', // TODO: Reemplazar
    tiaMerchantId: 'PROD_TIA_MERCHANT_ID', // TODO: Reemplazar
    tiaUsername: 'PROD_TIA_USERNAME', // TODO: Reemplazar
    tiaPassword: 'PROD_TIA_PASSWORD', // TODO: Reemplazar
    isTesting: false,
  );

  // ══════════════════════════════════════════════════════════════════════════
  // GETTERS PARA ACCESO A CONFIGURACIÓN ACTUAL
  // ══════════════════════════════════════════════════════════════════════════
  
  /// Obtiene la configuración del ambiente actual
  static EnvironmentConfig get current {
    switch (currentEnvironment) {
      case PaymentEnvironment.testing:
        return _testingConfig;
      case PaymentEnvironment.production:
        return _productionConfig;
    }
  }

  /// Nombre del ambiente actual
  static String get environmentName => current.name;

  /// URL base de la API actual
  static String get baseUrl => current.baseUrl;

  /// Puerto de la API actual (null si no aplica)
  static int? get port => current.port;

  /// Headers HTTP del ambiente actual
  static Map<String, String> get headers => current.headers;

  /// Merchant ID de DataWeb del ambiente actual
  static String get dataWebMerchantId => current.dataWebMerchantId;

  /// Usuario DataWeb del ambiente actual
  static String get dataWebUsername => current.dataWebUsername;

  /// Contraseña DataWeb del ambiente actual
  static String get dataWebPassword => current.dataWebPassword;

  /// Merchant ID de TIA del ambiente actual
  static String get tiaMerchantId => current.tiaMerchantId;

  /// Usuario TIA del ambiente actual
  static String get tiaUsername => current.tiaUsername;

  /// Contraseña TIA del ambiente actual
  static String get tiaPassword => current.tiaPassword;

  /// Indica si está en modo testing
  static bool get isTesting => current.isTesting;

  /// Indica si está en modo producción
  static bool get isProduction => !current.isTesting;

  // ══════════════════════════════════════════════════════════════════════════
  // HELPERS PARA CONSTRUCCIÓN DE URIs
  // ══════════════════════════════════════════════════════════════════════════
  
  /// Construye un Uri con la configuración actual
  /// 
  /// [path] Ruta del endpoint
  /// [queryParameters] Parámetros de query opcionales
  /// 
  /// Ejemplo:
  /// ```dart
  /// final uri = PaymentConfig.buildUri(
  ///   path: '/api/checkout',
  ///   queryParameters: {'amount': '100'},
  /// );
  /// ```
  static Uri buildUri({
    required String path,
    Map<String, String>? queryParameters,
  }) {
    // Si port es null, usar esquema https sin especificar puerto
    if (port == null) {
      return Uri.https(
        baseUrl,
        path,
        queryParameters,
      );
    }
    
    // Si port está definido, usar esquema http con puerto
    return Uri.http(
      baseUrl,
      path,
      queryParameters,
    );
  }

  /// Construye un Uri con puerto específico
  /// 
  /// Útil para endpoints que requieren puertos diferentes
  static Uri buildUriWithPort({
    required String path,
    required int customPort,
    Map<String, String>? queryParameters,
  }) {
    return Uri(
      scheme: 'http',
      host: baseUrl,
      port: customPort,
      path: path,
      queryParameters: queryParameters,
    );
  }
}
