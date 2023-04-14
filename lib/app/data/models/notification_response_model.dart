// To parse this JSON data, do
//
//     final notificationResponseModel = notificationResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:elize/app/data/models/collecting_response_model.dart';

NotificationResponseModel notificationResponseModelFromJson(String str) =>
    NotificationResponseModel.fromJson(json.decode(str));

String notificationResponseModelToJson(NotificationResponseModel data) =>
    json.encode(data.toJson());

class NotificationResponseModel {
  NotificationResponseModel({
    required this.id,
    required this.idpersonaEstudiante,
    required this.asunto,
    required this.contenido,
    required this.tipoComunicacion,
    required this.prioridadComunicacion,
    required this.comunicado,
    required this.fechaComunicacion,
    required this.tab,
  });

  int id;
  int idpersonaEstudiante;
  String asunto;
  String contenido;
  String tipoComunicacion;
  String prioridadComunicacion;
  String comunicado;
  DateTime fechaComunicacion;
  Tab tab;

  factory NotificationResponseModel.fromJson(Map<String, dynamic> json) =>
      NotificationResponseModel(
        id: json["id"],
        idpersonaEstudiante: json["idpersona_estudiante"],
        asunto: json["asunto"],
        contenido: json["contenido"],
        tipoComunicacion: json["tipo_comunicacion"],
        prioridadComunicacion: json["prioridad_comunicacion"],
        comunicado: json["comunicado"],
        fechaComunicacion: DateTime.parse(json["fecha_comunicacion"]),
        tab: tapValues.map[json["prioridad_comunicacion"]]!,
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "idpersona_estudiante": idpersonaEstudiante,
        "asunto": asunto,
        "contenido": contenido,
        "tipo_comunicacion": tipoComunicacion,
        "prioridad_comunicacion": prioridadComunicacion,
        "comunicado": comunicado,
        "fecha_comunicacion": fechaComunicacion.toIso8601String(),
        "tab": tapValues.reverse[tab],
      };
}

enum Tab { COLECTURIA, COMUNICACION, ACTIVIDAD, CALENDARIO }

final tapValues = EnumValues({
  "ver_comunicacion": Tab.COMUNICACION,
  "ver_colecturia": Tab.COLECTURIA,
  "ver_actividad": Tab.ACTIVIDAD,
  "ver_calendario": Tab.CALENDARIO
});
