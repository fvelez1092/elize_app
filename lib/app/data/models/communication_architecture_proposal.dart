// ═══════════════════════════════════════════════════════════════════════════════
// ARQUITECTURA PROPUESTA - COMUNICACIONES OPTIMIZADA
// ═══════════════════════════════════════════════════════════════════════════════

/// Propuesta de reestructuración para optimizar rendimiento y escalabilidad
/// 
/// PROBLEMA ACTUAL:
/// - Modelos mixtos con datos ligeros y pesados
/// - Endpoints que retornan información innecesaria para listados
/// - Carga pesada en UI de listas
/// 
/// SOLUCIÓN PROPUESTA:
/// 1. Separación clara entre Summary (listados) y Detail (detalle completo)
/// 2. Endpoints optimizados independientes
/// 3. Arquitectura escalable para representantes y estudiantes

import 'package:elize/app/data/models/global/enum_prioridad_comunicacion.dart';
import 'package:elize/app/data/models/representative/activitie_response_model.dart';

// ═══════════════════════════════════════════════════════════════════════════════
// INTERFACES BASE - COMPARTIDAS ENTRE REPRESENTANTE Y ESTUDIANTE
// ═══════════════════════════════════════════════════════════════════════════════

/// Interface base para comunicaciones ligeras (listados)
abstract class IComunicationSummary {
  int? get id;
  String? get asunto;
  String? get emisor;
  DateTime? get fechaComunicacion;
  bool? get visto;
  bool? get tieneArchivos;
  PrioridadComunicacion? get prioridad;
  String? get iconoCategoria;
  String? get resumenDetalle;
}

/// Interface base para comunicaciones completas (detalle)
abstract class IComunicationDetail {
  int? get id;
  String? get detalleCompleto;
  String? get comunicadoHTML;
  List<MyFiles>? get archivos;
  DateTime? get fechaCaducidad;
  bool? get puedeResponder;
  Map<String, dynamic>? get metadataAdicional;
}

// ═══════════════════════════════════════════════════════════════════════════════
// MODELOS PARA REPRESENTANTES - OPTIMIZADOS
// ═══════════════════════════════════════════════════════════════════════════════

/// Modelo ligero para listado de comunicaciones del representante
/// 
/// Solo contiene datos esenciales para mostrar en ListView:
/// - Información básica de identificación
/// - Estados visuales (leído/no leído, prioridad, íconos)
/// - Datos de resumen (preview del contenido)
/// 
/// Tamaño estimado: ~200-300 bytes por comunicación
class RepresentativeComunicationSummary implements IComunicationSummary {
  @override
  final int? id;
  
  @override
  final String? asunto;
  
  @override
  final String? emisor;
  
  @override
  final DateTime? fechaComunicacion;
  
  @override
  final bool? visto;
  
  @override
  final bool? tieneArchivos;
  
  @override
  final PrioridadComunicacion? prioridad;
  
  @override
  final String? iconoCategoria;
  
  @override
  final String? resumenDetalle; // Max 100 caracteres
  
  // Campos específicos del representante
  final int? idEmisor;
  final String? tipoComunicacion;
  final bool? esRespuesta;
  final int? mensajesSinLeer;
  final String? nombreChatPartner;
  final int? categoria;

  const RepresentativeComunicationSummary({
    this.id,
    this.asunto,
    this.emisor,
    this.fechaComunicacion,
    this.visto,
    this.tieneArchivos,
    this.prioridad,
    this.iconoCategoria,
    this.resumenDetalle,
    this.idEmisor,
    this.tipoComunicacion,
    this.esRespuesta,
    this.mensajesSinLeer,
    this.nombreChatPartner,
    this.categoria,
  });

  factory RepresentativeComunicationSummary.fromJson(Map<String, dynamic> json) {
    return RepresentativeComunicationSummary(
      id: json["id"],
      idEmisor: json["idemisor"],
      asunto: json["asunto"],
      emisor: json["emisor"],
      fechaComunicacion: json["fecha_comunicacion"] != null
          ? DateTime.parse(json["fecha_comunicacion"])
          : null,
      visto: json["visto"] ?? false,
      tieneArchivos: json["tiene_archivos"] ?? false,
      prioridad: json["prioridad_comunicacion"] != null
          ? prioridadComunicacionValues.map[json["prioridad_comunicacion"]]
          : null,
      iconoCategoria: json["icono_categoria"],
      resumenDetalle: json["resumen_detalle"], // Backend trunca a 100 chars
      tipoComunicacion: json["tipo_comunicacion"],
      esRespuesta: json["es_respuesta"] ?? false,
      mensajesSinLeer: json["mensajes_sin_leer"] ?? 0,
      nombreChatPartner: json["nombre_chat_partner"],
      categoria: json["categoria"],
    );
  }
}

