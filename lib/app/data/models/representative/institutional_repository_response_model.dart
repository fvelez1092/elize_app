// To parse this JSON data, do
//
//     final institutionalRepositoryResponseModel = institutionalRepositoryResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:elize/app/data/models/representative/activitie_response_model.dart';

InstitutionalRepositoryResponseModel institutionalRepositoryResponseModelFromJson(String str) =>
    InstitutionalRepositoryResponseModel.fromJson(json.decode(str));

// String institutionalRepositoryResponseModelToJson(InstitutionalRepositoryResponseModel data) =>
//     json.encode(data.toJson());

class InstitutionalRepositoryResponseModel {
  bool ok;
  dynamic observacion;
  List<ResourceInstitutional>? datos;
  bool? verNotas;
  bool? exit;

  InstitutionalRepositoryResponseModel({
    required this.ok,
    this.observacion,
    this.datos,
    this.verNotas,
    this.exit,
  });

  factory InstitutionalRepositoryResponseModel.fromJson(Map<String, dynamic> json) =>
      InstitutionalRepositoryResponseModel(
        ok: json["ok"],
        observacion: json["observacion"],
        datos: json["datos"] == null
            ? []
            : List<ResourceInstitutional>.from(json["datos"]!.map((x) => ResourceInstitutional.fromJson(x))),
        verNotas: json["ver_notas"],
        exit: json["exit"],
      );

  // Map<String, dynamic> toJson() => {
  //     "ok": ok,
  //     "observacion": observacion,
  //     "datos": datos == null ? [] : List<dynamic>.from(datos!.map((x) => x.toJson())),
  //     "ver_notas": verNotas,
  // };
}

class ResourceInstitutional {
  int? id;
  String? nombre;
  String? descripcion;
  String? creado;
  MyFiles? archivo;

  ResourceInstitutional({
    this.id,
    this.nombre,
    this.descripcion,
    this.creado,
    this.archivo,
  });

  factory ResourceInstitutional.fromJson(Map<String, dynamic> json) => ResourceInstitutional(
        id: json["id"],
        nombre: json["nombre"],
        descripcion: json["descripcion"],
        creado: json["creado"],
        archivo: json["archivo"] == null ? null : MyFiles.fromJson(json["archivo"]),
      );

  // Map<String, dynamic> toJson() => {
  //       "id": id,
  //       "nombre": nombre,
  //       "descripcion": descripcion,
  //       "creado": creado,
  //     };
}
