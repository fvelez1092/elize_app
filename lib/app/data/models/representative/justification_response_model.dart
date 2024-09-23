// To parse this JSON data, do
//
//     final justificationResponseModel = justificationResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:elize/app/data/models/representative/activitie_response_model.dart';

JustificationResponseModel justificationResponseModelFromJson(String str) =>
    JustificationResponseModel.fromJson(json.decode(str));

// String justificationResponseModelToJson(JustificationResponseModel data) => json.encode(data.toJson());

class JustificationResponseModel {
  bool ok;
  bool? exit;
  dynamic observacion;
  List<Justification>? datos;
  bool? verNotas;

  JustificationResponseModel({
    required this.ok,
    required this.exit,
    required this.observacion,
    required this.datos,
    required this.verNotas,
  });

  factory JustificationResponseModel.fromJson(Map<String, dynamic> json) => JustificationResponseModel(
        ok: json["ok"],
        exit: json["exit"],
        observacion: json["observacion"],
        datos: json["datos"] == null
            ? null
            : List<Justification>.from(json["datos"].map((x) => Justification.fromJson(x))),
        verNotas: json["ver_notas"],
      );

  // Map<String, dynamic> toJson() => {
  //       "ok": ok,
  //       "exit": exit,
  //       "observacion": observacion,
  //       "datos": datos == null ? null : List<dynamic>.from(datos!.map((x) => x.toJson())),
  //       "ver_notas": verNotas,
  //     };
}

class Justification {
  int id;
  // int idperiodo;
  // int idparcial;
  // int idcursoparalelo;
  // int idmatricula;
  int idestadojustificacion;
  // int idpersona;
  // int idusuario;
  // dynamic idrepresentante;
  // String tipousuario;
  String estadojustificacion;
  // String colorestado;
  String parcial;
  // String curso;
  // String paralelo;
  // String seccion;
  // String especialidad;
  // int idpersonaInspector;
  // String inspector;
  // String estudiante;
  // Foto foto;
  List<Clase> clases;
  DateTime fechainicio;
  // DateTime fechafin;
  List<MyFiles> archivo;
  String descripcion;
  String creado;
  // dynamic modificado;
  // bool estado;
  int idtipojustificacion;
  DateTime? fechaRevision;
  DateTime fechaCreacion;
  String? observaciones;

  Justification({
    required this.id,
    // required this.idperiodo,
    // required this.idparcial,
    // required this.idcursoparalelo,
    // required this.idmatricula,
    required this.idestadojustificacion,
    // required this.idpersona,
    // required this.idusuario,
    // required this.idrepresentante,
    // required this.tipousuario,
    required this.estadojustificacion,
    // required this.colorestado,
    required this.parcial,
    // required this.curso,
    // required this.paralelo,
    // required this.seccion,
    // required this.especialidad,
    // required this.idpersonaInspector,
    // required this.inspector,
    // required this.estudiante,
    // required this.foto,
    required this.clases,
    required this.fechainicio,
    // required this.fechafin,
    required this.archivo,
    required this.descripcion,
    required this.creado,
    // required this.modificado,
    // required this.estado,
    required this.idtipojustificacion,
    this.fechaRevision,
    required this.fechaCreacion,
    this.observaciones,
  });

  factory Justification.fromJson(Map<String, dynamic> json) => Justification(
        id: json["id"],
        // idperiodo: json["idperiodo"],
        // idparcial: json["idparcial"],
        // idcursoparalelo: json["idcursoparalelo"],
        // idmatricula: json["idmatricula"],
        idestadojustificacion: json["idestadojustificacion"],
        // idpersona: json["idpersona"],
        // idusuario: json["idusuario"],
        // idrepresentante: json["idrepresentante"],
        // tipousuario: json["tipousuario"],
        estadojustificacion: json["estadojustificacion"],
        // colorestado: json["colorestado"],
        parcial: json["parcial"],
        // curso: json["curso"],
        // paralelo: json["paralelo"],
        // seccion: json["seccion"],
        // especialidad: json["especialidad"],
        // idpersonaInspector: json["idpersona_inspector"],
        // inspector: json["inspector"],
        // estudiante: json["estudiante"],
        // foto: Foto.fromJson(json["foto"]),
        clases: List<Clase>.from(json["clases"].map((x) => Clase.fromJson(x))),
        fechainicio: DateTime.parse(json["fechainicio"]),
        // fechafin: DateTime.parse(json["fechafin"]),
        archivo: json["archivo"] != null && json["archivo"].isNotEmpty
            ? List<MyFiles>.from(json["archivo"].map((x) => MyFiles.fromJson(x)))
            : [],
        descripcion: json["descripcion"] ?? "Sin descripción",
        creado: json["creado"],
        // modificado: json["modificado"],
        // estado: json["estado"],
        idtipojustificacion: json["idtipojustificacion"],
        fechaRevision: json["fecha_revision"] != null ? DateTime.parse(json["fecha_revision"]) : null,
        fechaCreacion: DateTime.parse(json["fecha_creacion"]),
        observaciones: json["observaciones"],
      );

  // Map<String, dynamic> toJson() => {
  //       "id": id,
  //       "idperiodo": idperiodo,
  //       "idparcial": idparcial,
  //       "idcursoparalelo": idcursoparalelo,
  //       "idmatricula": idmatricula,
  //       "idestadojustificacion": idestadojustificacion,
  //       "idpersona": idpersona,
  //       "idusuario": idusuario,
  //       "idrepresentante": idrepresentante,
  //       "tipousuario": tipousuario,
  //       "estadojustificacion": estadojustificacion,
  //       "colorestado": colorestado,
  //       "parcial": parcial,
  //       "curso": curso,
  //       "paralelo": paralelo,
  //       "seccion": seccion,
  //       "especialidad": especialidad,
  //       "idpersona_inspector": idpersonaInspector,
  //       "inspector": inspector,
  //       "estudiante": estudiante,
  //       "foto": foto.toJson(),
  //       "clases": List<dynamic>.from(clases.map((x) => x.toJson())),
  //       "fechainicio": fechainicio.toIso8601String(),
  //       "fechafin": fechafin.toIso8601String(),
  //       "archivo": archivo,
  //       "descripcion": descripcion,
  //       "creado": creado,
  //       "modificado": modificado,
  //       "estado": estado,
  //       "idtipojustificacion": idtipojustificacion,
  // };
}

class Clase {
  String id;
  String asignatura;
  // String value;

  Clase({
    required this.id,
    required this.asignatura,
    // required this.value,
  });

  factory Clase.fromJson(Map<String, dynamic> json) => Clase(
        id: json["id"],
        asignatura: json["asignatura"],
        // value: json["value"],
      );

  // Map<String, dynamic> toJson() => {
  //       "id": id,
  //       "asignatura": asignatura,
  //       "value": value,
  //     };
}

class Foto {
  String nombre;
  String nuevoNombre;
  String thumbnail;
  String path;

  Foto({
    required this.nombre,
    required this.nuevoNombre,
    required this.thumbnail,
    required this.path,
  });

  factory Foto.fromJson(Map<String, dynamic> json) => Foto(
        nombre: json["nombre"],
        nuevoNombre: json["nuevo_nombre"],
        thumbnail: json["thumbnail"],
        path: json["path"],
      );

  // Map<String, dynamic> toJson() => {
  //       "nombre": nombre,
  //       "nuevo_nombre": nuevoNombre,
  //       "thumbnail": thumbnail,
  //       "path": path,
  //     };
}