/// Modelo completo para detalle de comunicación del representante
/// 
/// Contiene todos los datos pesados necesarios para la vista de detalle:
/// - Contenido completo (HTML, texto)
/// - Archivos adjuntos con metadatos
/// - Historial de respuestas
/// - Configuraciones avanzadas
/// 
/// Tamaño estimado: ~2-5KB por comunicación (dependiendo de archivos)
class RepresentativeComunicationDetail implements IComunicationDetail {
  @override
  final int? id;
  
  @override
  final String? detalleCompleto;
  
  @override
  final String? comunicadoHTML;
  
  @override
  final List<MyFiles>? archivos;
  
  @override
  final DateTime? fechaCaducidad;
  
  @override
  final bool? puedeResponder;
  
  @override
  final Map<String, dynamic>? metadataAdicional;

  // Campos específicos del representante para detalle
  final List<RepresentativeComunicacionDetalle>? destinatarios;
  final List<dynamic>? respuestas; // Historial completo de chat
  final bool? enviarRespuesta;
  final int? idPersonaValidacion;
  final String? configuracionNotificaciones;

  const RepresentativeComunicationDetail({
    this.id,
    this.detalleCompleto,
    this.comunicadoHTML,
    this.archivos,
    this.fechaCaducidad,
    this.puedeResponder,
    this.metadataAdicional,
    this.destinatarios,
    this.respuestas,
    this.enviarRespuesta,
    this.idPersonaValidacion,
    this.configuracionNotificaciones,
  });

