// To parse this JSON data, do
//
//     final comunicationDontReadResponse = comunicationDontReadResponseFromJson(jsonString);

import 'dart:convert';

import 'package:elize/app/data/models/representative/activitie_response_model.dart';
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
  });

  bool ok;
  bool? exit;
  dynamic observacion;
  List<Comunication>? datos;
  bool verNotas;

  factory ComunicationResponse.fromJson(Map<String, dynamic> json) =>
      ComunicationResponse(
        ok: json["ok"],
        exit: json["exit"],
        observacion: json["observacion"],
        datos: json["datos"] == null
            ? []
            : List<Comunication>.from(
                json["datos"].map((x) => Comunication.fromJson(x))),
        verNotas: json["ver_notas"] ?? false,
      );
}

class Comunication {
  Comunication(
      { this.id,
       this.asunto,
      this.emisor,
       this.tipoComunicacion,
      this.detalle,
      //  this.comunicado,
       this.fechaComunicacion,
      //  this.comunicado2,
       this.prioridadComunicacion,
       this.visto,
       this.archivos,
       this.respuesta,
      this.idEmisor,
       this.respuestas});

  int? id;
  int? idEmisor;
  String? asunto;
  String? emisor;
  String? tipoComunicacion;
  String? detalle;
  // String comunicado;
  DateTime? fechaComunicacion;
  // DateTime? comunicado2;
  PrioridadComunicacion? prioridadComunicacion;
  bool? visto;
  dynamic archivos;
  bool? respuesta;
  List<Respuesta>? respuestas;

  factory Comunication.fromJson(Map<String, dynamic> json) => Comunication(
      id:json["id"]==null?null: json["id"] is int ? json["id"] : int.parse(json["id"]),
      idEmisor: json["idemisor"],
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
      prioridadComunicacion:json["prioridad_comunicacion"]!=null?
          prioridadComunicacionValues.map[json["prioridad_comunicacion"]]!:null,
      visto: json["visto"] ?? false,
      archivos:
      
      json["archivos"]==null?null:
       json["archivos"] is bool
          ? json["archivos"]
          : List<MyFiles>.from(
              json["archivos"].map((x) => MyFiles.fromJson(x))),
      respuesta: json["respuesta"] ?? false,
      respuestas: json["respuestas"] != null
          ? List<Respuesta>.from(
              json["respuestas"].map((x) => Respuesta.fromJson(x)))
          : []);

  // Map<String, dynamic> toJson() => {
  //       "id": id,
  //       "asunto": asunto,
  //       "emisor": emisor,
  //       "tipo_comunicacion": tipoComunicacion,
  //       "detalle": detalle,
  //       // "comunicado": comunicado,
  //       "fecha_comunicacion": fechaComunicacion?.toIso8601String(),
  //       // "comunicado2":
  //       //     comunicado2 == null ? null : comunicado2!.toIso8601String(),
  //       "prioridad_comunicacion": prioridadComunicacionValues.reverse[prioridadComunicacion],
  //       "visto": visto,
  //       "archivos": List<dynamic>.from(archivos.map((x) => x.toJson())),
  //     };
}

class Respuesta {
  int? id;
  String? comentario;
  DateTime? fechaCreacion;
  bool? respuestaDocente;
  String? nombres;
  MyFiles? foto;
  String? curso;
  List<Respuesta>? subRespuestas;
  int? idPersonaEstudiante;
  int? idPersonaRepresentante;

  Respuesta({
    this.id,
    this.comentario,
    this.fechaCreacion,
    this.respuestaDocente,
    this.nombres,
    this.foto,
    this.curso,
    this.subRespuestas,
    this.idPersonaEstudiante,
    this.idPersonaRepresentante,
  });

  factory Respuesta.fromJson(Map<String, dynamic> json) => Respuesta(
        fechaCreacion: json["fechaCreacion"] == null
            ? null
            : DateTime.parse(json["fechaCreacion"]),
        
        id: json["id"],
        comentario: json["comentario"],
        respuestaDocente: json["respuestaDocente"],
        curso: json["curso"],
        nombres: json["nombres"],
        foto: json["foto"] != null ? MyFiles.fromJson(json["foto"]) : null,
        subRespuestas: json["subRespuestas"] != null
            ? List<Respuesta>.from(
                json["subRespuestas"].map((x) => Respuesta.fromJson(x)))
            : [],
        idPersonaEstudiante: json["idPersonaEstudiante"],
        idPersonaRepresentante: json["idPersonaRepresentante"],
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

