// To parse this JSON data, do
//
//     final comunicationDontReadResponse = comunicationDontReadResponseFromJson(jsonString);

import 'dart:convert';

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
        datos: List<Comunication>.from(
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
    required this.tipoComunicacion,
    required this.detalle,
    required this.comunicado,
    required this.fechaComunicacion,
    required this.prioridadComunicacion,
    required this.visto,
    required this.archivos,
  });

  int id;
  String asunto;
  TipoComunicacion tipoComunicacion;
  String detalle;
  String comunicado;
  DateTime fechaComunicacion;
  PrioridadComunicacion prioridadComunicacion;
  bool visto;
  bool archivos;

  factory Comunication.fromJson(Map<String, dynamic> json) => Comunication(
        id: json["id"],
        asunto: json["asunto"],
        tipoComunicacion:
            tipoComunicacionValues.map[json["tipo_comunicacion"]]!,
        detalle: json["detalle"],
        comunicado: json["comunicado"],
        fechaComunicacion: DateTime.parse(json["fecha_comunicacion"]),
        prioridadComunicacion:
            prioridadComunicacionValues.map[json["prioridad_comunicacion"]]!,
        visto: json["visto"],
        archivos: json["archivos"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "asunto": asunto,
        "tipo_comunicacion": tipoComunicacionValues.reverse[tipoComunicacion],
        "detalle": detalle,
        "comunicado": comunicado,
        "fecha_comunicacion": fechaComunicacion.toIso8601String(),
        "prioridad_comunicacion":
            prioridadComunicacionValues.reverse[prioridadComunicacion],
        "visto": visto,
        "archivos": archivos,
      };
}

enum PrioridadComunicacion { NORMAL, PREOCUPANTE, URGENTE, }

final prioridadComunicacionValues =
    EnumValues({"NORMAL": PrioridadComunicacion.NORMAL,
    "PREOCUPANTE": PrioridadComunicacion.PREOCUPANTE,
    "URGENTE": PrioridadComunicacion.URGENTE,
    });

enum TipoComunicacion { COMUNICACION_GENERAL, CALENDARIO_DE_ACTIVIDADES }

final tipoComunicacionValues = EnumValues({
  "Comunicación general": TipoComunicacion.COMUNICACION_GENERAL,
  "Calendario de actividades": TipoComunicacion.CALENDARIO_DE_ACTIVIDADES
});

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
