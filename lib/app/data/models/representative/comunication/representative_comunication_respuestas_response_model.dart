// To parse this JSON data, do
//
//     final comunicationDontReadResponse = comunicationDontReadResponseFromJson(jsonString);

import 'dart:convert';

import 'package:elize/app/data/models/representative/activitie_response_model.dart';

ComunicationRespuestasResponseModel comunicationDontReadResponseFromJson(
        String str) =>
    ComunicationRespuestasResponseModel.fromJson(json.decode(str));

class ComunicationRespuestasResponseModel {
  ComunicationRespuestasResponseModel({
    required this.ok,
    required this.exit,
    required this.observacion,
    required this.datos,
    required this.verNotas,
  });

  bool ok;
  bool? exit;
  dynamic observacion;
  List<Respuesta> datos;
  bool verNotas;

  factory ComunicationRespuestasResponseModel.fromJson(
          Map<String, dynamic> json) =>
      ComunicationRespuestasResponseModel(
        ok: json["ok"],
        exit: json["exit"],
        observacion: json["observacion"],
        datos: json["datos"] == null
            ? []
            : List<Respuesta>.from(
                json["datos"].map((x) => Respuesta.fromJson(x))),
        verNotas: json["ver_notas"] ?? false,
      );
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
  bool? visto;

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
    this.visto,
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
        visto: json["visto"] ?? false,
      );
}
