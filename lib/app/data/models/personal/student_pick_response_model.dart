// To parse this JSON data, do
//
//     final studentPick = studentPickFromJson(jsonString);

import 'dart:convert';

import 'package:get/get.dart';

StudentPickResponseModel studentPickFromJson(String str) => StudentPickResponseModel.fromJson(json.decode(str));

// String studentPickToJson(StudentPickResponseModel data) => json.encode(data.toJson());

class StudentPickResponseModel {
  bool ok;
  dynamic observacion;
  List<StudentPick> datos;
  bool? verNotas;
  bool? exit;

  StudentPickResponseModel({
    required this.ok,
    required this.observacion,
    required this.datos,
    required this.verNotas,
    this.exit,
  });

  factory StudentPickResponseModel.fromJson(Map<String, dynamic> json) => StudentPickResponseModel(
        ok: json["ok"],
        observacion: json["observacion"],
        datos: List<StudentPick>.from(json["datos"].map((x) => StudentPick.fromJson(x))),
        verNotas: json["ver_notas"],
        exit: json["exit"],
      );

  // Map<String, dynamic> toJson() => {
  //     "ok": ok,
  //     "observacion": observacion,
  //     "datos": List<dynamic>.from(datos.map((x) => x.toJson())),
  //     "ver_notas": verNotas,
  // };
}

class StudentPick {
  int id;
  String estudiante;
  RxBool selected;

  StudentPick({required this.id, required this.estudiante, required this.selected});

  factory StudentPick.fromJson(Map<String, dynamic> json) =>
      StudentPick(id: json["id"], estudiante: json["estudiante"], selected: false.obs);

  // Map<String, dynamic> toJson() => {
  //     "id": id,
  //     "estudiante": estudiante,
  // };
}
