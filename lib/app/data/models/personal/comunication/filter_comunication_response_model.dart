// To parse this JSON data, do
//
//     final filterComunicationResponseModel = filterComunicationResponseModelFromJson(jsonString);

import 'dart:convert';

FilterComunicationResponseModel filterComunicationResponseModelFromJson(String str) => FilterComunicationResponseModel.fromJson(json.decode(str));

// String filterComunicationResponseModelToJson(FilterComunicationResponseModel data) => json.encode(data.toJson());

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
        this.exit,
    });

    factory FilterComunicationResponseModel.fromJson(Map<String, dynamic> json) => FilterComunicationResponseModel(
        ok: json["ok"],
        observacion: json["observacion"],
        datos: json["datos"] == null ? null : FilterComunication.fromJson(json["datos"]),
        verNotas: json["ver_notas"],
        exit: json["exit"],
    );

    // Map<String, dynamic> toJson() => {
    //     "ok": ok,
    //     "observacion": observacion,
    //     "datos": datos?.toJson(),
    //     "ver_notas": verNotas,
    // };
}

class FilterComunication {
    List<Item>? categoria;
    List<Personal>? personal;
    List<Personal>? representante;
    List<Item>? prioridad;
    List<Item>? archivos;

    FilterComunication({
        this.categoria,
        this.personal,
        this.representante,
        this.prioridad,
        this.archivos,
    });

    factory FilterComunication.fromJson(Map<String, dynamic> json) => FilterComunication(
        categoria: json["categoria"] == null ? [] : List<Item>.from(json["categoria"]!.map((x) => Item.fromJson(x))),
        personal: json["personal"] == null ? [] : List<Personal>.from(json["personal"]!.map((x) => Personal.fromJson(x))),
        representante: json["representante"] == null ? [] : List<Personal>.from(json["representante"]!.map((x) => Personal.fromJson(x))),
        prioridad: json["prioridad"] == null ? [] : List<Item>.from(json["prioridad"]!.map((x) => Item.fromJson(x))),
        archivos: json["archivos"] == null ? [] : List<Item>.from(json["archivos"]!.map((x) => Item.fromJson(x))),
    );

    // Map<String, dynamic> toJson() => {
    //     "categoria": categoria == null ? [] : List<dynamic>.from(categoria!.map((x) => x.toJson())),
    //     "personal": personal == null ? [] : List<dynamic>.from(personal!.map((x) => x.toJson())),
    //     "representante": representante == null ? [] : List<dynamic>.from(representante!.map((x) => x.toJson())),
    //     "prioridad": prioridad == null ? [] : List<dynamic>.from(prioridad!.map((x) => x.toJson())),
    //     "archivos": archivos == null ? [] : List<dynamic>.from(archivos!.map((x) => x.toJson())),
    // };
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
        nombre: json["nombre"],
    );

    // Map<String, dynamic> toJson() => {
    //     "id": id,
    //     "nombre": nombre,
    // };
}

class Personal {
    int? id;
    String? tipo;
    int? iddestino;
    Destino? destino;

    Personal({
        this.id,
        this.tipo,
        this.iddestino,
        this.destino,
    });

    factory Personal.fromJson(Map<String, dynamic> json) => Personal(
        id: json["id"],
        tipo: json["tipo"],
        iddestino: json["iddestino"],
        destino: destinoValues.map[json["destino"]]!,
    );

    // Map<String, dynamic> toJson() => {
    //     "id": id,
    //     "tipo": tipo,
    //     "iddestino": iddestino,
    //     "destino": destinoValues.reverse[destino],
    // };
}

enum Destino {
    personal,
    representante
}

final destinoValues = EnumValues({
    "PERSONAL": Destino.personal,
    "REPRESENTANTE": Destino.representante
});

class EnumValues<T> {
    Map<String, T> map;
    late Map<T, String> reverseMap;

    EnumValues(this.map);

    Map<T, String> get reverse {
            reverseMap = map.map((k, v) => MapEntry(v, k));
            return reverseMap;
    }
}
