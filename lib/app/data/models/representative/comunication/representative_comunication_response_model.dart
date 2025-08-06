// To parse this JSON data, do
//
//     final comunicationDontReadResponse = comunicationDontReadResponseFromJson(jsonString);

import 'dart:convert';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/representative/comunication/representative_comunication_respuestas_response_model.dart';
import 'package:elize/app/modules/utils/utils.dart';
import 'package:elize/app/modules/representative/comunications/controllers/comunications_controller.dart';

ComunicationResponse comunicationDontReadResponseFromJson(String str) =>
    ComunicationResponse.fromJson(json.decode(str));

class ComunicationResponse {
  ComunicationResponse({
    required this.ok,
    required this.exit,
    required this.observacion,
    required this.datos,
    required this.verNotas,
    required this.showButtonCreateComunication,
  });

  bool ok;
  bool? exit;
  dynamic observacion;
  List<Comunication>? datos;
  bool verNotas;
  bool? showButtonCreateComunication;

  factory ComunicationResponse.fromJson(Map<String, dynamic> json) {
    return ComunicationResponse(
      ok: json["ok"] ?? false,
      exit: json["exit"],
      observacion: json["observacion"],
      datos: json["datos"] == null
          ? []
          : List<Comunication>.from(
              json["datos"].map((x) => Comunication.fromJson(x))),
      verNotas: json["ver_notas"] ?? false,
      showButtonCreateComunication: json["show_button_create_comunication"],
    );
  }

  @override
  String toString() {
    return 'ComunicationResponse(ok: $ok, exit: $exit, observacion: $observacion, '
        'datos: ${datos?.length ?? 0}, verNotas: $verNotas, showButtonCreateComunication: $showButtonCreateComunication)';
  }
}

/// Modelo simplificado para comunicaciones del módulo representante
///
/// Representa una comunicación bidireccional entre personal educativo
/// y representantes, con campos esenciales para la funcionalidad core.
class Comunication {
  // ═══════════════════════════════════════════════════════════════════════════════
  // CONSTRUCTOR
  // ═══════════════════════════════════════════════════════════════════════════════

  Comunication({
    // Campos básicos de identificación
    this.id,
    this.idEmisor,
    this.asunto,
    this.emisor,
    this.tipo,
    this.detalle,
    this.fechaComunicacion,
    this.fechaCaducidad,

    // Prioridad y estado
    this.prioridadComunicacion,
    this.idprioridad,
    this.visto,
    this.idPersonaValidacion,

    // Archivos y respuestas
    this.archivos,
    this.respuesta,
    this.respuestas,
    this.enviarRespuesta,
    this.mensajesSinLeer,

    // Campos de destinatarios (pueden llegar como null)
    this.nombreReceptor,
    this.comunicacionesDetalle,
    this.nombreChatPartner,

    // Campo de categoría (conservado)
    this.categoria,
  });

  // ═══════════════════════════════════════════════════════════════════════════════
  // CAMPOS BÁSICOS DE IDENTIFICACIÓN
  // ═══════════════════════════════════════════════════════════════════════════════

  /// ID único de la comunicación
  final int? id;

  /// ID del emisor (personal educativo o representante)
  final int? idEmisor;

  /// Asunto de la comunicación
  final String? asunto;

  /// Nombre del emisor
  final String? emisor;

  /// Tipo de comunicación (general, disciplinario, etc.)
  final String? tipo;

  /// Contenido detallado de la comunicación (puede incluir HTML)
  final String? detalle;

  /// Fecha y hora de creación de la comunicación
  final DateTime? fechaComunicacion;

  /// Fecha límite para responder (opcional)
  final DateTime? fechaCaducidad;

  // ═══════════════════════════════════════════════════════════════════════════════
  // PRIORIDAD Y ESTADO
  // ═══════════════════════════════════════════════════════════════════════════════

  /// Prioridad de la comunicación (normal, preocupante, urgente)
  final PrioridadComunicacion? prioridadComunicacion;

  /// ID numérico de prioridad (1=normal, 2=preocupante, 3=urgente)
  final int? idprioridad;

  /// Indica si el representante ya vio esta comunicación
  final bool? visto;

