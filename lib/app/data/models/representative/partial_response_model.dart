// To parse this JSON data, do
//
//     final partialResponseModel = partialResponseModelFromJson(jsonString);

import 'dart:convert';

PartialResponseModel partialResponseModelFromJson(String str) => PartialResponseModel.fromJson(json.decode(str));

// String partialResponseModelToJson(PartialResponseModel data) =>
//     json.encode(data.toJson());

class PartialResponseModel {
  PartialResponseModel({
    required this.ok,
    this.exit,
    required this.observacion,
    required this.datos,
    required this.verNotas,
  });

  bool ok;
  bool? exit;
  dynamic observacion;
  Partials? datos;
  bool verNotas;

  factory PartialResponseModel.fromJson(Map<String, dynamic> json) => PartialResponseModel(
        ok: json["ok"],
        exit: json["exit"],
        observacion: json["observacion"],
        datos: json["datos"] == null ? null : Partials.fromJson(json["datos"]),
        verNotas: json["ver_notas"] ?? false,
      );

  // Map<String, dynamic> toJson() => {
  //       "ok": ok,
  //       "observacion": observacion,
  //       "datos": datos.toJson(),
  //       "ver_notas": verNotas,
  //     };
}

class Partials {
  Partials({
    // required this.primeroQuimestre,
    // required this.segundoQuimestre,
    // required this.notasFinales,
    required this.sectiones,
  });

  // List<Partial> primeroQuimestre;
  // List<Partial> segundoQuimestre;
  // List<Partial> notasFinales;

  Map<String, List<Partial>> sectiones;

  factory Partials.fromJson(Map<String, dynamic> json) {
    Map<String, List<Partial>> sectiones = {};
    json.forEach((key, value) {
      sectiones[key] = partislfromJson(value);
    });

    return Partials(
      sectiones: sectiones,
    );
  }

  // Map<String, dynamic> toJson() => {
  //       // "primero_quimestre":
  //       //     List<dynamic>.from(primeroQuimestre.map((x) => x.toJson())),
  //       // "segundo_quimestre":
  //       //     List<dynamic>.from(segundoQuimestre.map((x) => x.toJson())),
  //       // "notas_finales":
  //       //     List<dynamic>.from(notasFinales.map((x) => x.toJson())),
  //       "sectiones": sectiones,
  //     };
}

List<Partial> partislfromJson(List<dynamic> json) {
  List<Partial> partials = [];
  for (var element in json) {
    partials.add(Partial.fromJson(element));
  }
  return partials;
}

class Partial {
  Partial({
    required this.id,
    // required this.periodo,
    required this.nombre,
    this.tipo = "",
    // required this.alias,
    this.idmodalidadDetalle = 0,
    this.modalidadDetalle = "",
    // required this.aliasModalidad,
    // required this.idestadoParcial,
    this.estadoParcial = "",
    // required this.porcentaje,
    // required this.evaluacion,
    // required this.supletorio,
    // required this.fechaInicio,
    // required this.fechaFin,
    // required this.orden,
    this.enCurso = false,
    // required this.estado,
    // required this.creado,
    // required this.modificado,
  });

  int id;
  // int periodo;
  String nombre;
  String tipo;
  // String alias;
  int idmodalidadDetalle;
  String modalidadDetalle;
  // String aliasModalidad;
  // int idestadoParcial;
  String estadoParcial;
  // String porcentaje;
  // bool evaluacion;
  // bool supletorio;
  // DateTime fechaInicio;
  // DateTime fechaFin;
  // int orden;
  bool enCurso;
  // bool estado;
  // String creado;
  // String? modificado;

  factory Partial.fromJson(Map<String, dynamic> json) => Partial(
        id: json["id"],
        // periodo: json["periodo"],
        nombre: json["nombre"],
        tipo: json["tipo"] ?? "",
        // alias: json["alias"],
        idmodalidadDetalle: json["idmodalidad_detalle"],
        modalidadDetalle: json["modalidad_detalle"],
        // aliasModalidad: json["alias_modalidad"],
        // idestadoParcial: json["idestado_parcial"],
        estadoParcial: json["estado_parcial"],
        // porcentaje: json["porcentaje"],
        // evaluacion: json["evaluacion"],
        // supletorio: json["supletorio"],
        // fechaInicio: DateTime.parse(json["fecha_inicio"]),
        // fechaFin: DateTime.parse(json["fecha_fin"]),
        // orden: json["orden"],
        enCurso: json["en_curso"],
        // estado: json["estado"],
        // creado: json["creado"],
        // modificado: json["modificado"],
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
  //     };
}
