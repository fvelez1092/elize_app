// To parse this JSON data, do
//
//     final homePersonalResponseModel = homePersonalResponseModelFromJson(jsonString);

// import 'dart:convert';

import 'package:elize/app/data/models/personal/activity_response_model.dart';

// HomePersonalResponseModel homePersonalResponseModelFromJson(String str) =>
//     HomePersonalResponseModel.fromJson(json.decode(str));

// String homePersonalResponseModelToJson(HomePersonalResponseModel data) => json.encode(data.toJson());

class HomePersonalResponseModel {
  bool ok;
  dynamic observacion;
  bool? exit;
  HomePersonalData? datos;

  HomePersonalResponseModel({
    required this.ok,
    required this.observacion,
    required this.exit,
    required this.datos,
  });

  factory HomePersonalResponseModel.fromJson(Map<String, dynamic> json) => HomePersonalResponseModel(
        ok: json["ok"],
        observacion: json["observacion"],
        exit: json["exit"],
        datos: json["datos"] == null ? null : HomePersonalData.fromJson(json["datos"]),
      );

  // Map<String, dynamic> toJson() => {
  //       "ok": ok,
  //       "observacion": observacion,
  //       "datos": List<dynamic>.from(datos.map((x) => x.toJson())),
  //     };
}

class HomePersonalData {
  Comunicaciones comunicaciones;
  Aula aula;
  // int idParcial;

  HomePersonalData({
    required this.comunicaciones,
    required this.aula,
    // required this.idParcial,
  });

  factory HomePersonalData.fromJson(Map<String, dynamic> json) => HomePersonalData(
        comunicaciones: Comunicaciones.fromJson(json["comunicaciones"]),
        aula: Aula.fromJson(json["aula"]),
        // idParcial: json["parcialActivo"]["id"],
      );

  // Map<String, dynamic> toJson() => {
  //       "comunicaciones": comunicaciones.toJson(),
  //       "aula": aula.toJson(),
  //     };
}

class Aula {
  int actividadesActivas;
  // int estudiantesSinCalificar;
  // int estudiantesSinEntregar;
  // int estudiantesConCorreccion;
  int tareas;
  int recursos;
  int incidencias;
  int justificaciones;

  List<Activity> actividades;

  Aula({
    required this.actividadesActivas,
    // required this.estudiantesSinCalificar,
    // required this.estudiantesSinEntregar,
    // required this.estudiantesConCorreccion,
    required this.tareas,
    required this.recursos,
    required this.incidencias,
    required this.justificaciones,
    required this.actividades,
  });

  factory Aula.fromJson(Map<String, dynamic> json) => Aula(
        actividadesActivas: json["actividadesActivas"],
        // estudiantesSinCalificar: json["estudiantesSinCalificar"],
        // estudiantesSinEntregar: json["estudiantesSinEntregar"],
        // estudiantesConCorreccion: json["estudiantesConCorreccion"],
        tareas: json["tareas"],
        recursos: json["recursos"],
        incidencias: json["incidencias"],
        justificaciones: json["justificaciones"],
        // actividades: []

        actividades: List<Activity>.from(json["actividades"].map((x) => Activity.fromJson(x))),
      );

  // Map<String, dynamic> toJson() => {
  //       "actividadesActivas": actividadesActivas,
  //       "estudiantesSinCalificar": estudiantesSinCalificar,
  //       "estudiantesSinEntregar": estudiantesSinEntregar,
  //       "estudiantesConCorreccion": estudiantesConCorreccion,
  //       "actividades": List<dynamic>.from(actividades.map((x) => x)),
  //     };
}

class Comunicaciones {
  InfoComunicaciones? personal;
  InfoComunicaciones? representanttes;

  Comunicaciones({
    this.personal,
    this.representanttes,
  });

  factory Comunicaciones.fromJson(Map<String, dynamic> json) => Comunicaciones(
        personal: json["personal"] == null ? null : InfoComunicaciones.fromJson(json["personal"]),
        representanttes: json["representantes"] == null ? null : InfoComunicaciones.fromJson(json["representantes"]),
      );