  final int? idPersonaValidacion;

  // ═══════════════════════════════════════════════════════════════════════════════
  // ARCHIVOS Y RESPUESTAS
  // ═══════════════════════════════════════════════════════════════════════════════
  /// Archivos adjuntos (puede ser bool o List<MyFiles>)
  final dynamic archivos;

  /// Indica si se puede responder a esta comunicación
  final bool? respuesta;

  /// Lista de respuestas existentes en el hilo de conversación
  final List<Respuesta>? respuestas;

  /// Indica si se puede enviar respuesta (campo de control)
  final bool? enviarRespuesta;

  /// Indica el número de mensajes sin leer en la comunicación
  final int? mensajesSinLeer;

  // ═══════════════════════════════════════════════════════════════════════════════
  // INFORMACIÓN DE DESTINATARIOS
  // ═══════════════════════════════════════════════════════════════════════════════

  /// Nombre del receptor principal (para comunicaciones individuales)
  final String? nombreReceptor;

  /// Lista detallada de destinatarios con estado de visto
  final List<RepresentativeComunicacionDetalle>? comunicacionesDetalle;

  /// Nombre del interlocutor en chats (si aplica)
  final String? nombreChatPartner;

  // ═══════════════════════════════════════════════════════════════════════════════
  // CAMPO DE CATEGORÍA (CONSERVADO)
  // ═══════════════════════════════════════════════════════════════════════════════

  /// ID de categoría (ID y su significado otorgados por el backend)
  final int? categoria;

  // ═══════════════════════════════════════════════════════════════════════════════
  // GETTERS Y MÉTODOS ÚTILES
  // ═══════════════════════════════════════════════════════════════════════════════

  /// Determina si esta comunicación fue enviada por el representante actual
  ///
  /// SOLUCIÓN DINÁMICA: Usa métodos estáticos del controlador para determinar
  /// qué ID de categoría corresponde a "Enviados" según los filtros del backend.
  /// Esto evita hardcodear valores que pueden cambiar.
  ///
  /// Estrategia de detección (en orden de prioridad):
  /// 1. Usar clasificación dinámica basada en filtros del backend
  /// 2. Comparar idEmisor con el ID del representante actual
  /// 3. Fallback: usar lógica heurística basada en capacidad de respuesta
  bool get isEnviado {
    // Prioridad 1: Usar clasificación dinámica basada en filtros del backend
    if (categoria != null) {
      // Importar dinámicamente el controlador para evitar dependencias circulares
      try {
        // Usar método estático que maneja la lógica dinámica internamente
        return ComunicationsController.isCategoriaDinamicaEnviados(categoria);
      } catch (e) {
        // Si falla, usar fallback con patrón conocido
        return categoria ==
            3; // Fallback basado en análisis de datos del usuario
      }
    }

    // Prioridad 2: Comparar con ID del representante actual
    final currentRepresentativeId = GlobalMemory.to.haveIdRepresentative();
    if (currentRepresentativeId != null && idEmisor != null) {
      return idEmisor == currentRepresentativeId;
    }

    // Prioridad 3: Fallback - Los mensajes con respuesta=false generalmente son enviados
    // porque no se puede responder a mensajes propios
    return respuesta == false;
  }

  /// Determina si esta comunicación fue recibida por el representante
  bool get isRecibido => !isEnviado;

  /// Obtiene la categoría calculada basada en el ID de categoría del backend
  /// Usa los nombres dinámicos desde el backend en lugar de hardcodear "Enviado"/"Recibido"
  String get categoriaCalculada {
    // Intentar obtener el nombre desde el backend primero
    try {
      // Importar dinámicamente para evitar dependencias circulares
      return ComunicationsController.getNombreCategoriaDinamica(categoria);
    } catch (e) {
      // Fallback si no se puede acceder al controlador
      if (categoria != null) {
        switch (categoria) {
          case 1:
            return "Recibido";
          case 2:
            return "Negado";
          case 3:
            return "Enviado";
          default:
            return "Categoría no reconocida";
        }
      }
      // Último fallback usando lógica heurística
      return isEnviado ? "Enviado" : "Recibido";
    }
  }

