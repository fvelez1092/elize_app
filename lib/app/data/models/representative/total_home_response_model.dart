// To parse this JSON data, do
//
//     final collectingResponseModel = collectingResponseModelFromJson(jsonString);

import 'dart:convert';

TotalHomeResponseModel collectingResponseModelFromJson(String str) =>
    TotalHomeResponseModel.fromJson(json.decode(str));

class TotalHomeResponseModel {
  bool ok;
  bool? exit;
  dynamic observacion;
  List<TotalHome>? datos;
  bool? verNotas;

  TotalHomeResponseModel({
    required this.ok,
    required this.exit,
    this.observacion,
    required this.datos,
    required this.verNotas,
  });

  factory TotalHomeResponseModel.fromJson(Map<String, dynamic> json) =>
      TotalHomeResponseModel(
        ok: json["ok"],
        exit: json["exit"],
        observacion: json["observacion"],
        datos: json["datos"] is List
            ? List<TotalHome>.from(
                json["datos"].map((x) => TotalHome.fromJson(x)))
            : <TotalHome>[],
        verNotas: json["ver_notas"] ?? false,
      );
}

class TotalHome {
  dynamic dedua;
  int total;

  TotalHome({
    required this.dedua,
    required this.total,
  });

  factory TotalHome.fromJson(Map<String, dynamic> json) => TotalHome(
        dedua: json["deuda_pendiente"] ,
        total: json["tareas_pendientes"] ,
      );
}
