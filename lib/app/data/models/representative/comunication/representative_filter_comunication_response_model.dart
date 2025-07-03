// To parse this JSON data, do
//
//     final filterComunicationResponseModel = filterComunicationResponseModelFromJson(jsonString);

import 'dart:convert';

FilterComunicationResponseModel filterComunicationResponseModelFromJson(
        String str) =>
    FilterComunicationResponseModel.fromJson(json.decode(str));

String filterComunicationResponseModelToJson(
        FilterComunicationResponseModel data) =>
    json.encode(data.toJson());

class FilterComunicationResponseModel {
  bool? ok;
  dynamic observacion;
  FilterComunication? datos;
  bool? verNotas;
  bool? exit;

  FilterComunicationResponseModel(
      {this.ok, this.observacion, this.datos, this.verNotas, this.exit});

  factory FilterComunicationResponseModel.fromJson(Map<String, dynamic> json) =>
      FilterComunicationResponseModel(
          ok: json["ok"],
          observacion: json["observacion"],
          datos: json["datos"] == null
              ? null
              : FilterComunication.fromJson(json[
                  "datos"]), // CORREGIDO: era "comunicaciones", ahora es "datos"
          verNotas: json["ver_notas"],
          exit: json["exit"]);

  Map<String, dynamic> toJson() => {
        "ok": ok,
        "observacion": observacion,
        "datos": datos
            ?.toJson(), // ojo que acabamos de cambiarlo de "datos" a "comunicaciones" y no cambiamos aquí.
        "ver_notas": verNotas,
      };
}

class FilterComunication {
  List<Item>? estado;
  List<Item>? categorias;
  List<Item>? prioridad;
  List<Item>? archivos;
  List<Item>? tipos;

  FilterComunication({
    this.estado,
    this.categorias,
    this.prioridad,
    this.archivos,
    this.tipos,
  });

  factory FilterComunication.fromJson(Map<String, dynamic> json) {
    return FilterComunication(
      estado: json["estado"] == null ? [] : _parseItemsList(json["estado"]),
      categorias:
          json["categoria"] == null ? [] : _parseItemsList(json["categoria"]),
      tipos: json["tipos"] == null ? [] : _parseItemsList(json["tipos"]),
      prioridad:
          json["prioridad"] == null ? [] : _parseItemsList(json["prioridad"]),
      archivos:
          json["archivos"] == null ? [] : _parseItemsList(json["archivos"]),
    );
  }

  // Método estático para parsear las listas que vienen como strings
  static List<Item> _parseItemsList(dynamic jsonList) {
    if (jsonList == null) return [];

    if (jsonList is List) {
      List<Item> items = jsonList.map((item) {
        if (item is String) {
          return _parseItemFromString(item);
        } else if (item is Map<String, dynamic>) {
          return Item.fromJson(item);
        }
        return Item(id: 0, nombre: "Error");
      }).toList();

      return items;
    }

    return [];
  }

  // Método para parsear strings como "@{id=0; nombre=Todos; destino=REPRESENTANTE}"
  static Item _parseItemFromString(String itemString) {
    try {
      // Remover @{ y }
      String cleanString = itemString.replaceAll('@{', '').replaceAll('}', '');

      // Dividir por ; y crear un mapa
      Map<String, String> values = {};
      List<String> pairs = cleanString.split(';');

      for (String pair in pairs) {
        List<String> keyValue = pair.split('=');
        if (keyValue.length == 2) {
          String key = keyValue[0].trim();
          String value = keyValue[1].trim();
          values[key] = value;
        }
      }

      // Crear el Item con los valores parseados
      return Item(
        id: int.tryParse(values['id'] ?? '0') ?? 0,
        nombre: values['nombre'] ?? values['tipo'] ?? 'Sin nombre',
      );
    } catch (e) {
      print("Error parsing item string: $itemString - Error: $e");
      return Item(id: 0, nombre: "Error parsing");
    }
  }

  Map<String, dynamic> toJson() => {
        "estado": estado == null
            ? []
            : List<dynamic>.from(estado!.map((x) => x.toJson())),
        "categoria": categorias == null
            ? []
            : List<dynamic>.from(categorias!.map((x) => x.toJson())),
        "tipos": tipos == null
            ? []
            : List<dynamic>.from(tipos!.map((x) => x.toJson())),
        "prioridad": prioridad == null
            ? []
            : List<dynamic>.from(prioridad!.map((x) => x.toJson())),
        "archivos": archivos == null
            ? []
            : List<dynamic>.from(archivos!.map((x) => x.toJson())),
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

  Item({
    this.id,
    this.nombre,
  });

  factory Item.fromJson(Map<String, dynamic> json) => Item(
        id: json["id"],
        nombre: json["nombre"] ?? json["tipo"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "nombre": nombre,
      };
}

enum Destino { leido, sinLeer }

final destinoValues =
    EnumValues({"LEIDO": Destino.leido, "SIN LEER": Destino.sinLeer});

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
