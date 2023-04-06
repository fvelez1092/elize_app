// To parse this JSON data, do
//
//     final calendarResponseModel = calendarResponseModelFromJson(jsonString);

import 'dart:convert';

CalendarResponseModel calendarResponseModelFromJson(String str) =>
    CalendarResponseModel.fromJson(json.decode(str));

String calendarResponseModelToJson(CalendarResponseModel data) =>
    json.encode(data.toJson());

class CalendarResponseModel {
  CalendarResponseModel({
    required this.ok,
    this.observacion,
    required this.datos,
    required this.verNotas,
  });

  bool ok;
  dynamic observacion;
  List<Event> datos;
  bool verNotas;

  factory CalendarResponseModel.fromJson(Map<String, dynamic> json) =>
      CalendarResponseModel(
        ok: json["ok"],
        observacion: json["observacion"],
        datos:json["ok"]? List<Event>.from(json["datos"].map((x) => Event.fromJson(x))) : [],
        verNotas: json["ok"]? json["ver_notas"] : false,
      );

  Map<String, dynamic> toJson() => {
        "ok": ok,
        "observacion": observacion,
        "datos": List<dynamic>.from(datos.map((x) => x.toJson())),
        "ver_notas": verNotas,
      };
}

class Event {
  Event({
    required this.id,
    required this.nombre,
    required this.descripcion,
    required this.color,
    required this.fechaInicio,
    required this.fechaFin,
    required this.creado,
  });

  int id;
  String nombre;
  String descripcion;
  String color;
  DateTime fechaInicio;
  DateTime fechaFin;
  String creado;

  factory Event.fromJson(Map<String, dynamic> json) => Event(
        id: json["id"],
        nombre: json["nombre"],
        descripcion: json["descripcion"],
        color: json["color"],
        fechaInicio: DateTime.parse(json["fecha_inicio"]),
        fechaFin: DateTime.parse(json["fecha_fin"]),
        creado: json["creado"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "nombre": nombre,
        "descripcion": descripcion,
        "color": color,
        "fecha_inicio": fechaInicio.toIso8601String(),
        "fecha_fin": fechaFin.toIso8601String(),
        "creado": creado,
      };
}