  // Map<String, dynamic> toJson() => {
  //       "enviadas": enviadas,
  //       "leidas": leidas,
  //       "porcentaje": porcentaje,
  //     };
}

class InfoComunicaciones {
  int? enviadas;
  int? leidas;
  num? porcentaje;

  InfoComunicaciones({
    this.enviadas,
    this.leidas,
    this.porcentaje,
  });

  factory InfoComunicaciones.fromJson(Map<String, dynamic> json) => InfoComunicaciones(
        enviadas: json["enviadas"],
        leidas: json["leidas"],
        porcentaje: json["porcentaje"] ?? 0,
      );

  // Map<String, dynamic> toJson() => {
  //       "enviadas": enviadas,
  //       "leidas": leidas,
  //       "porcentaje": porcentaje,
  //     };
}

class Parciale {
  int id;
  int periodo;
  String nombre;
  String alias;
  int idmodalidadDetalle;
  String modalidadDetalle;
  String aliasModalidad;
  int idestadoParcial;
  String estadoParcial;
  String porcentaje;
  bool evaluacion;
  bool supletorio;
  DateTime fechaInicio;
  DateTime fechaFin;
  int orden;
  bool enCurso;
  bool estado;
  String creado;
  String? modificado;
  int diasLaborables;
  int? idparametrocalificacion;

  Parciale({
    required this.id,
    required this.periodo,
    required this.nombre,
    required this.alias,
    required this.idmodalidadDetalle,
    required this.modalidadDetalle,
    required this.aliasModalidad,
    required this.idestadoParcial,
    required this.estadoParcial,
    required this.porcentaje,
    required this.evaluacion,
    required this.supletorio,
    required this.fechaInicio,
    required this.fechaFin,
    required this.orden,
    required this.enCurso,
    required this.estado,
    required this.creado,
    required this.modificado,
    required this.diasLaborables,
    required this.idparametrocalificacion,
  });

  factory Parciale.fromJson(Map<String, dynamic> json) => Parciale(
        id: json["id"],
        periodo: json["periodo"],
        nombre: json["nombre"],
        alias: json["alias"],
        idmodalidadDetalle: json["idmodalidad_detalle"],
        modalidadDetalle: json["modalidad_detalle"],
        aliasModalidad: json["alias_modalidad"],
        idestadoParcial: json["idestado_parcial"],
        estadoParcial: json["estado_parcial"],
        porcentaje: json["porcentaje"],
        evaluacion: json["evaluacion"],
        supletorio: json["supletorio"],
        fechaInicio: DateTime.parse(json["fecha_inicio"]),
        fechaFin: DateTime.parse(json["fecha_fin"]),
        orden: json["orden"],
        enCurso: json["en_curso"],
        estado: json["estado"],
        creado: json["creado"],
        modificado: json["modificado"],
        diasLaborables: json["dias_laborables"],
        idparametrocalificacion: json["idparametrocalificacion"],
      );

  // Map<String, dynamic> toJson() => {
  //       "id": id,
  //       "periodo": periodo,
  //       "nombre": nombre,
  //       "alias": alias,
  //       "idmodalidad_detalle": idmodalidadDetalle,
  //       "modalidad_detalle": modalidadDetalle,
  //       "alias_modalidad": aliasModalidad,
  //       "idestado_parcial": idestadoParcial,
  //       "estado_parcial": estadoParcial,
  //       "porcentaje": porcentaje,
  //       "evaluacion": evaluacion,
  //       "supletorio": supletorio,
  //       "fecha_inicio": fechaInicio.toIso8601String(),
  //       "fecha_fin": fechaFin.toIso8601String(),
  //       "orden": orden,
  //       "en_curso": enCurso,
  //       "estado": estado,
  //       "creado": creado,
  //       "modificado": modificado,
  //       "dias_laborables": diasLaborables,
  //       "idparametrocalificacion": idparametrocalificacion,
  //     };
}
