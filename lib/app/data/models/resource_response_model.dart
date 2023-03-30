// To parse this JSON data, do
//
//     final resourseResponse = resourseResponseFromJson(jsonString);

import 'dart:convert';

ResourseResponse resourseResponseFromJson(String str) =>
    ResourseResponse.fromJson(json.decode(str));

String resourseResponseToJson(ResourseResponse data) =>
    json.encode(data.toJson());

class ResourseResponse {
  ResourseResponse({
    required this.ok,
    required this.observacion,
    required this.datos,
    required this.clase,
    required this.verNotas,
  });

  bool ok;
  dynamic observacion;
  List<Resource> datos;
  String? clase;
  bool verNotas;

  factory ResourseResponse.fromJson(Map<String, dynamic> json) =>
      ResourseResponse(
        ok: json["ok"],
        observacion: json["observacion"],
        datos:
            List<Resource>.from(json["datos"].map((x) => Resource.fromJson(x))),
        clase: json["clase"],
        verNotas: json["ver_notas"],
      );

  Map<String, dynamic> toJson() => {
        "ok": ok,
        "observacion": observacion,
        "datos": List<dynamic>.from(datos.map((x) => x.toJson())),
        "clase": clase,
        "ver_notas": verNotas,
      };
}

class Resource {
  Resource({
    required this.id,
    required this.nombre,
    required this.idclase,
    required this.clase,
    required this.parcial,
    required this.aliasParcial,
    required this.modalidadDetalle,
    required this.detalles,
    required this.archivos,
    required this.archivo,
    required this.docente,
    required this.cursoParalelo,
    required this.creado,
  });

  int id;
  String nombre;
  int idclase;
  String clase;
  String parcial;
  String aliasParcial;
  String modalidadDetalle;
  String detalles;
  List archivos;
  bool archivo;
  String docente;
  String cursoParalelo;
  String creado;

  factory Resource.fromJson(Map<String, dynamic> json) => Resource(
        id: json["id"],
        nombre: json["nombre"],
        idclase: json["idclase"],
        clase: json["clase"],
        parcial: json["parcial"],
        aliasParcial: json["alias_parcial"],
        modalidadDetalle: json["modalidad_detalle"],
        detalles: json["detalles"],
        archivos:
            json["archivos"] != null ? jsonDecode(json["archivos"]) : null,
        archivo: json["archivo"],
        docente: json["docente"],
        cursoParalelo: json["curso_paralelo"],
        creado: json["creado"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "nombre": nombre,
        "idclase": idclase,
        "clase": clase,
        "parcial": parcial,
        "alias_parcial": aliasParcial,
        "modalidad_detalle": modalidadDetalle,
        "detalles": detalles,
        "archivos": archivos,
        "archivo": archivo,
        "docente": docente,
        "curso_paralelo": cursoParalelo,
        "creado": creado,
      };
}
