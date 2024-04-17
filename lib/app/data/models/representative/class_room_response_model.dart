// To parse this JSON data, do
//
//     final classRoomResponse = classRoomResponseFromJson(jsonString);

import 'dart:convert';

import 'package:elize/app/data/models/representative/activitie_response_model.dart';

ClassRoomResponse classRoomResponseFromJson(String str) => ClassRoomResponse.fromJson(json.decode(str));

class ClassRoomResponse {
  ClassRoomResponse({
    required this.ok,
    this.exit,
    required this.observacion,
    required this.datos,
    required this.verNotas,
  });

  bool ok;
  bool? exit;
  dynamic observacion;
  List<ClassRoom>? datos;
  bool verNotas;

  factory ClassRoomResponse.fromJson(Map<String, dynamic> json) => ClassRoomResponse(
        ok: json["ok"],
        exit: json["exit"],
        observacion: json["observacion"],
        datos: json["datos"] == null ? null : List<ClassRoom>.from(json["datos"].map((x) => ClassRoom.fromJson(x))),
        verNotas: json["ver_notas"] ?? false,
      );
}

class ClassRoom {
  ClassRoom({
    required this.idClase,
    // required this.idasignatura,
    required this.asignatura,
    required this.aliasAsignatura,
    // required this.idareaasignatura,
    // required this.iddocentePersona,
    // required this.iddocente,
    required this.docente,
    // required this.idcursoparalelo,
    // required this.idcurso,
    // required this.curso,
    // required this.ordenCurso,
    // required this.idparalelo,
    // required this.paralelo,
    // required this.idpersonaInspector,
    // required this.idpersonaTutor,
    // required this.seccion,
    // required this.especialidad,
    // required this.idsubNivelEstudio,
    // required this.subNivelEstudio,
    // required this.estado,
    // required this.periodo,
    // required this.creado,
    // required this.modificado,
    required this.descripcionClase,
    required this.fotoClase,
    // required this.modo,
    // required this.orden,
    // required this.carga,
    // required this.areaasignatura,
    required this.actividades,
    required this.actividadesPendientes,
    required this.correcionesPendientes,
  });

  int idClase;
  // int idasignatura;
  String asignatura;
  String aliasAsignatura;
  // int idareaasignatura;
  // int iddocentePersona;
  // int iddocente;
  String docente;
  // int idcursoparalelo;
  // int idcurso;
  // String curso;
  // String ordenCurso;
  // int idparalelo;
  // String paralelo;
  // int idpersonaInspector;
  // int idpersonaTutor;
  // String seccion;
  // String especialidad;
  // int idsubNivelEstudio;
  // String subNivelEstudio;
  // bool estado;
  // int periodo;
  // String creado;
  // String? modificado;
  String? descripcionClase;
  MyFiles? fotoClase;
  // int modo;
  // int orden;
  // String carga;
  // String areaasignatura;
  int actividades;
  int actividadesPendientes;
  int correcionesPendientes;

  factory ClassRoom.fromJson(Map<String, dynamic> json) => ClassRoom(
        idClase: json["idClase"],
        // idasignatura: json["idasignatura"],
        asignatura: json["asignatura"],
        aliasAsignatura: json["aliasAsignatura"],
        // idareaasignatura: json["idareaasignatura"],
        // iddocentePersona: json["iddocente_persona"],
        // iddocente: json["iddocente"],
        docente: json["docentes"],
        // idcursoparalelo: json["idcursoparalelo"],
        // idcurso: json["idcurso"],
        // curso: json["curso"],
        // ordenCurso: json["orden_curso"],
        // idparalelo: json["idparalelo"],
        // paralelo: json["paralelo"],
        // idpersonaInspector: json["idpersona_inspector"],
        // idpersonaTutor: json["idpersona_tutor"],
        // seccion: json["seccion"],
        // especialidad: json["especialidad"],
        // idsubNivelEstudio: json["idsub_nivel_estudio"],
        // subNivelEstudio: json["sub_nivel_estudio"],
        // estado: json["estado"],
        // periodo: json["periodo"],
        // creado: json["creado"],
        // modificado: json["modificado"],
        descripcionClase: json["descripcionClase"],
        fotoClase: json["fotoClase"] != null ? MyFiles.fromJson(json["fotoClase"]) : null,
        // modo: json["modo"],
        // orden: json["orden"],
        // carga: json["carga"],
        // areaasignatura: json["areaasignatura"],
        actividades: json["actividades"],
        actividadesPendientes: json["actividadesPendientes"],
        correcionesPendientes: json["correcionesPendientes"],
      );

  Map<String, dynamic> toJson() => {
        "id": idClase,
        // "idasignatura": idasignatura,
        "asignatura": asignatura,
        "alias_asignatura": aliasAsignatura,
        // "idareaasignatura": idareaasignatura,
        // "iddocente_persona": iddocentePersona,
        // "iddocente": iddocente,
        "docente": docente,
        // "idcursoparalelo": idcursoparalelo,
        // "idcurso": idcurso,
        // "curso": curso,
        // "orden_curso": ordenCurso,
        // "idparalelo": idparalelo,
        // "paralelo": paralelo,
        // "idpersona_inspector": idpersonaInspector,
        // "idpersona_tutor": idpersonaTutor,
        // "seccion": seccion,
        // "especialidad": especialidad,
        // "idsub_nivel_estudio": idsubNivelEstudio,
        // "sub_nivel_estudio": subNivelEstudio,
        // "estado": estado,
        // "periodo": periodo,
        // "creado": creado,
        // "modificado": modificado,
        "descripcion_clase": descripcionClase,
        "foto_clase": fotoClase,
        // "modo": modo,
        // "orden": orden,
        // "carga": carga,
        // "areaasignatura": areaasignatura,
        "actividades": actividades,
        "actividades_pendientes": actividadesPendientes,
        "correciones_pendientes": correcionesPendientes,
      };
}
