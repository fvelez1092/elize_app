// To parse this JSON data, do
//
//     final dailyAttendanceResponseModel = dailyAttendanceResponseModelFromJson(jsonString);

import 'dart:convert';

DailyAttendanceResponseModel dailyAttendanceResponseModelFromJson(String str) =>
    DailyAttendanceResponseModel.fromJson(json.decode(str));

// String dailyAttendanceResponseModelToJson(DailyAttendanceResponseModel data) => json.encode(data.toJson());

class DailyAttendanceResponseModel {
  bool? ok;
  dynamic observacion;
  List<StudentAttendance>? datos;
  bool? verNotas;
  bool? exit;

  DailyAttendanceResponseModel({
    this.ok,
    this.observacion,
    this.datos,
    this.verNotas,
    this.exit,
  });

  factory DailyAttendanceResponseModel.fromJson(Map<String, dynamic> json) => DailyAttendanceResponseModel(
        ok: json["ok"],
        observacion: json["observacion"],
        datos: json["datos"] == null ? [] : List<StudentAttendance>.from(json["datos"]!.map((x) => StudentAttendance.fromJson(x))),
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

class StudentAttendance {
  int? idmatricula;
  String? nombre;
  int? idtipoAsistencia;
  int? idtipoAsistenciaSelected;
  dynamic observacion;
  bool? estado;

  StudentAttendance({
    this.idmatricula,
    this.nombre,
    this.idtipoAsistencia,
    this.idtipoAsistenciaSelected,
    this.observacion,
    this.estado,
  });

  factory StudentAttendance.fromJson(Map<String, dynamic> json) => StudentAttendance(
        idmatricula: json["idmatricula"],
        idtipoAsistencia: json["idtipo_asistencia"],
        idtipoAsistenciaSelected: json["idtipo_asistencia"],
        observacion: json["observacion"],
        estado: json["estado"],
      );

  // Map<String, dynamic> toJson() => {
  //       "idmatricula": idmatricula,
  //       "idtipo_asistencia": idtipoAsistencia,
  //       "observacion": observacion,
  //       "estado": estado,
  //     };
}
