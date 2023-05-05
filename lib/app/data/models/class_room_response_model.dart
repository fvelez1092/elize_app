// To parse this JSON data, do
//
//     final classRoomResponse = classRoomResponseFromJson(jsonString);

import 'dart:convert';

ClassRoomResponse classRoomResponseFromJson(String str) => ClassRoomResponse.fromJson(json.decode(str));

String classRoomResponseToJson(ClassRoomResponse data) => json.encode(data.toJson());

class ClassRoomResponse {
    ClassRoomResponse({
        required this.ok,
        required this.observacion,
        required this.datos,
        required this.verNotas,
    });

    bool ok;
    dynamic observacion;
    List<ClassRoom> datos;
    bool verNotas;

    factory ClassRoomResponse.fromJson(Map<String, dynamic> json) => ClassRoomResponse(
        ok: json["ok"],
        observacion: json["observacion"],
        datos: List<ClassRoom>.from(json["datos"].map((x) => ClassRoom.fromJson(x))),
        verNotas: json["ver_notas"],
    );

    Map<String, dynamic> toJson() => {
        "ok": ok,
        "observacion": observacion,
        "datos": List<dynamic>.from(datos.map((x) => x.toJson())),
        "ver_notas": verNotas,
    };
}

class ClassRoom {
    ClassRoom({
        required this.id,
        required this.idasignatura,
        required this.asignatura,
        required this.aliasAsignatura,
        required this.idareaasignatura,
        required this.iddocentePersona,
        required this.iddocente,
        required this.docente,
        required this.idcursoparalelo,
        required this.idcurso,
        required this.curso,
        required this.ordenCurso,
        required this.idparalelo,
        required this.paralelo,
        required this.idpersonaInspector,
        required this.idpersonaTutor,
        required this.seccion,
        required this.especialidad,
        required this.idsubNivelEstudio,
        required this.subNivelEstudio,
        required this.estado,
        required this.periodo,
        required this.creado,
        required this.modificado,
        required this.descripcionClase,
        required this.fotoClase,
        required this.modo,
        // required this.orden,
        required this.carga,
        required this.areaasignatura,
        required this.actividades,
        required this.actividadesPendientes,
        required this.correcionesPendientes,
    });

    int id;
    int idasignatura;
    String asignatura;
    String aliasAsignatura;
    int idareaasignatura;
    int iddocentePersona;
    int iddocente;
    String docente;
    int idcursoparalelo;
    int idcurso;
    String curso;
    String ordenCurso;
    int idparalelo;
    String paralelo;
    int idpersonaInspector;
    int idpersonaTutor;
    String seccion;
    String especialidad;
    int idsubNivelEstudio;
    String subNivelEstudio;
    bool estado;
    int periodo;
    String creado;
    String? modificado;
    dynamic descripcionClase;
    dynamic fotoClase;
    int modo;
    // int orden;
    String carga;
    String areaasignatura;
    String actividades;
    int actividadesPendientes;
    int correcionesPendientes;

    factory ClassRoom.fromJson(Map<String, dynamic> json) => ClassRoom(
        id: json["id"],
        idasignatura: json["idasignatura"],
        asignatura: json["asignatura"],
        aliasAsignatura: json["alias_asignatura"],
        idareaasignatura: json["idareaasignatura"],
        iddocentePersona: json["iddocente_persona"],
        iddocente: json["iddocente"],
        docente: json["docente"],
        idcursoparalelo: json["idcursoparalelo"],
        idcurso: json["idcurso"],
        curso: json["curso"],
        ordenCurso: json["orden_curso"],
        idparalelo: json["idparalelo"],
        paralelo: json["paralelo"],
        idpersonaInspector: json["idpersona_inspector"],
        idpersonaTutor: json["idpersona_tutor"],
        seccion: json["seccion"],
        especialidad: json["especialidad"],
        idsubNivelEstudio: json["idsub_nivel_estudio"],
        subNivelEstudio: json["sub_nivel_estudio"],
        estado: json["estado"],
        periodo: json["periodo"],
        creado: json["creado"],
        modificado: json["modificado"],
        descripcionClase: json["descripcion_clase"],
        fotoClase: json["foto_clase"],
        modo: json["modo"],
        // orden: json["orden"],
        carga: json["carga"],
        areaasignatura: json["areaasignatura"],
        actividades: json["actividades"],
        actividadesPendientes: json["actividades_pendientes"],
        correcionesPendientes: json["correciones_pendientes"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "idasignatura": idasignatura,
        "asignatura": asignatura,
        "alias_asignatura": aliasAsignatura,
        "idareaasignatura": idareaasignatura,
        "iddocente_persona": iddocentePersona,
        "iddocente": iddocente,
        "docente": docente,
        "idcursoparalelo": idcursoparalelo,
        "idcurso": idcurso,
        "curso": curso,
        "orden_curso": ordenCurso,
        "idparalelo": idparalelo,
        "paralelo": paralelo,
        "idpersona_inspector": idpersonaInspector,
        "idpersona_tutor": idpersonaTutor,
        "seccion": seccion,
        "especialidad": especialidad,
        "idsub_nivel_estudio": idsubNivelEstudio,
        "sub_nivel_estudio": subNivelEstudio,
        "estado": estado,
        "periodo": periodo,
        "creado": creado,
        "modificado": modificado,
        "descripcion_clase": descripcionClase,
        "foto_clase": fotoClase,
        "modo": modo,
        // "orden": orden,
        "carga": carga,
        "areaasignatura": areaasignatura,
        "actividades": actividades,
        "actividades_pendientes": actividadesPendientes,
        "correciones_pendientes": correcionesPendientes,
    };
}
