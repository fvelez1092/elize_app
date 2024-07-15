// To parse this JSON data, do
//
//     final institutionalRepositoryResponseModel = institutionalRepositoryResponseModelFromJson(jsonString);

import 'dart:convert';

InitialAttendanceResponseModel institutionalRepositoryResponseModelFromJson(String str) =>
    InitialAttendanceResponseModel.fromJson(json.decode(str));

// String institutionalRepositoryResponseModelToJson(InstitutionalRepositoryResponseModel data) => json.encode(data.toJson());

class InitialAttendanceResponseModel {
  bool? ok;
  dynamic observacion;
  AttencanceInitial? datos;
  bool? verNotas;
  bool? exit;

  InitialAttendanceResponseModel({
    this.ok,
    this.observacion,
    this.datos,
    this.verNotas,
    this.exit,
  });

  factory InitialAttendanceResponseModel.fromJson(Map<String, dynamic> json) => InitialAttendanceResponseModel(
        ok: json["ok"],
        observacion: json["observacion"],
        datos: json["datos"] == null ? null : AttencanceInitial.fromJson(json["datos"]),
        verNotas: json["ver_notas"],
        exit: json["exit"],
      );

  // Map<String, dynamic> toJson() => {
  //     "ok": ok,
  //     "observacion": observacion,
  //     "datos": datos?.toJson(),
  //     "ver_notas": verNotas,
  // };
}

class AttencanceInitial {
  List<DiasHabilitados>? diasHabilitados;
  List<TiposAsistencia>? tiposAsistencia;
  List<InitialEstudiante>? estudiantes;
  FechasParcial? fechasParcial;

  AttencanceInitial({
    this.diasHabilitados,
    this.tiposAsistencia,
    this.estudiantes,
    this.fechasParcial,
  });

  factory AttencanceInitial.fromJson(Map<String, dynamic> json) => AttencanceInitial(
        diasHabilitados: json["diasHabilitados"] == null
            ? []
            : List<DiasHabilitados>.from(json["diasHabilitados"].map((x) => DiasHabilitados.fromJson(x))),
        tiposAsistencia: json["tiposAsistencias"] == null
            ? []
            : List<TiposAsistencia>.from(json["tiposAsistencias"]!.map((x) => TiposAsistencia.fromJson(x))),
        estudiantes: json["estudiantes"] == null
            ? []
            : List<InitialEstudiante>.from(json["estudiantes"]!.map((x) => InitialEstudiante.fromJson(x))),
        fechasParcial: json["fechasParcial"] == null ? null : FechasParcial.fromJson(json["fechasParcial"]),
      );

  // Map<String, dynamic> toJson() => {
  //     "diasHabilitados": diasHabilitados == null ? [] : List<dynamic>.from(diasHabilitados!.map((x) => x)),
  //     "tiposAsistencia": tiposAsistencia == null ? [] : List<dynamic>.from(tiposAsistencia!.map((x) => x.toJson())),
  //     "estudiantes": estudiantes == null ? [] : List<dynamic>.from(estudiantes!.map((x) => x.toJson())),
  // };
}

class DiasHabilitados {
  int idDia;
  int? numeroDia;
  List<Hora>? horas;

  DiasHabilitados({
    required this.idDia,
    this.numeroDia,
    this.horas,
  });

  factory DiasHabilitados.fromJson(Map<String, dynamic> json) => DiasHabilitados(
        idDia: json["iddia"],
        numeroDia: json["numero_dia"],
        horas: json["horas"] == null ? [] : List<Hora>.from(json["horas"].map((x) => Hora.fromJson(x))),
      );
  // lista de horas to json
  List<Map<String, dynamic>> horasToJson() {
    List<Map<String, dynamic>> horasList = [];
    for (Hora hora in horas!) {
      horasList.add(hora.toJson());
    }
    return horasList;
  }
}

class Hora {
  int id;
  String hora;

  Hora({
    required this.id,
    required this.hora,
  });

  factory Hora.fromJson(Map<String, dynamic> json) => Hora(
        id: json["idhora"],
        hora: json["hora"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": hora,
      };
}

class FechasParcial {
  DateTime? fechaInicio;
  DateTime? fechaFin;

  FechasParcial({
    this.fechaInicio,
    this.fechaFin,
  });

  factory FechasParcial.fromJson(Map<String, dynamic> json) => FechasParcial(
        fechaInicio: DateTime.parse(json["fechaInicio"]),
        fechaFin: DateTime.parse(json["fechaFin"]),
      );
}

class InitialEstudiante {
  int? idmatricula;
  String? codigo;
  String? estudiante;

  InitialEstudiante({
    this.idmatricula,
    this.codigo,
    this.estudiante,
  });

  factory InitialEstudiante.fromJson(Map<String, dynamic> json) => InitialEstudiante(
        idmatricula: json["idmatricula"],
        codigo: json["codigo"],
        estudiante: json["estudiante"],
      );

  // Map<String, dynamic> toJson() => {
  //     "idmatricula": idmatricula,
  //     "codigo": codigo,
  //     "estudiante": estudiante,
  // };
}

class TiposAsistencia {
  int? id;
  String? tipo;
  bool? estado;
  String? color;
  bool visible;

  TiposAsistencia({
    this.id,
    this.tipo,
    this.estado,
    this.color,
    this.visible = true,
  });

  factory TiposAsistencia.fromJson(Map<String, dynamic> json) => TiposAsistencia(
        id: json["id"],
        tipo: json["tipo"],
        estado: json["estado"],
        color: json["color"],
        visible: json["visible"] ?? true,
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "tipo": tipo,
        "estado": estado,
        "color": color,
      };
}
