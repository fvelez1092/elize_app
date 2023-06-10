// To parse this JSON data, do
//
//     final versionResponseModel = versionResponseModelFromJson(jsonString);

import 'dart:convert';

class VerionResponseModel {
  bool ok;
  bool? exit;
  dynamic observacion;
  List<Version>? datos;
  bool verNotas;

  VerionResponseModel({
    required this.ok,
    this.exit,
    this.observacion,
    this.datos,
    required this.verNotas,
  });

  factory VerionResponseModel.fromJson(Map<String, dynamic> json) =>
      VerionResponseModel(
        ok: json["ok"],
        exit: json["exit"],
        observacion: json["observacion"],
        datos: json["datos"] == null
            ? null
            : List<Version>.from(json["datos"].map((x) => Version.fromJson(x))),
        verNotas: json["ver_notas"] ?? false,
      );
}

class Version {
  int id;
  int idcategoriaCambios;
  String categoriaCambios;
  String version;
  String descripcion;
  String observacion;
  DateTime fechaProduccion;
  String fechaProduccion2;
  String creado;
  String modificado;
  bool estado;

  Version({
    required this.id,
    required this.idcategoriaCambios,
    required this.categoriaCambios,
    required this.version,
    required this.descripcion,
    required this.observacion,
    required this.fechaProduccion,
    required this.fechaProduccion2,
    required this.creado,
    required this.modificado,
    required this.estado,
  });

  factory Version.fromJson(Map<String, dynamic> json) => Version(
        id: json["id"],
        idcategoriaCambios: json["idcategoria_cambios"],
        categoriaCambios: json["categoria_cambios"],
        version: json["version"],
        descripcion: json["descripcion"],
        observacion: json["observacion"],
        fechaProduccion: DateTime.parse(json["fecha_produccion"]),
        fechaProduccion2: json["fecha_produccion2"],
        creado: json["creado"],
        modificado: json["modificado"],
        estado: json["estado"],
      );
}
