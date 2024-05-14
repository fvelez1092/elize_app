// To parse this JSON data, do
//
//     final institutionalRepositoryResponseModel = institutionalRepositoryResponseModelFromJson(jsonString);

import 'dart:convert';

AttendanceInitialResponseModel institutionalRepositoryResponseModelFromJson(String str) => AttendanceInitialResponseModel.fromJson(json.decode(str));

// String institutionalRepositoryResponseModelToJson(InstitutionalRepositoryResponseModel data) => json.encode(data.toJson());

class AttendanceInitialResponseModel {
    bool? ok;
    dynamic observacion;
    AttencanceInitial? datos;
    bool? verNotas;

    AttendanceInitialResponseModel({
        this.ok,
        this.observacion,
        this.datos,
        this.verNotas,
    });

    factory AttendanceInitialResponseModel.fromJson(Map<String, dynamic> json) => AttendanceInitialResponseModel(
        ok: json["ok"],
        observacion: json["observacion"],
        datos: json["datos"] == null ? null : AttencanceInitial.fromJson(json["datos"]),
        verNotas: json["ver_notas"],
    );

    // Map<String, dynamic> toJson() => {
    //     "ok": ok,
    //     "observacion": observacion,
    //     "datos": datos?.toJson(),
    //     "ver_notas": verNotas,
    // };
}

class AttencanceInitial {
    List<int>? diasHabilitados;
    List<TiposAsistencia>? tiposAsistencia;
    List<Estudiante>? estudiantes;

    AttencanceInitial({
        this.diasHabilitados,
        this.tiposAsistencia,
        this.estudiantes,
    });

    factory AttencanceInitial.fromJson(Map<String, dynamic> json) => AttencanceInitial(
        diasHabilitados: json["diasHabilitados"] == null ? [] : List<int>.from(json["diasHabilitados"]!.map((x) => x)),
        tiposAsistencia: json["tiposAsistencia"] == null ? [] : List<TiposAsistencia>.from(json["tiposAsistencia"]!.map((x) => TiposAsistencia.fromJson(x))),
        estudiantes: json["estudiantes"] == null ? [] : List<Estudiante>.from(json["estudiantes"]!.map((x) => Estudiante.fromJson(x))),
    );

    // Map<String, dynamic> toJson() => {
    //     "diasHabilitados": diasHabilitados == null ? [] : List<dynamic>.from(diasHabilitados!.map((x) => x)),
    //     "tiposAsistencia": tiposAsistencia == null ? [] : List<dynamic>.from(tiposAsistencia!.map((x) => x.toJson())),
    //     "estudiantes": estudiantes == null ? [] : List<dynamic>.from(estudiantes!.map((x) => x.toJson())),
    // };
}

class Estudiante {
    int? idmatricula;
    String? codigo;
    String? estudiante;

    Estudiante({
        this.idmatricula,
        this.codigo,
        this.estudiante,
    });

    factory Estudiante.fromJson(Map<String, dynamic> json) => Estudiante(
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

    TiposAsistencia({
        this.id,
        this.tipo,
        this.estado,
        this.color,
    });

    factory TiposAsistencia.fromJson(Map<String, dynamic> json) => TiposAsistencia(
        id: json["id"],
        tipo: json["tipo"],
        estado: json["estado"],
        color: json["color"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "tipo": tipo,
        "estado": estado,
        "color": color,
    };
}
