// To parse this JSON data, do
//
//     final activitiePendingResponseModel = activitiePendingResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:elize/app/data/models/activitie_response_model.dart';

ActivitiePendingResponseModel activitiePendingResponseModelFromJson(
        String str) =>
    ActivitiePendingResponseModel.fromJson(json.decode(str));

// String activitiePendingResponseModelToJson(ActivitiePendingResponseModel data) => json.encode(data.toJson());

class ActivitiePendingResponseModel {
  ActivitiePendingResponseModel({
    required this.ok,
    this.exit,
    required this.observacion,
    required this.datos,
    required this.verNotas,
  });

  bool ok;
  bool? exit;
  dynamic observacion;
  List<Activitie>? datos;
  bool verNotas;

  factory ActivitiePendingResponseModel.fromJson(Map<String, dynamic> json) =>
      ActivitiePendingResponseModel(
        ok: json["ok"],
        exit: json["exit"],
        observacion: json["observacion"],
        datos: json["ok"] == true
            ? List<Activitie>.from(
                json["datos"].map((x) => Activitie.fromJson(x)))
            : null,
        verNotas: json["ver_notas"]??false,
      );

}

class ActivitiesPending {
  ActivitiesPending({
    required this.idactividad,
    required this.idclase,
    required this.clase,
    required this.color,
    required this.nombre,
    required this.alias,
    required this.parametroCalificacion,
    required this.idparcial,
  });

  int idactividad;
  int idclase;
  String clase;
  String color;
  String nombre;
  String alias;
  String parametroCalificacion;
  int idparcial;

  factory ActivitiesPending.fromJson(Map<String, dynamic> json) =>
      ActivitiesPending(
        idactividad: json["idactividad"],
        idclase: json["idclase"],
        clase: json["clase"],
        color: json["color"],
        nombre: json["nombre"],
        alias: json["alias"],
        parametroCalificacion: json["parametro_calificacion"],
        idparcial: json["idparcial"],
      );

  Map<String, dynamic> toJson() => {
        "idactividad": idactividad,
        "idclase": idclase,
        "clase": clase,
        "color": color,
        "nombre": nombre,
        "alias": alias,
        "parametro_calificacion": parametroCalificacion,
        "idparcial": idparcial,
      };
}
