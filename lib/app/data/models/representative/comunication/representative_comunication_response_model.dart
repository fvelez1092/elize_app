// To parse this JSON data, do
//
//     final comunicationDontReadResponse = comunicationDontReadResponseFromJson(jsonString);

import 'dart:convert';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/representative/activitie_response_model.dart';
import 'package:elize/app/data/models/representative/comunication/representative_comunication_respuestas_response_model.dart';
import 'package:elize/app/modules/utils/utils.dart';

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
}

class Comunication {
  Comunication({
    this.id,
    this.idEmisor,
    this.asunto,
    this.emisor,
    this.tipo,
    this.detalle,
    this.prioridadComunicacion,
    this.visto,
    this.archivos,
    this.respuesta,
    this.respuestas,
    this.enviarRespuesta,
    this.fechaCaducidad,
    this.fechaComunicacion,
    // Campos esenciales para etiquetas
    this.categoria,
    this.idcategoria,
    this.borrador,
    this.programado,
    this.favorito,
    this.importante,
    this.papelera,
    // Campos esenciales para destinatarios y estado de visto
    this.totalReceptores,
    this.totalVistos,
    this.totalNoVistos,
    this.nombreReceptor,
    this.idprioridad,
    // Solo si vienen del mismo endpoint
    this.comunicacionesDetalle,
  });

  int? id;
  int? idEmisor;
  String? asunto;
  String? emisor;
  String? tipo;
  String? detalle;
  DateTime? fechaComunicacion;
  PrioridadComunicacion? prioridadComunicacion;
  bool? visto;
  dynamic archivos;
  bool? respuesta;
  List<Respuesta>? respuestas;
  bool? enviarRespuesta;
  DateTime? fechaCaducidad;

  // Campos esenciales para etiquetas
  String? categoria; // "Enviado", "Recibido", etc.
  int? idcategoria; // 1 = recibido, 2 = enviado, etc.
  bool? borrador; // Si está en borrador
  bool? programado; // Si está programado
  bool? favorito; // Si está marcado como favorito
  bool? importante; // Si está marcado como importante
  bool? papelera; // Si está en papelera

  // Campos esenciales para destinatarios y estado de visto
  int? totalReceptores; // Total de personas que recibieron
  int? totalVistos; // Cuántos ya lo vieron
  int? totalNoVistos; // Cuántos no lo han visto
  String? nombreReceptor; // Nombre del receptor (para individuales)
  int? idprioridad; // ID de prioridad (1=normal, 2=preocupante, 3=urgente)

  // Lista de destinatarios con estado de visto (solo si viene del mismo endpoint)
  List<RepresentativeComunicacionDetalle>? comunicacionesDetalle;

  /// Determina si esta comunicación fue enviada por el representante actual
  /// Estrategia: Comparar idEmisor con el ID del representante actual
  bool get isEnviado {
    final currentRepresentativeId = GlobalMemory.to.haveIdRepresentative();
    if (currentRepresentativeId != null && idEmisor != null) {
      return idEmisor == currentRepresentativeId;
    }

    // Fallback: Si no hay ID disponible, usar lógica heurística
    // Los mensajes con respuesta=false generalmente son enviados
    // porque no se puede responder a mensajes propios
    return respuesta == false;
  }

  /// Determina si esta comunicación fue recibida por el representante
  bool get isRecibido {
    return !isEnviado;
  }

  /// Obtiene la categoría calculada basada en si es enviado o recibido
  String get categoriaCalculada {
    return isEnviado ? "Enviado" : "Recibido";
  }

  /// Obtiene el ID de categoría calculado
  int get idcategoriaCalculada {
    return isEnviado ? 2 : 1; // 1 = recibido, 2 = enviado
  }

  factory Comunication.fromJson(Map<String, dynamic> json) => Comunication(
        id: json["id"] == null
            ? null
            : json["id"] is int
                ? json["id"]
                : int.parse(json["id"]),
        idEmisor: json["idemisor"],
        asunto: json["asunto"],
        emisor: json["emisor"],
        tipo: json["tipo_comunicacion"],
        detalle: json["detalle"],
        fechaComunicacion: json["fecha_comunicacion"] == null
            ? null
            : DateTime.parse(json["fecha_comunicacion"]),
        prioridadComunicacion: json["prioridad_comunicacion"] != null
            ? prioridadComunicacionValues.map[json["prioridad_comunicacion"]]
            : null,
        visto: json["visto"] ?? false,
        archivos: json["archivos"] == null
            ? null
            : json["archivos"] is bool
                ? json["archivos"]
                : List<MyFiles>.from(
                    json["archivos"].map((x) => MyFiles.fromJson(x))),
        respuesta: json["respuesta"] ?? false,
        respuestas: json["respuestas"] != null
            ? List<Respuesta>.from(
                json["respuestas"].map((x) => Respuesta.fromJson(x)))
            : [],
        enviarRespuesta: json["enviarRespuesta"],
        fechaCaducidad: json["fechaCaducidad"] != null
            ? DateTime.tryParse(json["fechaCaducidad"])
            : null,
        // Campos esenciales para etiquetas
        categoria: json["categoria"],
        idcategoria: json["idcategoria"] ?? json["idCategoria"],
        borrador: json["borrador"],
        programado: json["programado"],
        favorito: json["favorito"],
        importante: json["importante"],
        papelera: json["papelera"],
        // Campos esenciales para destinatarios
        totalReceptores: json["totalReceptores"],
        totalVistos: json["totalVistos"],
        totalNoVistos: json["totalNoVistos"],
        nombreReceptor: json["nombreReceptor"],
        idprioridad: json["idprioridad"] ?? json["idPrioridad"],
        // Lista de destinatarios (solo si viene del mismo endpoint)
        comunicacionesDetalle: json["comunicaciones_detalle"] == null
            ? null
            : List<RepresentativeComunicacionDetalle>.from(
                json["comunicaciones_detalle"]!
                    .map((x) => RepresentativeComunicacionDetalle.fromJson(x))),
      );
}

class DetalleComunicacion {
  DetalleComunicacion({
    required this.id,
    required this.emisor,
    required this.asunto,
    required this.tipo,
    required this.detalle,
    required this.comunicado,
    required this.fechaComunicacion,
    required this.prioridadComunicacion,
    required this.visto,
    required this.archivos,
  });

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
