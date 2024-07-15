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
  DailyAttendance? datos;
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
        datos: json["datos"] == null ? null : DailyAttendance.fromJson(json["datos"]),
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

class DailyAttendance {
  String? observacion;
  bool? estado;
  List<StudentAttendance>? estudiantes;

  DailyAttendance({
    this.observacion,
    this.estado,
    this.estudiantes,
  });

  factory DailyAttendance.fromJson(Map<String, dynamic> json) => DailyAttendance(
        observacion: json["observacion"],
        estado: json["estado"],
        estudiantes: json["estudiantes"] == null
            ? []
            : List<StudentAttendance>.from(json["estudiantes"]!.map((x) => StudentAttendance.fromJson(x))),
      );
}

class StudentAttendance {
  int? idmatricula;
  String? nombre;
  int? idtipoAsistencia;
  int? idtipoAsistenciaSelected;
  int? idasistencia;
  String? fecha;
  dynamic observacion;
  bool? estado;
  bool estudianteNuevo;

  StudentAttendance({
    this.idmatricula,
    this.nombre,
    this.idtipoAsistencia,
    this.idtipoAsistenciaSelected,
    this.idasistencia,
    this.observacion,
    this.estado,
    this.estudianteNuevo = false,
  });

  factory StudentAttendance.fromJson(Map<String, dynamic> json) => StudentAttendance(
        idmatricula: json["idmatricula"],
        idtipoAsistencia: json["idtipo_asistencia"],
        nombre: json["nombre"],
        idtipoAsistenciaSelected: json["idtipo_asistencia"],
        idasistencia: json["idasistencia"],
        observacion: json["observacion"],
        estado: json["estado"],
        estudianteNuevo: json["estudianteNuevo"] ?? false,
      );

  Map<String, dynamic> toJson({required DateTime fecha}) => {
        "idmatricula": idmatricula,
        "idtipo_asistencia": idtipoAsistenciaSelected,
        "observacion": observacion,
        "estado": estado,
        "incidencias": [],
        "fecha_asistencia": fecha.toIso8601String().split("T")[0],
        "idasistencia": idasistencia,
        "estudianteNuevo": estudianteNuevo,
      };
}
