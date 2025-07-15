// To parse this JSON data, do
//
//     final qualificationResponseModel = qualificationResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:elize/app/data/models/representative/activitie_response_model.dart';

QualificationResponseModel qualificationResponseModelFromJson(String str) =>
    QualificationResponseModel.fromJson(json.decode(str));

// String qualificationResponseModelToJson(QualificationResponseModel data) => json.encode(data.toJson());

class QualificationResponseModel {
  bool? ok;
  dynamic observacion;
  QualificationData? datos;
  bool? verNotas;

  QualificationResponseModel({
    this.ok,
    this.observacion,
    this.datos,
    this.verNotas,
  });

  factory QualificationResponseModel.fromJson(Map<String, dynamic> json) =>
      QualificationResponseModel(
        ok: json["ok"],
        observacion: json["observacion"],
        datos: json["datos"] == null
            ? null
            : QualificationData.fromJson(json["datos"]),
        verNotas: json["ver_notas"],
      );

  Map<String, dynamic> toJson() => {
        "ok": ok,
        "observacion": observacion,
        "datos": datos?.toJson(),
        "ver_notas": verNotas,
      };
}

class QualificationData {
  List<Estudiante>? estudiantes;
  String? notaMinima;
  String? notaMaxima;
  Totales? totales;
  int? decimals;

  QualificationData({
    this.estudiantes,
    this.notaMinima,
    this.notaMaxima,
    this.totales,
    this.decimals,
  });

  factory QualificationData.fromJson(Map<String, dynamic> json) =>
      QualificationData(
        estudiantes: json["estudiantes"] == null
            ? []
            : List<Estudiante>.from(
                json["estudiantes"]!.map((x) => Estudiante.fromJson(x))),
        notaMinima: json["notaMinima"],
        notaMaxima: json["notaMaxima"],
        totales:
            json["totales"] == null ? null : Totales.fromJson(json["totales"]),
        decimals: json["decimales"],
      );

  Map<String, dynamic> toJson() => {
        "estudiantes": estudiantes == null
            ? []
            : List<dynamic>.from(estudiantes!.map((x) => x.toJson())),
        "notaMinima": notaMinima,
        "notaMaxima": notaMaxima,
        "totales": totales?.toJson(),
      };
}

class Estudiante {
  int? idmatricula;
  String? estudiante;
  bool? comentarioIcono;
  dynamic comentario;
  bool? archivoIcono;
  List<MyFiles>? archivos;
  String? calificacion;
  String? observacion;
  MyFiles? image;
  bool? habilitarDeber;
  bool? habilitarPlazoExtendido;
  DateTime? fechaDeberExtendido;
  bool changeModal = false;
  bool entrego;

  Estudiante({
    this.idmatricula,
    this.estudiante,
    this.comentarioIcono,
    this.comentario,
    this.archivoIcono,
    this.archivos,
    this.calificacion,
    this.observacion,
    this.image,
    this.habilitarDeber,
    this.habilitarPlazoExtendido,
    this.fechaDeberExtendido,
    this.entrego = false,
  });

  Map<String, dynamic> toJson() => {
        "idMatricula": idmatricula,
        "estudiante": estudiante,
        "comentarioIcono": comentarioIcono,
        "comentario": comentario,
        "archivoIcono": archivoIcono,
        "archivo": archivos == null
            ? []
            : List<dynamic>.from(archivos!.map((x) => x.toJson())),
        "calificacion": calificacion,
        "observacion": observacion,
        "foto": image?.toJson(),
        "habilitarDeber": habilitarDeber,
        "habilitarPlazo": habilitarPlazoExtendido,
        "fechaExtendida": fechaDeberExtendido?.toIso8601String(),
        "entregado": entrego,
      };

  factory Estudiante.fromJson(Map<String, dynamic> jsonn) => Estudiante(
        idmatricula: jsonn["idMatricula"],
        estudiante: jsonn["estudiante"],
        image: jsonn["foto"] != null && jsonn["foto"]["nombre"] != null
            ? MyFiles.fromJson(jsonn["foto"])
            : null,
        comentarioIcono: jsonn["comentarioIcono"],
        comentario: jsonn["comentario"],
        archivoIcono: jsonn["archivoIcono"],
        archivos: jsonn["archivo"] == null
            ? []
            : List<MyFiles>.from(
                json.decode(jsonn["archivo"]).map((x) => MyFiles.fromJson(x))),
        calificacion: jsonn["calificacion"],
        // calificacion: "7.50",
        observacion: jsonn["observacion"],
        habilitarDeber: jsonn["habilitarDeber"],
        habilitarPlazoExtendido: jsonn["habilitarPlazo"],
        fechaDeberExtendido: jsonn["fechaExtendida"] == null
            ? null
            : DateTime.parse(jsonn["fechaExtendida"]),
        entrego: jsonn["entregado"] ?? false,
      );

  Map<String, dynamic> toNotas() => {
        "idMatricula": idmatricula,
        "nota": calificacion,
        "observacion": observacion,
        "habilitarDeber": habilitarDeber,
        "habilitarPlazo": habilitarPlazoExtendido,
        "fechaExtendida": fechaDeberExtendido?.toIso8601String(),
      };

  // Map<String, dynamic> toJson() => {
  //       "idmatricula": idmatricula,
  //       "estudiante": estudiante,
  //       "comentarioIcono": comentarioIcono,
  //       "comentario": comentario,
  //       "archivoIcono": archivoIcono,
  //       "archivo": archivo,
  //       "calificacion": calificacion,
  //       "observacion": observacion,
  //     };
}

class Totales {
  num promedio;
  int entregado;
  int calificado;

  Totales({
    this.promedio = 0.0,
    this.entregado = 0,
    this.calificado = 0,
  });

  factory Totales.fromJson(Map<String, dynamic> json) => Totales(
        promedio: json["promedio"],
        entregado: json["entregado"],
        calificado: json["calificado"],
      );

  Map<String, dynamic> toJson() => {
        "promedio": promedio,
        "entregado": entregado,
        "calificado": calificado,
      };
}
