// To parse this JSON data, do
//
//     final justificationResponseModel = justificationResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:elize/app/data/models/representative/activitie_response_model.dart';

JustificationResponseModel justificationResponseModelFromJson(String str) =>
    JustificationResponseModel.fromJson(json.decode(str));

// String justificationResponseModelToJson(JustificationResponseModel data) => json.encode(data.toJson());

class JustificationResponseModel {
  bool ok;
  bool? exit;
  dynamic observacion;
  List<Justification>? datos;
  bool? verNotas;

  JustificationResponseModel({
    required this.ok,
    required this.exit,
    required this.observacion,
    required this.datos,
    required this.verNotas,
  });

  factory JustificationResponseModel.fromJson(Map<String, dynamic> json) => JustificationResponseModel(
        ok: json["ok"],
        exit: json["exit"],
        observacion: json["observacion"],
        datos: json["datos"] == null
            ? null
            : List<Justification>.from(json["datos"].map((x) => Justification.fromJson(x))),
        verNotas: json["ver_notas"],
      );
}

class Justification {
  int id;
  int idestadojustificacion;
  String estadojustificacion;
  String parcial;
  List<Clase> clases;
  DateTime fechainicio;
  List<MyFiles> archivo;
  String descripcion;
  String creado;
  int idtipojustificacion;
  DateTime? fechaRevision;
  DateTime fechaCreacion;
  String? observaciones;

  Justification({
    required this.id,
    required this.idestadojustificacion,
    required this.estadojustificacion,
    required this.parcial,
    required this.clases,
    required this.fechainicio,
    required this.archivo,
    required this.descripcion,
    required this.creado,
    required this.idtipojustificacion,
    this.fechaRevision,
    required this.fechaCreacion,
    this.observaciones,
  });

  factory Justification.fromJson(Map<String, dynamic> json) => Justification(
        id: json["id"],
        idestadojustificacion: json["idestadojustificacion"],
        estadojustificacion: json["estadojustificacion"],
        parcial: json["parcial"],
        clases: List<Clase>.from(json["clases"].map((x) => Clase.fromJson(x))),
        fechainicio: DateTime.parse(json["fechainicio"]),
        archivo: json["archivo"] != null && json["archivo"].isNotEmpty
            ? List<MyFiles>.from(json["archivo"].map((x) => MyFiles.fromJson(x)))
            : [],
        descripcion: json["descripcion"] ?? "Sin descripción",
        creado: json["creado"],
        idtipojustificacion: json["idtipojustificacion"],
        fechaRevision: json["fecha_revision"] != null ? DateTime.parse(json["fecha_revision"]) : null,
        fechaCreacion: DateTime.parse(json["fecha_creacion"]),
        observaciones: json["observaciones"],
      );

}

class Clase {
  String id;
  String asignatura;

  Clase({
    required this.id,
    required this.asignatura,
  });

  factory Clase.fromJson(Map<String, dynamic> json) => Clase(
        id: json["id"],
        asignatura: json["asignatura"],
      );

}

class Foto {
  String nombre;
  String nuevoNombre;
  String thumbnail;
  String path;

  Foto({
    required this.nombre,
    required this.nuevoNombre,
    required this.thumbnail,
    required this.path,
  });

  factory Foto.fromJson(Map<String, dynamic> json) => Foto(
        nombre: json["nombre"],
        nuevoNombre: json["nuevo_nombre"],
        thumbnail: json["thumbnail"],
        path: json["path"],
      );
}
