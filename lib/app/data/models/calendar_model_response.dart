// To parse this JSON data, do
//
//     final calendarResponseModel = calendarResponseModelFromJson(jsonString);

import 'dart:convert';

CalendarResponseModel calendarResponseModelFromJson(String str) =>
    CalendarResponseModel.fromJson(json.decode(str));

class CalendarResponseModel {
  CalendarResponseModel({
    required this.ok,
    this.exit,
    this.observacion,
    required this.datos,
    required this.verNotas,
  });

  bool ok;
  bool? exit;
  dynamic observacion;
  List<Event> datos;
  bool verNotas;

  factory CalendarResponseModel.fromJson(Map<String, dynamic> json) =>
      CalendarResponseModel(
        ok: json["ok"],
        exit: json["exit"],
        observacion: json["observacion"],
        datos: json["ok"]
            ? List<Event>.from(json["datos"].map((x) => Event.fromJson(x)))
            : [],
        verNotas: json["ok"] ? json["ver_notas"] : false,
      );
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
}