  /// Obtiene el ID de categoría calculado
  /// Según análisis del backend:
  /// 1 = Comunicaciones recibidas por el representante
  /// 3 = Comunicaciones enviadas por el representante
  /// Prioriza el campo categoria del backend si está disponible
  int get categoriaIdCalculada {
    // Si tenemos categoria del backend, usarla directamente
    if (categoria != null) {
      return categoria!;
    }
    // Fallback: calcular basado en isEnviado
    // 3 = enviado, 1 = recibido (según patrón del backend)
    return isEnviado ? 3 : 1;
  }

  /// Obtiene el número total de respuestas en el hilo
  int get totalRespuestas => respuestas?.length ?? 0;

  /// Indica si esta comunicación tiene respuestas
  bool get tieneRespuestas => totalRespuestas > 0;

  /// Indica si tiene archivos adjuntos
  bool get tieneArchivos {
    if (archivos == null) return false;
    if (archivos is bool) return archivos as bool;
    if (archivos is List) return (archivos as List).isNotEmpty;
    return false;
  }

  /// Indica si se puede responder a esta comunicación
  /// SIMPLIFICADO: Solo usar el campo 'respuesta' que siempre está presente
  bool get puedeResponder => respuesta == true;

  /// Indica si la comunicación está vencida (pasó la fecha de caducidad)
  bool get estaVencida {
    if (fechaCaducidad == null) return false;
    return DateTime.now().isAfter(fechaCaducidad!);
  }

  /// Obtiene el nivel de prioridad como string para mostrar en UI
  String get prioridadTexto {
    switch (prioridadComunicacion) {
      case PrioridadComunicacion.urgente:
        return "Urgente";
      case PrioridadComunicacion.preocupante:
        return "Preocupante";
      case PrioridadComunicacion.normal:
      default:
        return "Normal";
    }
  }

  // ═══════════════════════════════════════════════════════════════════════════════
  // MÉTODOS DE UTILIDAD
  // ═══════════════════════════════════════════════════════════════════════════════

  /// Convierte la comunicación a Map para debugging o logging
  Map<String, dynamic> toDebugMap() {
    return {
      'id': id,
      'asunto': asunto,
      'emisor': emisor,
      'tipo': tipo,
      'fechaComunicacion': fechaComunicacion?.toIso8601String(),
      'visto': visto,
      'isEnviado': isEnviado,
      'isRecibido': isRecibido,
      'prioridad': prioridadTexto,
      'tieneArchivos': tieneArchivos,
      'puedeResponder': puedeResponder,
      'idPersonaValidacion': idPersonaValidacion,
    };
  }

  /// Crea una copia de la comunicación con campos modificados
  Comunication copyWith({
    bool? visto,
    String? emisor,
    String? detalle,
    int? idEmisor,
    List<Respuesta>? respuestas,
    bool? enviarRespuesta,
  }) {
    return Comunication(
      id: id,
      idEmisor: idEmisor ?? this.idEmisor,
      asunto: asunto,
      emisor: emisor ?? this.emisor,
      tipo: tipo,
      detalle: detalle ?? this.detalle,
      fechaComunicacion: fechaComunicacion,
      fechaCaducidad: fechaCaducidad,
      prioridadComunicacion: prioridadComunicacion,
      idprioridad: idprioridad,
      visto: visto ?? this.visto,
      archivos: archivos,
      respuesta: respuesta,
      respuestas: respuestas ?? this.respuestas,
      enviarRespuesta: enviarRespuesta,
      nombreReceptor: nombreReceptor,
      comunicacionesDetalle: comunicacionesDetalle,
      nombreChatPartner: nombreChatPartner,
      categoria: categoria,
      idPersonaValidacion: idPersonaValidacion,
    );
  }

