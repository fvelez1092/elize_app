/// Interface común para comunicaciones entre los modelos de Representante y Personal.
/// Define el contrato compartido que debe cumplir cualquier implementación de comunicación.
abstract class ComunicationInterface {
  // === PROPIEDADES COMUNES OBLIGATORIAS ===

  /// ID único de la comunicación
  int? get id;

  /// ID del emisor de la comunicación
  int? get idemisor;

  /// Asunto o título de la comunicación
  String? get asunto;

  /// Contenido detallado de la comunicación
  String? get detalle;

  /// Tipo de comunicación (ej: "Comunicación general", "Aviso importante")
  String? get tipoComunicacion;

  /// Prioridad de la comunicación como string (ej: "Normal", "Urgente", "Preocupante")
  String? get prioridad;

  /// ID numérico de la prioridad
  int? get idprioridad;

  /// Archivos adjuntos (puede ser bool o lista dependiendo del contexto)
  dynamic get archivos;

  /// Indica si la comunicación tiene respuesta disponible
  bool? get respuesta;

  /// Lista de respuestas asociadas a la comunicación
  List<dynamic>? get respuestas;

  /// Indica si se puede enviar respuesta
  bool? get enviarRespuesta;

  /// Fecha límite o caducidad de la comunicación
  DateTime? get fechaCaducidad;

  // === MÉTODOS AUXILIARES COMUNES ===

  /// Verifica si la comunicación tiene archivos adjuntos
  bool get hayArchivos;

  /// Verifica si la comunicación tiene respuestas disponibles
  bool get hayRespuesta;
}

/*
PROPIEDADES/MÉTODOS NO COMPARTIDOS:

=== SOLO EN REPRESENTANTE (Comunication) ===
- String? emisor (nombre del emisor)
- DateTime? fechaComunicacion
- PrioridadComunicacion? prioridadComunicacion (enum)
- bool? visto
- List<MyFiles>? archivos (cuando no es bool)

=== SOLO EN PERSONAL (PersonalComunication) ===
- int? idEncabezado
- int? idcategoria
- int? idforma
- List<MyFiles>? archivosDetalle
- bool? borrador
- bool? programado
- bool? papelera
- bool? favorito
- bool? importante
- DateTime? fechaCreacion
- DateTime? fechaActualizacionEncabezado
- bool? estadoEncabezado
- List<ComunicacionesDetalle>? comunicacionesDetalle
- String? nombreReceptor
- int? totalReceptores
- int? totalVistos
- int? totalNoVistos
- int? totalMovil
- int? totalWeb
- String? categoria
- Forma? forma
- bool? isPersonal
- DateTime? fechaProgramacion

=== DIFERENCIAS EN TIPOS/ESTRUCTURA ===
- archivos: en Representante puede ser List<MyFiles> o bool, en Personal es bool + archivosDetalle separado
- prioridad: en Representante es enum PrioridadComunicacion, en Personal es String
- fechas: Representante usa fechaComunicacion, Personal usa fechaCreacion/fechaActualizacion
- identificadores: diferentes esquemas de IDs y categorización
*/
