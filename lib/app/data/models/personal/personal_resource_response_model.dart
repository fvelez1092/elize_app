// To parse this JSON data, do
//
//     final personalResourceResponseModel = personalResourceResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:elize/app/data/models/representative/activitie_response_model.dart';

PersonalResourceResponseModel personalResourceResponseModelFromJson(String str) =>
    PersonalResourceResponseModel.fromJson(json.decode(str));

// String personalResourceResponseModelToJson(PersonalResourceResponseModel data) => json.encode(data.toJson());

class PersonalResourceResponseModel {
  bool? ok;
  dynamic observacion;
  List<PersonalResource>? datos;
  bool? verNotas;
  bool? exit;

  PersonalResourceResponseModel({
    this.ok,
    this.observacion,
    this.datos,
    this.verNotas,
    this.exit,
  });

  factory PersonalResourceResponseModel.fromJson(Map<String, dynamic> json) => PersonalResourceResponseModel(
        ok: json["ok"],
        observacion: json["observacion"],
        datos: json["datos"] == null
            ? []
            : List<PersonalResource>.from(json["datos"]!.map((x) => PersonalResource.fromJson(x))),
        verNotas: json["ver_notas"],
        exit: json["exit"],
      );

  // Map<String, dynamic> toJson() => {
  //       "ok": ok,
  //       "observacion": observacion,
  //       "datos": datos == null ? [] : List<dynamic>.from(datos!.map((x) => x.toJson())),
  //       "ver_notas": verNotas,
  //     };
}

class PersonalResource {
  int? id;
  int? periodo;
  int? idclase;
  String? clase;
  int? idparcial;
  String? parcial;
  String? nombre;
  String? detalles;
  List<MyFiles>? archivos;
  DateTime? fechaCreacion;
  dynamic fechaActualizacion;
  String? creado;
  dynamic modificado;
  bool? estado;

  PersonalResource({
    this.id,
    this.periodo,
    this.idclase,
    this.clase,
    this.idparcial,
    this.parcial,
    this.nombre,
    this.detalles,
    this.archivos,
    this.fechaCreacion,
    this.fechaActualizacion,
    this.creado,
    this.modificado,
    this.estado,
  });

  factory PersonalResource.fromJson(Map<String, dynamic> json) => PersonalResource(
        id: json["id"],
        periodo: json["periodo"],
        idclase: json["idclase"],
        clase: json["clase"],
        idparcial: json["idparcial"],
        parcial: json["parcial"],
        nombre: json["nombre"],
        detalles: json["detalles"],
        archivos:
            json["archivos"] == null ? null : List<MyFiles>.from(json["archivos"].map((x) => MyFiles.fromJson(x))),
        fechaCreacion: json["fecha_creacion"] == null ? null : DateTime.parse(json["fecha_creacion"]),
        fechaActualizacion: json["fecha_actualizacion"],
        creado: json["creado"],
        modificado: json["modificado"],
        estado: json["estado"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "periodo": periodo,
        "idclase": idclase,
        "clase": clase,
        "idparcial": idparcial,
        "parcial": parcial,
        "nombre": nombre,
        "detalles": detalles,
        "archivos": archivos == null ? null : List<dynamic>.from(archivos!.map((x) => x.toJson())),
        "fecha_creacion": fechaCreacion?.toIso8601String(),
        "fecha_actualizacion": fechaActualizacion,
        "creado": creado,
        "modificado": modificado,
        "estado": estado,
      };
}