  @override
  String toString() {
    return 'Comunication('
        'id: $id, '
        'idEmisor: $idEmisor, '
        'asunto: "$asunto", '
        'emisor: "$emisor", '
        'tipo: "$tipo", '
        'detalle: "${detalle?.replaceAll('\n', ' ')}", '
        'fechaComunicacion: $fechaComunicacion, '
        'fechaCaducidad: $fechaCaducidad, '
        'prioridadTexto: "$prioridadTexto", '
        'idprioridad: $idprioridad, '
        'visto: $visto, '
        'idPersonaValidacion: $idPersonaValidacion, '
        'tieneArchivos: $tieneArchivos, '
        'totalRespuestas: $totalRespuestas, '
        'respuesta: $respuesta, '
        'puedeResponder: $puedeResponder, '
        'categoria (backend): $categoria, '
        'categoriaCalculada: "$categoriaCalculada", '
        'nombreChatPartner: "$nombreChatPartner", '
        'nombreReceptor: "$nombreReceptor"'
        ')';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Comunication && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;

  // ═══════════════════════════════════════════════════════════════════════════════
  // SERIALIZACIÓN
  // ═══════════════════════════════════════════════════════════════════════════════

  /// Crea una instancia de Comunication desde un Map JSON
  factory Comunication.fromJson(Map<String, dynamic> json) {
    return Comunication(
      // Campos básicos de identificación - AJUSTADOS A LA RESPUESTA REAL DEL BACKEND
      id: json["id"],
      idEmisor: json["idEmisor"] ??
          json["id_emisor"] ??
          json["idemisor"], // Backend usa 'idEmisor'
      asunto: json["asunto"],
      emisor: json["emisor"],
      tipo: json["tipo_comunicacion"] ??
          json["tipo"], // Backend usa 'tipo_comunicacion'
      detalle: json["detalle"],
      fechaComunicacion: json["fecha_comunicacion"] != null
          ? DateTime.tryParse(json["fecha_comunicacion"])
          : null,
      fechaCaducidad:
          json["fechaCaducidad"] != null // Backend usa 'fechaCaducidad'
              ? DateTime.tryParse(json["fechaCaducidad"])
              : json["fecha_caducidad"] != null
                  ? DateTime.tryParse(json["fecha_caducidad"])
                  : null,

      // Prioridad y estado
      prioridadComunicacion: json["prioridad_comunicacion"] != null
          ? prioridadComunicacionValues.map[json["prioridad_comunicacion"]]
          : null,
      nombreChatPartner: json["nombreChatPartner"],
      // idprioridad se calcula desde prioridad_comunicacion ya que no viene del backend
      idprioridad: _calcularIdPrioridad(json["prioridad_comunicacion"]),
      visto: json["visto"],
      idPersonaValidacion: json["idPersonaValidacion"],

      // Archivos y respuestas
      archivos: json["archivos"],
      respuesta: json["respuesta"],
      respuestas: json["respuestas"] != null
          ? List<Respuesta>.from(
              json["respuestas"].map((x) => Respuesta.fromJson(x)))
          : null,

      enviarRespuesta: json["enviarRespuesta"],

      // Campos de receptor - NO VIENEN DEL BACKEND (valores por defecto)
      nombreReceptor:
          json["receptor"] ?? json["nombre_receptor"] ?? json["nombreReceptor"],
      comunicacionesDetalle: json["comunicaciones_detalle"] != null
          ? List<RepresentativeComunicacionDetalle>.from(
              json["comunicaciones_detalle"]
                  .map((x) => RepresentativeComunicacionDetalle.fromJson(x)))
          : null,

      // Campo de categoría conservado
      categoria: json["categoria"] ?? json["idcategoria"],
    );
  }

  /// Calcula el ID de prioridad numérico basado en el string del backend
  static int? _calcularIdPrioridad(String? prioridadString) {
    if (prioridadString == null) return 1; // Por defecto normal

    switch (prioridadString.toUpperCase()) {
      case 'NORMAL':
        return 1;
      case 'PREOCUPANTE':
        return 2;
      case 'URGENTE':
        return 3;
      default:
        return 1; // Por defecto normal
    }
  }

  /// Convierte la comunicación a Map JSON (para debugging principalmente)
  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "idEmisor": idEmisor,
      "asunto": asunto,
      "emisor": emisor,
      "tipo_comunicacion": tipo,
      "detalle": detalle,
      "fecha_comunicacion": fechaComunicacion?.toIso8601String(),
      "fechaCaducidad": fechaCaducidad?.toIso8601String(),
      "prioridad_comunicacion": prioridadComunicacion != null
          ? prioridadComunicacionValues.reverse[prioridadComunicacion]
          : null,
      "idprioridad": idprioridad,
      "visto": visto,
      "archivos": archivos,
      "respuesta": respuesta,
      "respuestas": respuestas?.map((x) => x.toString()).toList(),
      "enviarRespuesta": enviarRespuesta,
      "nombreReceptor": nombreReceptor,
      "categoria": categoria,
    };
  }
}

