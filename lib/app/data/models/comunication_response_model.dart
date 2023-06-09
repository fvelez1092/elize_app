// To parse this JSON data, do
//
//     final comunicationDontReadResponse = comunicationDontReadResponseFromJson(jsonString);

import 'dart:convert';

import 'package:elize/app/data/models/activitie_response_model.dart';

ComunicationResponse comunicationDontReadResponseFromJson(String str) =>
    ComunicationResponse.fromJson(json.decode(str));

String comunicationDontReadResponseToJson(ComunicationResponse data) =>
    json.encode(data.toJson());

class ComunicationResponse {
  ComunicationResponse({
    required this.ok,
    required this.observacion,
    required this.datos,
    required this.verNotas,
  });

  bool ok;
  dynamic observacion;
  List<Comunication> datos;
  bool verNotas;

  factory ComunicationResponse.fromJson(Map<String, dynamic> json) =>
      ComunicationResponse(
        ok: json["ok"],
        observacion: json["observacion"],
        datos: json["datos"] == null
            ? []
            : List<Comunication>.from(
                json["datos"].map((x) => Comunication.fromJson(x))),
        verNotas: json["ver_notas"],
      );

  Map<String, dynamic> toJson() => {
        "ok": ok,
        "observacion": observacion,
        "datos": List<dynamic>.from(datos.map((x) => x.toJson())),
        "ver_notas": verNotas,
      };
}

class Comunication {
  Comunication({
    required this.id,
    required this.asunto,
    this.emisor,
    required this.tipoComunicacion,
    this.detalle,
    // required this.comunicado,
    required this.fechaComunicacion,
    // required this.comunicado2,
    required this.prioridadComunicacion,
    required this.visto,
    required this.archivos,
  });

  int id;
  String asunto;
  String? emisor;
  String tipoComunicacion;
  String? detalle;
  // String comunicado;
  DateTime? fechaComunicacion;
  // DateTime? comunicado2;
  PrioridadComunicacion prioridadComunicacion;
  bool visto;
  dynamic archivos;

  factory Comunication.fromJson(Map<String, dynamic> json) => Comunication(
        id: json["id"] is int ? json["id"] : int.parse(json["id"]),
        asunto: json["asunto"],
        emisor: json["emisor"],
        tipoComunicacion: json["tipo_comunicacion"],
        detalle: json["detalle"],
        // comunicado: json["comunicado"],
        fechaComunicacion: json["fecha_comunicacion"] == null
            ? null
            : DateTime.parse(json["fecha_comunicacion"]),
        // comunicado2: json["comunicado2"] == null
        //     ? null
        //     : DateTime.parse(json["comunicado2"]),
        prioridadComunicacion:
            prioridadComunicacionValues.map[json["prioridad_comunicacion"]]!,
        visto: json["visto"] ?? false,
        archivos: json["archivos"] is bool
            ? json["archivos"]
            : List<MyFiles>.from(
                json["archivos"].map((x) => MyFiles.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "asunto": asunto,
        "emisor": emisor,
        "tipo_comunicacion": tipoComunicacion,
        "detalle": detalle,
        // "comunicado": comunicado,
        "fecha_comunicacion": fechaComunicacion == null
            ? null
            : fechaComunicacion!.toIso8601String(),
        // "comunicado2":
        //     comunicado2 == null ? null : comunicado2!.toIso8601String(),
        "prioridad_comunicacion":
            prioridadComunicacionValues.reverse[prioridadComunicacion],
        "visto": visto,
        "archivos": List<dynamic>.from(archivos.map((x) => x.toJson())),
      };
}

class DetalleComunicacion {
  DetalleComunicacion({
    required this.id,
    required this.emisor,
    required this.asunto,
    required this.tipoComunicacion,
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
  String tipoComunicacion;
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
        tipoComunicacion: json["tipo_comunicacion"],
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
        "tipo_comunicacion": tipoComunicacion,
        "detalle": detalle,
        "comunicado": comunicado,
        "fecha_comunicacion": fechaComunicacion.toIso8601String(),
        "prioridad_comunicacion": prioridadComunicacion,
        "visto": visto,
        "archivos": archivos,
      };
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
});

// enum TipoComunicacion { comunicacionGeneral, calendarioDeActividades }

// final tipoComunicacionValues = EnumValues({
//   "Comunicación general": TipoComunicacion.comunicacionGeneral,
//   "Calendario de actividades": TipoComunicacion.calendarioDeActividades
// });

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
