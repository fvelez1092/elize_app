// To parse this JSON data, do
//
//     final comunicationDontReadResponse = comunicationDontReadResponseFromJson(jsonString);

import 'dart:convert';

import 'package:elize/app/data/models/representative/activitie_response_model.dart';
import 'package:elize/app/modules/utils/utils.dart';

StudentComunicationResponse comunicationDontReadResponseFromJson(String str) =>
    StudentComunicationResponse.fromJson(json.decode(str));

class StudentComunicationResponse {
  bool ok;
  bool? exit;
  dynamic observacion;
  List<StudentComunication>? datos;
  bool verNotas;
  bool? showButtonCreateComunication;

  StudentComunicationResponse({
    required this.ok,
    required this.exit,
    required this.observacion,
    required this.datos,
    required this.verNotas,
    required this.showButtonCreateComunication,
  });

  factory StudentComunicationResponse.fromJson(Map<String, dynamic> json) =>
      StudentComunicationResponse(
        ok: json["ok"],
        exit: json["exit"],
        observacion: json["observacion"],
        datos: json["datos"] == null
            ? []
            : List<StudentComunication>.from(
                json["datos"].map((x) => StudentComunication.fromJson(x)),
              ),
        verNotas: json["ver_notas"] ?? false,
        showButtonCreateComunication: json["show_button_create_comunication"],
      );
}

class StudentComunication {
  StudentComunication({
    this.id,
    this.asunto,
    this.emisor,
    this.tipoComunicacion,
    this.detalle,
    this.fechaComunicacion,
    this.prioridadComunicacion,
    this.visto,
    this.archivos,
    this.respuesta,
    this.idEmisor,
    this.enviarRespuesta,
    this.fechaCaducidad,
  });

  int? id;
  int? idEmisor;
  String? asunto;
  String? emisor;
  String? tipoComunicacion;
  String? detalle;
  DateTime? fechaComunicacion;
  PrioridadComunicacion? prioridadComunicacion;
  bool? visto;
  dynamic archivos;
  bool? respuesta;
  bool? enviarRespuesta;
  DateTime? fechaCaducidad;

  factory StudentComunication.fromJson(Map<String, dynamic> json) =>
      StudentComunication(
        id: json["id"] == null
            ? null
            : json["id"] is int
            ? json["id"]
            : int.parse(json["id"]),
        idEmisor: json["idemisor"],
        asunto: json["asunto"],
        emisor: json["emisor"],
        tipoComunicacion: json["tipo_comunicacion"],
        detalle: json["detalle"],
        fechaComunicacion: json["fecha_comunicacion"] == null
            ? null
            : DateTime.parse(json["fecha_comunicacion"]),
        prioridadComunicacion: json["prioridad_comunicacion"] != null
            ? prioridadComunicacionValues.map[json["prioridad_comunicacion"]]!
            : null,
        visto: json["visto"] ?? false,
        archivos: json["archivos"] == null
            ? null
            : json["archivos"] is bool
            ? json["archivos"]
            : List<MyFiles>.from(
                json["archivos"].map((x) => MyFiles.fromJson(x)),
              ),
        respuesta: json["respuesta"] ?? false,
        enviarRespuesta: json["enviarRespuesta"],
        fechaCaducidad: json["fechaCaducidad"] != null
            ? DateTime.tryParse(json["fechaCaducidad"])
            : null,
      );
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

enum PrioridadComunicacion { normal, preocupante, urgente }

final prioridadComunicacionValues = EnumValues({
  "NORMAL": PrioridadComunicacion.normal,
  "PREOCUPANTE": PrioridadComunicacion.preocupante,
  "URGENTE": PrioridadComunicacion.urgente,
});