class DetalleComunicacion {
  DetalleComunicacion(
      {required this.id,
      required this.emisor,
      required this.asunto,
      required this.tipo,
      required this.detalle,
      required this.comunicado,
      required this.fechaComunicacion,
      required this.prioridadComunicacion,
      required this.visto,
      required this.archivos,
      required this.idPersonaValidacion});

  int id;
  String emisor;
  String asunto;
  String tipo;
  String detalle;
  String comunicado;
  DateTime fechaComunicacion;
  String prioridadComunicacion;
  bool visto;
  String archivos;
  int idPersonaValidacion;

  factory DetalleComunicacion.fromJson(Map<String, dynamic> json) =>
      DetalleComunicacion(
        id: json["id"],
        emisor: json["emisor"],
        asunto: json["asunto"],
        tipo: json["tipo_comunicacion"],
        detalle: json["detalle"],
        comunicado: json["comunicado"],
        fechaComunicacion: DateTime.parse(json["fecha_comunicacion"]),
        prioridadComunicacion: json["prioridad_comunicacion"],
        visto: json["visto"],
        archivos: json["archivos"],
        idPersonaValidacion: json["idPersonaValidacion"] ??
            json["id_persona_validacion"], // Backend usa 'idPersonaValidacion'
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "emisor": emisor,
        "asunto": asunto,
        "tipo": tipo,
        "detalle": detalle,
        "comunicado": comunicado,
        "fecha_comunicacion": fechaComunicacion.toIso8601String(),
        "prioridad_comunicacion": prioridadComunicacion,
        "visto": visto,
        "archivos": archivos,
        "idPersonaValidacion": idPersonaValidacion,
      };
}

/// Detalle simplificado de destinatarios para comunicaciones del representante
class RepresentativeComunicacionDetalle {
  String? receptor; // Nombre del destinatario (docente/personal)
  bool? visto; // Si ya vio la comunicación
  DateTime? fechaVisto; // Cuándo la vio
  String? vistoPlataforma; // Desde dónde la vio (móvil, web)

  RepresentativeComunicacionDetalle({
    this.receptor,
    this.visto,
    this.fechaVisto,
    this.vistoPlataforma,
  });

  factory RepresentativeComunicacionDetalle.fromJson(
          Map<String, dynamic> json) =>
      RepresentativeComunicacionDetalle(
        receptor: json["receptor"],
        visto: json["visto"],
        fechaVisto: json["fechaVisto"] == null
            ? null
            : DateTime.tryParse(json["fechaVisto"]),
        vistoPlataforma: json["vistoPlataforma"],
      );
}

enum PrioridadComunicacion {
  normal,
  preocupante,
  urgente,
}

final prioridadComunicacionValues = EnumValues({
  "NORMAL": PrioridadComunicacion.normal,
  "PREOCUPANTE": PrioridadComunicacion.preocupante,
  "URGENTE": PrioridadComunicacion.urgente,
  // Variaciones comunes del backend
  "Normal": PrioridadComunicacion.normal,
  "Preocupante": PrioridadComunicacion.preocupante,
  "Urgente": PrioridadComunicacion.urgente,
  "normal": PrioridadComunicacion.normal,
  "preocupante": PrioridadComunicacion.preocupante,
  "urgente": PrioridadComunicacion.urgente,
});

// enum TipoComunicacion { comunicacionGeneral, calendarioDeActividades }

// final tipoComunicacionValues = EnumValues({
//   "Comunicación general": TipoComunicacion.comunicacionGeneral,
//   "Calendario de actividades": TipoComunicacion.calendarioDeActividades
// });
