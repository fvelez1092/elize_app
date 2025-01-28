// To parse this JSON data, do
//
//     final schoolSuppliesResponseModel = schoolSuppliesResponseModelFromJson(jsonString);

import 'dart:convert';

SchoolSuppliesResponseModel schoolSuppliesResponseModelFromJson(String str) =>
    SchoolSuppliesResponseModel.fromJson(json.decode(str));

String schoolSuppliesResponseModelToJson(SchoolSuppliesResponseModel data) => json.encode(data.toJson());

class SchoolSuppliesResponseModel {
  bool? ok;
  String? observacion;
  List<UtilEscolar>? datos;
  bool? verNotas;
  bool? exit;

  SchoolSuppliesResponseModel({
    this.ok,
    this.observacion,
    this.datos,
    this.verNotas,
    this.exit,
  });

  factory SchoolSuppliesResponseModel.fromJson(Map<String, dynamic> json) => SchoolSuppliesResponseModel(
        ok: json["ok"],
        observacion: json["observacion"],
        datos: json["datos"] == null ? [] : List<UtilEscolar>.from(json["datos"]!.map((x) => UtilEscolar.fromJson(x))),
        verNotas: json["ver_notas"],
        exit: json["exit"],
      );

  Map<String, dynamic> toJson() => {
        "ok": ok,
        "observacion": observacion,
        "datos": datos == null ? [] : List<dynamic>.from(datos!.map((x) => x.toJson())),
        "ver_notas": verNotas,
      };
}

class UtilEscolar {
  int? id;
  String? nombre;
  String? detalle;
  Archivo? archivo;
  String? creado;
  dynamic modificado;

  UtilEscolar({
    this.id,
    this.nombre,
    this.detalle,
    this.archivo,
    this.creado,
    this.modificado,
  });

  factory UtilEscolar.fromJson(Map<String, dynamic> json) => UtilEscolar(
        id: json["id"],
        nombre: json["nombre"],
        detalle: json["detalle"],
        archivo: json["archivo"] == null ? null : Archivo.fromJson(json["archivo"]),
        creado: json["creado"],
        modificado: json["modificado"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "nombre": nombre,
        "detalle": detalle,
        "archivo": archivo?.toJson(),
        "creado": creado,
        "modificado": modificado,
      };
}

class Archivo {
  dynamic id;
  String? nombre;
  String? path;
  String? tipo;
  int? tamano;

  Archivo({
    this.id,
    this.nombre,
    this.path,
    this.tipo,
    this.tamano,
  });

  factory Archivo.fromJson(Map<String, dynamic> json) => Archivo(
        id: json["id"],
        nombre: json["nombre"],
        path: json["path"],
        tipo: json["tipo"],
        tamano: json["tamano"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "nombre": nombre,
        "path": path,
        "tipo": tipo,
        "tamano": tamano,
      };
}
