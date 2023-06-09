// To parse this JSON data, do
//
//     final notificationResponseModel = notificationResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:elize/app/data/models/activitie_response_model.dart';
import 'package:elize/app/data/models/comunication_response_model.dart';

NotificationResponseModel notificationResponseModelFromJson(String str) =>
    NotificationResponseModel.fromJson(json.decode(str));

String notificationResponseModelToJson(NotificationResponseModel data) =>
    json.encode(data.toJson());

class NotificationResponseModel {
  NotificationResponseModel({
    required this.ok,
    required this.tab,
    required this.datos,
  });

  bool ok;
  Tab tab;
  Datos datos;

  factory NotificationResponseModel.fromJson(Map<String, dynamic> json) =>
      NotificationResponseModel(
        ok: json["ok"],
        tab: tapValues.map[json["tab"]]!,
        datos: Datos.fromJson(json["datos"]),
      );

  Map<String, dynamic> toJson() => {
        "ok": ok,
        "tab": tapValues.reverse[tab],
        "datos": datos.toJson(),
      };
}

class Datos {
  Datos({
    required this.id,
    required this.idpersonaEstudiante,
    required this.asunto,
    required this.contenido,
    required this.tipoComunicacion,
    required this.prioridadComunicacion,
    required this.comunicado,
    required this.fechaComunicacion,
    required this.tab,
    required this.archivos,
  });

  int id;
  int idpersonaEstudiante;
  String asunto;
  String contenido;
  String tipoComunicacion;
  PrioridadComunicacion prioridadComunicacion;
  String comunicado;
  DateTime fechaComunicacion;
  Tab tab;
  List<MyFiles> archivos;

  factory Datos.fromJson(Map<String, dynamic> json) => Datos(
        id: json["id"],
        idpersonaEstudiante: json["idpersona_estudiante"],
        asunto: json["asunto"],
        contenido: json["contenido"],
        tipoComunicacion: json["tipo_comunicacion"],
        prioridadComunicacion:
            prioridadComunicacionValues.map[json["prioridad_comunicacion"]]!,
        comunicado: json["comunicado"],
        fechaComunicacion: DateTime.parse(json["fecha_comunicacion"]),
        tab: tapValues.map[json["tab"]]!,
        archivos: json["archivo"] != null && json["archivo"].isNotEmpty
            ? List<MyFiles>.from(
                json["archivo"].map((x) => MyFiles.fromJson(x)))
            : [],
        // archivosUrl: json["archivosUrl"]!=null && json["archivosUrl"].isNotEmpty
        //     ? filesFromJson(json["archivosUrl"])
        //     : [],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "idpersona_estudiante": idpersonaEstudiante,
        "asunto": asunto,
        "contenido": contenido,
        "tipo_comunicacion": tipoComunicacion,
        "prioridad_comunicacion":
            prioridadComunicacionValues.reverse[prioridadComunicacion],
        "comunicado": comunicado,
        "fecha_comunicacion": fechaComunicacion.toIso8601String(),
        "tab": tapValues.reverse[tab],
        "archivo": archivos.isNotEmpty
            ? List<dynamic>.from(archivos.map((x) => x.toJson()))
            : [],
        // "archivosUrl": archivosUrl!=null && archivosUrl!.isNotEmpty
        //     ? List<dynamic>.from(archivosUrl!.map((x) => x.toJson()))
        //     : [],
      };
}

enum Tab { colecturia, comunicacion, actividad, calendario }

final tapValues = EnumValues({
  "ver_comunicacion": Tab.comunicacion,
  "ver_colecturia": Tab.colecturia,
  "ver_actividad": Tab.actividad,
  "ver_calendario": Tab.calendario
});
