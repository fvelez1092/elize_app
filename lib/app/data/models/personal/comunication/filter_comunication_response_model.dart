// To parse this JSON data, do
//
//     final filterComunicationResponseModel = filterComunicationResponseModelFromJson(jsonString);

import 'dart:convert';

FilterComunicationResponseModel filterComunicationResponseModelFromJson(String str) =>
    FilterComunicationResponseModel.fromJson(json.decode(str));

String filterComunicationResponseModelToJson(FilterComunicationResponseModel data) => json.encode(data.toJson());

class FilterComunicationResponseModel {
  bool? ok;
  dynamic observacion;
  FilterComunication? datos;
  bool? verNotas;
  bool? exit;

  FilterComunicationResponseModel({
    this.ok,
    this.observacion,
    this.datos,
    this.verNotas,
    this.exit
  });

  factory FilterComunicationResponseModel.fromJson(Map<String, dynamic> json) => FilterComunicationResponseModel(
        ok: json["ok"],
        observacion: json["observacion"],
        datos: json["datos"] == null ? null : FilterComunication.fromJson(json["datos"]),
        verNotas: json["ver_notas"],
        exit: json["exit"]
      );

  Map<String, dynamic> toJson() => {
        "ok": ok,
        "observacion": observacion,
        "datos": datos?.toJson(),
        "ver_notas": verNotas,
      };
}

class FilterComunication {
  List<Item>? categoriasPersonal;
  List<Item>? categoriasRepresentante;
  List<Item>? tiposPersonal;
  List<Item>? tiposRepresentante;
  List<Item>? prioridad;
  List<Item>? archivos;

  FilterComunication({
    this.categoriasPersonal,
    this.categoriasRepresentante,
    this.tiposPersonal,
    this.tiposRepresentante,
    this.prioridad,
    this.archivos,
  });

  factory FilterComunication.fromJson(Map<String, dynamic> json) => FilterComunication(
        categoriasPersonal: json["categoriasPersonal"] == null
            ? []
            : List<Item>.from(json["categoriasPersonal"]!.map((x) => Item.fromJson(x))),
        categoriasRepresentante: json["categoriasRepresentante"] == null
            ? []
            : List<Item>.from(json["categoriasRepresentante"]!.map((x) => Item.fromJson(x))),
        tiposPersonal:
            json["tiposPersonal"] == null ? [] : List<Item>.from(json["tiposPersonal"]!.map((x) => Item.fromJson(x))),
        tiposRepresentante: json["tiposRepresentante"] == null
            ? []
            : List<Item>.from(json["tiposRepresentante"]!.map((x) => Item.fromJson(x))),
        prioridad:
            json["prioridad"] == null ? [] : List<Item>.from(json["prioridad"]!.map((x) => Item.fromJson(x))),
        archivos: json["archivos"] == null ? [] : List<Item>.from(json["archivos"]!.map((x) => Item.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "categoriasPersonal":
            categoriasPersonal == null ? [] : List<dynamic>.from(categoriasPersonal!.map((x) => x.toJson())),
        "categoriasRepresentante":
            categoriasRepresentante == null ? [] : List<dynamic>.from(categoriasRepresentante!.map((x) => x.toJson())),
        "tiposPersonal": tiposPersonal == null ? [] : List<dynamic>.from(tiposPersonal!.map((x) => x.toJson())),
        "tiposRepresentante":
            tiposRepresentante == null ? [] : List<dynamic>.from(tiposRepresentante!.map((x) => x.toJson())),
        "prioridad": prioridad == null ? [] : List<dynamic>.from(prioridad!.map((x) => x.toJson())),
        "archivos": archivos == null ? [] : List<dynamic>.from(archivos!.map((x) => x.toJson())),
      };
}

class Archivo {
  int? id;
  String? nombre;

  Archivo({
    this.id,
    this.nombre,
  });

  factory Archivo.fromJson(Map<String, dynamic> json) => Archivo(
        id: json["id"],
        nombre: json["nombre"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "nombre": nombre,
      };
}

class Item {
  int? id;
  String? nombre;
  // Destino? destino;

  Item({
    this.id,
    this.nombre,
    // this.destino,
  });

  factory Item.fromJson(Map<String, dynamic> json) => Item(
        id: json["id"],
        nombre: json["nombre"] ?? json["tipo"],
        // destino: destinoValues.map[json["destino"]]!,
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "nombre": nombre,
        // "destino": destinoValues.reverse[destino],
      };
}

enum Destino { personal, representante }

final destinoValues = EnumValues({"PERSONAL": Destino.personal, "REPRESENTANTE": Destino.representante});

class Prioridad {
  int? id;
  String? nombre;
  dynamic color;
  dynamic fondo;
  String? creado;
  dynamic modificado;
  bool? estado;

  Prioridad({
    this.id,
    this.nombre,
    this.color,
    this.fondo,
    this.creado,
    this.modificado,
    this.estado,
  });

  factory Prioridad.fromJson(Map<String, dynamic> json) => Prioridad(
        id: json["id"],
        nombre: json["nombre"],
        color: json["color"],
        fondo: json["fondo"],
        creado: json["creado"],
        modificado: json["modificado"],
        estado: json["estado"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "nombre": nombre,
        "color": color,
        "fondo": fondo,
        "creado": creado,
        "modificado": modificado,
        "estado": estado,
      };
}

class Tipos {
  int? id;
  String? tipo;
  int? iddestino;
  Destino? destino;

  Tipos({
    this.id,
    this.tipo,
    this.iddestino,
    this.destino,
  });

  factory Tipos.fromJson(Map<String, dynamic> json) => Tipos(
        id: json["id"],
        tipo: json["tipo"],
        iddestino: json["iddestino"],
        destino: destinoValues.map[json["destino"]]!,
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "tipo": tipo,
        "iddestino": iddestino,
        "destino": destinoValues.reverse[destino],
      };
}

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
