// To parse this JSON data, do
//
//     final classRoomResumeResponseModel = classRoomResumeResponseModelFromJson(jsonString);

import 'dart:convert';

ClassRoomResumeResponseModel classRoomResumeResponseModelFromJson(String str) => ClassRoomResumeResponseModel.fromJson(json.decode(str));

// String classRoomResumeResponseModelToJson(ClassRoomResumeResponseModel data) => json.encode(data.toJson());

class ClassRoomResumeResponseModel {
    bool ok;
    dynamic observacion;
    List<RoomClassResume>? datos;
    bool? verNotas;

    ClassRoomResumeResponseModel({
        required this.ok,
        this.observacion,
        required this.datos,
        required this.verNotas,
    });

    factory ClassRoomResumeResponseModel.fromJson(Map<String, dynamic> json) => ClassRoomResumeResponseModel(
        ok: json["ok"],
        observacion: json["observacion"],
        datos: json["datos"] == null ? null :List<RoomClassResume>.from(json["datos"].map((x) => RoomClassResume.fromJson(x))),
        verNotas: json["ver_notas"],
    );

    // Map<String, dynamic> toJson() => {
    //     "ok": ok,
    //     "observacion": observacion,
    //     "datos": List<dynamic>.from(datos.map((x) => x.toJson())),
    //     "ver_notas": verNotas,
    // };
}

class RoomClassResume {
    DetalleClase detalleClase;
    Actividades tareas;
    Actividades actividades;

    RoomClassResume({
        required this.detalleClase,
        required this.tareas,
        required this.actividades,
    });

    factory RoomClassResume.fromJson(Map<String, dynamic> json) => RoomClassResume(
        detalleClase: DetalleClase.fromJson(json["detalleClase"]),
        tareas: Actividades.fromJson(json["tareas"]),
        actividades: Actividades.fromJson(json["actividades"]),
    );

    // Map<String, dynamic> toJson() => {
    //     "detalleClase": detalleClase.toJson(),
    //     "tareas": tareas.toJson(),
    //     "actividades": actividades.toJson(),
    // };
}

class Actividades {
    int activas;
    int finalizanHoy;
    int retraso;
    int correcciones;

    Actividades({
        required this.activas,
        required this.finalizanHoy,
        required this.retraso,
        required this.correcciones,
    });

    factory Actividades.fromJson(Map<String, dynamic> json) => Actividades(
        activas: json["activas"],
        finalizanHoy: json["finalizanHoy"],
        retraso: json["retraso"],
        correcciones: json["correcciones"],
    );

    Map<String, dynamic> toJson() => {
        "activas": activas,
        "finalizanHoy": finalizanHoy,
        "retraso": retraso,
        "correcciones": correcciones,
    };
}

class DetalleClase {
    int idclase;
    String clase;
    String docente;
    String estudiante;
    String cursoParalelo;

    DetalleClase({
        required this.idclase,
        required this.clase,
        required this.docente,
        required this.estudiante,
        required this.cursoParalelo,
    });

    factory DetalleClase.fromJson(Map<String, dynamic> json) => DetalleClase(
        idclase: json["idclase"],
        clase: json["clase"],
        docente: json["docente"],
        estudiante: json["estudiante"],
        cursoParalelo: json["cursoParalelo"],
    );

    // Map<String, dynamic> toJson() => {
    //     "idclase": idclase,
    //     "clase": clase,
    //     "docente": docente,
    //     "estudiante": estudiante,
    //     "cursoParalelo": cursoParalelo,
    // };
}
