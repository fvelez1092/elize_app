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
    this.idRepresentante,
    this.idpersona,
    this.idRol,
    required this.idAccessType,
    required this.comunicacionBidireccional,
    required this.datos,
  });

  bool ok;
  Tab tab;
  int? idpersonaEstudiante;
  int? idRepresentante;
  int? idpersona;
  int? idRol;
  int idAccessType;
  bool comunicacionBidireccional;
  dynamic datos;

  factory NotificationResponseModel.fromJson(Map<String, dynamic> json) =>
      NotificationResponseModel(
        ok: json["ok"],
        tab: tapValues.map[json["tab"]]!,
        // FIX: Conversión segura de String a int
        idpersonaEstudiante: NotificationResponseModel._parseToInt(json["idPersonaEstudiante"]) 
                          ?? NotificationResponseModel._parseToInt(json["idpersona_estudiante"]),
        idRepresentante: NotificationResponseModel._parseToInt(json["idpersona_representante"]) 
                          ?? NotificationResponseModel._parseToInt(json["idPersonaRepresentante"]),
        idpersona: NotificationResponseModel._parseToInt(json["idpersona"]),
        idRol: NotificationResponseModel._parseToInt(json["idrol"]),
        idAccessType: NotificationResponseModel._parseToInt(json["idTipoAcceso"]) ?? 0, // Requerido, usar 0 como default
        comunicacionBidireccional: json["comunicacionBidireccional"] ?? false,
        datos: tapValues.map[json["tab"]]! == Tab.comunicacion
            ? json["idPersonaEstudiante"] != null
                ? PersonalComunication.fromJson(json["datos"])
                : Comunication.fromJson(json["datos"]) // Aquí hice un cambio
            : Datos.fromJson(json["datos"]),
      );

  /// Convierte de forma segura un valor dinámico a int
  /// 
  /// [value] El valor a convertir (puede ser String, int, o null)
  /// 
  /// Returns: int? - El valor convertido o null si no se puede convertir
  static int? _parseToInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    if (value is String) {
      return int.tryParse(value);
    }
    return null;
  }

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
