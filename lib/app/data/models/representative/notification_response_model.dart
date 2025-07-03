// To parse this JSON data, do
//
//     final notificationResponseModel = notificationResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:elize/app/data/models/personal/comunication/personal_comunication_response_model.dart';
import 'package:elize/app/data/models/representative/activitie_response_model.dart';
import 'package:elize/app/data/models/representative/comunication/representative_comunication_response_model.dart';
import 'package:elize/app/modules/utils/utils.dart';

NotificationResponseModel notificationResponseModelFromJson(String str) =>
    NotificationResponseModel.fromJson(json.decode(str));

// String notificationResponseModelToJson(NotificationResponseModel data) => json.encode(data.toJson());

class NotificationResponseModel {
  NotificationResponseModel({
    required this.ok,
    required this.tab,
    this.idpersonaEstudiante,
    this.idpersona,
    this.idRol,
    required this.idAccessType,
    required this.comunicacionBidireccional,
    required this.datos,
  });

  bool ok;
  Tab tab;
  int? idpersonaEstudiante;
  int? idpersona;
  int? idRol;
  int idAccessType;
  bool comunicacionBidireccional;
  dynamic datos;

  factory NotificationResponseModel.fromJson(Map<String, dynamic> json) =>
      NotificationResponseModel(
        ok: json["ok"],
        tab: tapValues.map[json["tab"]]!,
        idpersonaEstudiante: json["idpersona_estudiante"],
        idpersona: json["idpersona"],
        idRol: json["idrol"],
        idAccessType: json["idTipoAcceso"],
        comunicacionBidireccional: json["comunicacionBidireccional"] ?? false,
        datos: tapValues.map[json["tab"]]! == Tab.comunicacion
            ? json["idpersona_estudiante"] != null
                ? Comunication.fromJson(json["datos"])
                : PersonalComunication.fromJson(json["datos"])
            : Datos.fromJson(json["datos"]),
      );

  // Map<String, dynamic> toJson() => {
  //       "ok": ok,
  //       "tab": tapValues.reverse[tab],
  //       "idpersona_estudiante": idpersonaEstudiante,
  //       "id_tipo_acceso": idAccessType,
  //       "datos": datos.toJson(),
  //     };
}

class Datos {
  Datos({
    required this.id,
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
        asunto: json["asunto"],
        contenido: json["contenido"],
        tipoComunicacion: json["tipo_comunicacion"],
        prioridadComunicacion:
            prioridadComunicacionValues.map[json["prioridad_comunicacion"]]!,
        comunicado: json["comunicado"],
        fechaComunicacion: DateTime.parse(json["fecha_comunicacion"]),
        tab: tapValues.map[json["tab"]]!,
        archivos: json["archivos"] != null && json["archivos"].isNotEmpty
            ? List<MyFiles>.from(
                json["archivos"].map((x) => MyFiles.fromJson(x)))
            : [],
        // archivosUrl: json["archivosUrl"]!=null && json["archivosUrl"].isNotEmpty
        //     ? filesFromJson(json["archivosUrl"])
        //     : [],
      );
}

enum Tab { colecturia, comunicacion, actividad, calendario }

final tapValues = EnumValues({
  "ver_comunicacion": Tab.comunicacion,
  "ver_comunicacion_bidireccional": Tab.comunicacion,
  "ver_colecturia": Tab.colecturia,
  "ver_actividad": Tab.actividad,
  "ver_calendario": Tab.calendario
});