  factory RepresentativeComunicationDetail.fromJson(Map<String, dynamic> json) {
    return RepresentativeComunicationDetail(
      id: json["id"],
      detalleCompleto: json["detalle_completo"],
      comunicadoHTML: json["comunicado_html"],
      archivos: json["archivos"] != null
          ? List<MyFiles>.from(json["archivos"].map((x) => MyFiles.fromJson(x)))
          : null,
      fechaCaducidad: json["fecha_caducidad"] != null
          ? DateTime.parse(json["fecha_caducidad"])
          : null,
      puedeResponder: json["puede_responder"] ?? false,
      metadataAdicional: json["metadata_adicional"],
      destinatarios: json["destinatarios"] != null
          ? List<RepresentativeComunicacionDetalle>.from(
              json["destinatarios"].map((x) => RepresentativeComunicacionDetalle.fromJson(x)))
          : null,
      respuestas: json["respuestas"],
      enviarRespuesta: json["enviar_respuesta"],
      idPersonaValidacion: json["id_persona_validacion"],
      configuracionNotificaciones: json["configuracion_notificaciones"],
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// MODELOS PARA ESTUDIANTES - OPTIMIZADOS
// ═══════════════════════════════════════════════════════════════════════════════

/// Modelo ligero para listado de comunicaciones del estudiante
class StudentComunicationSummary implements IComunicationSummary {
  @override
  final int? id;
  
  @override
  final String? asunto;
  
  @override
  final String? emisor;
  
  @override
  final DateTime? fechaComunicacion;
  
  @override
  final bool? visto;
  
  @override
  final bool? tieneArchivos;
  
  @override
  final PrioridadComunicacion? prioridad;
  
  @override
  final String? iconoCategoria;
  
  @override
  final String? resumenDetalle;

  // Campos específicos del estudiante
  final int? idEmisor;
  final String? tipoComunicacion;
  final bool? requiereRespuesta;
  final DateTime? fechaLimiteRespuesta;

  const StudentComunicationSummary({
    this.id,
    this.asunto,
    this.emisor,
    this.fechaComunicacion,
    this.visto,
    this.tieneArchivos,
    this.prioridad,
    this.iconoCategoria,
    this.resumenDetalle,
    this.idEmisor,
    this.tipoComunicacion,
    this.requiereRespuesta,
    this.fechaLimiteRespuesta,
  });

  factory StudentComunicationSummary.fromJson(Map<String, dynamic> json) {
    return StudentComunicationSummary(
      id: json["id"],
      idEmisor: json["idemisor"],
      asunto: json["asunto"],
      emisor: json["emisor"],
      fechaComunicacion: json["fecha_comunicacion"] != null
          ? DateTime.parse(json["fecha_comunicacion"])
          : null,
      visto: json["visto"] ?? false,
      tieneArchivos: json["tiene_archivos"] ?? false,
      prioridad: json["prioridad_comunicacion"] != null
          ? prioridadComunicacionValues.map[json["prioridad_comunicacion"]]
          : null,
      iconoCategoria: json["icono_categoria"],
      resumenDetalle: json["resumen_detalle"],
      tipoComunicacion: json["tipo_comunicacion"],
      requiereRespuesta: json["requiere_respuesta"] ?? false,
      fechaLimiteRespuesta: json["fecha_limite_respuesta"] != null
          ? DateTime.parse(json["fecha_limite_respuesta"])
          : null,
    );
  }
}

/// Modelo completo para detalle de comunicación del estudiante
class StudentComunicationDetail implements IComunicationDetail {
  @override
  final int? id;
  
  @override
  final String? detalleCompleto;
  
  @override
  final String? comunicadoHTML;
  
  @override
  final List<MyFiles>? archivos;
  
  @override
  final DateTime? fechaCaducidad;
  
  @override
  final bool? puedeResponder;
  
  @override
  final Map<String, dynamic>? metadataAdicional;

  // Campos específicos del estudiante para detalle
  final bool? enviarRespuesta;
  final String? instruccionesRespuesta;
  final List<String>? opcionesRespuestaRapida;

  const StudentComunicationDetail({
    this.id,
    this.detalleCompleto,
    this.comunicadoHTML,
    this.archivos,
    this.fechaCaducidad,
    this.puedeResponder,
    this.metadataAdicional,
    this.enviarRespuesta,
    this.instruccionesRespuesta,
    this.opcionesRespuestaRapida,
  });

  factory StudentComunicationDetail.fromJson(Map<String, dynamic> json) {
    return StudentComunicationDetail(
      id: json["id"],
      detalleCompleto: json["detalle_completo"],
      comunicadoHTML: json["comunicado_html"],
      archivos: json["archivos"] != null
          ? List<MyFiles>.from(json["archivos"].map((x) => MyFiles.fromJson(x)))
          : null,
      fechaCaducidad: json["fecha_caducidad"] != null
          ? DateTime.parse(json["fecha_caducidad"])
          : null,
      puedeResponder: json["puede_responder"] ?? false,
      metadataAdicional: json["metadata_adicional"],
      enviarRespuesta: json["enviar_respuesta"],
      instruccionesRespuesta: json["instrucciones_respuesta"],
      opcionesRespuestaRapida: json["opciones_respuesta_rapida"] != null
          ? List<String>.from(json["opciones_respuesta_rapida"])
          : null,
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// MODELOS DE RESPUESTA HTTP - OPTIMIZADOS
// ═══════════════════════════════════════════════════════════════════════════════

/// Response para listados ligeros de comunicaciones (representante)
class RepresentativeComunicationSummaryResponse {
  final bool ok;
  final bool? exit;
  final dynamic observacion;
  final List<RepresentativeComunicationSummary>? datos;
  final bool verNotas;
  final bool? showButtonCreateComunication;
  final int? totalPaginas;
  final int? totalComunicaciones;

  const RepresentativeComunicationSummaryResponse({
    required this.ok,
    required this.exit,
    required this.observacion,
    required this.datos,
    required this.verNotas,
    required this.showButtonCreateComunication,
    this.totalPaginas,
    this.totalComunicaciones,
  });

  factory RepresentativeComunicationSummaryResponse.fromJson(Map<String, dynamic> json) {
    return RepresentativeComunicationSummaryResponse(
      ok: json["ok"] ?? false,
      exit: json["exit"],
      observacion: json["observacion"],
      datos: json["datos"] != null
          ? List<RepresentativeComunicationSummary>.from(
              json["datos"].map((x) => RepresentativeComunicationSummary.fromJson(x)))
          : null,
      verNotas: json["ver_notas"] ?? false,
      showButtonCreateComunication: json["show_button_create_comunication"],
      totalPaginas: json["total_paginas"],
      totalComunicaciones: json["total_comunicaciones"],
    );
  }
}

/// Response para detalle completo de comunicación (representante)
class RepresentativeComunicationDetailResponse {
  final bool ok;
  final bool? exit;
  final dynamic observacion;
  final RepresentativeComunicationDetail? datos;
  final bool verNotas;

  const RepresentativeComunicationDetailResponse({
    required this.ok,
    required this.exit,
    required this.observacion,
    required this.datos,
    required this.verNotas,
  });

  factory RepresentativeComunicationDetailResponse.fromJson(Map<String, dynamic> json) {
    return RepresentativeComunicationDetailResponse(
      ok: json["ok"] ?? false,
      exit: json["exit"],
      observacion: json["observacion"],
      datos: json["datos"] != null
          ? RepresentativeComunicationDetail.fromJson(json["datos"])
          : null,
      verNotas: json["ver_notas"] ?? false,
    );
  }
}

/// Response para listados ligeros de comunicaciones (estudiante)
class StudentComunicationSummaryResponse {
  final bool ok;
  final bool? exit;
  final dynamic observacion;
  final List<StudentComunicationSummary>? datos;
  final bool verNotas;
  final bool? showButtonCreateComunication;
  final int? totalPaginas;
  final int? totalComunicaciones;

  const StudentComunicationSummaryResponse({
    required this.ok,
    required this.exit,
    required this.observacion,
    required this.datos,
    required this.verNotas,
    required this.showButtonCreateComunication,
    this.totalPaginas,
    this.totalComunicaciones,
  });

  factory StudentComunicationSummaryResponse.fromJson(Map<String, dynamic> json) {
    return StudentComunicationSummaryResponse(
      ok: json["ok"] ?? false,
      exit: json["exit"],
      observacion: json["observacion"],
      datos: json["datos"] != null
          ? List<StudentComunicationSummary>.from(
              json["datos"].map((x) => StudentComunicationSummary.fromJson(x)))
          : null,
      verNotas: json["ver_notas"] ?? false,
      showButtonCreateComunication: json["show_button_create_comunication"],
      totalPaginas: json["total_paginas"],
      totalComunicaciones: json["total_comunicaciones"],
    );
  }
}

/// Response para detalle completo de comunicación (estudiante)
class StudentComunicationDetailResponse {
  final bool ok;
  final bool? exit;
  final dynamic observacion;
  final StudentComunicationDetail? datos;
  final bool verNotas;

  const StudentComunicationDetailResponse({
    required this.ok,
    required this.exit,
    required this.observacion,
    required this.datos,
    required this.verNotas,
  });

  factory StudentComunicationDetailResponse.fromJson(Map<String, dynamic> json) {
    return StudentComunicationDetailResponse(
      ok: json["ok"] ?? false,
      exit: json["exit"],
      observacion: json["observacion"],
      datos: json["datos"] != null
          ? StudentComunicationDetail.fromJson(json["datos"])
          : null,
      verNotas: json["ver_notas"] ?? false,
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// HELPERS Y EXTENSIONES
// ═══════════════════════════════════════════════════════════════════════════════

/// Extensión para convertir Summary a argumentos de navegación hacia Detail
extension ComunicationSummaryNavigation on IComunicationSummary {
  Map<String, dynamic> toDetailNavigationArgs() {
    return {
      'id': id,
      'asunto': asunto,
      'emisor': emisor,
      'fechaComunicacion': fechaComunicacion?.toIso8601String(),
      'visto': visto,
      'tieneArchivos': tieneArchivos,
      'prioridad': prioridad?.name,
    };
  }
}

/// Extensión para validaciones comunes
extension ComunicationValidation on IComunicationSummary {
  bool get esUrgente => prioridad == PrioridadComunicacion.urgente;
  bool get esReciente => fechaComunicacion != null && 
      DateTime.now().difference(fechaComunicacion!).inHours < 24;
  bool get necesitaAtencion => !visto! && (tieneArchivos! || esUrgente);
}

// ═══════════════════════════════════════════════════════════════════════════════
// DOCUMENTACIÓN DE USO
// ═══════════════════════════════════════════════════════════════════════════════

/// ENDPOINTS RECOMENDADOS PARA BACKEND:
/// 
/// REPRESENTANTE:
/// - GET /comunicaciones/summary - Lista ligera para UI
/// - GET /comunicaciones/detail/{id} - Detalle completo
/// 
/// ESTUDIANTE:
/// - GET /comunicaciones-estudiante/summary - Lista ligera para UI  
/// - GET /comunicaciones-estudiante/detail/{id} - Detalle completo
/// 
/// BENEFICIOS ESPERADOS:
/// - Reducción de 40-60% en tamaño de respuestas de listado
/// - Mejora de 30-50% en velocidad de carga inicial
/// - Reducción significativa de frames perdidos en ListView
/// - Arquitectura escalable para nuevas funcionalidades
/// 
/// MIGRACIÓN SUGERIDA:
/// 1. Implementar nuevos modelos en paralelo
/// 2. Crear endpoints optimizados
/// 3. Migrar controllers gradualmente
/// 4. Deprecar modelos antiguos
/// 5. Eliminar código legacy

/// Helper para mantener compatibilidad durante migración
class RepresentativeComunicacionDetalle {
  String? receptor;
  bool? visto;
  DateTime? fechaVisto;
  String? vistoPlataforma;

  RepresentativeComunicacionDetalle({
    this.receptor,
    this.visto,
    this.fechaVisto,
    this.vistoPlataforma,
  });

  factory RepresentativeComunicacionDetalle.fromJson(Map<String, dynamic> json) => 
      RepresentativeComunicacionDetalle(
        receptor: json["receptor"],
        visto: json["visto"],
        fechaVisto: json["fecha_visto"] != null
            ? DateTime.parse(json["fecha_visto"])
            : null,
        vistoPlataforma: json["visto_plataforma"],
      );
}
