// To parse this JSON data, do
//
//     final versionResponseModel = versionResponseModelFromJson(jsonString);

import 'dart:convert';

List<VersionResponseModel> versionResponseModelFromJson(String str) => List<VersionResponseModel>.from(json.decode(str).map((x) => VersionResponseModel.fromJson(x)));

String versionResponseModelToJson(List<VersionResponseModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));
// LIST MAP TO LIST MODEL


class VersionResponseModel {
    int id;
    int idcategoriaCambios;
    String categoriaCambios;
    String version;
    String descripcion;
    String observacion;
    DateTime fechaProduccion;
    String fechaProduccion2;
    String creado;
    String modificado;
    bool estado;

    VersionResponseModel({
        required this.id,
        required this.idcategoriaCambios,
        required this.categoriaCambios,
        required this.version,
        required this.descripcion,
        required this.observacion,
        required this.fechaProduccion,
        required this.fechaProduccion2,
        required this.creado,
        required this.modificado,
        required this.estado,
    });

    factory VersionResponseModel.fromJson(Map<String, dynamic> json) => VersionResponseModel(
        id: json["id"],
        idcategoriaCambios: json["idcategoria_cambios"],
        categoriaCambios: json["categoria_cambios"],
        version: json["version"],
        descripcion: json["descripcion"],
        observacion: json["observacion"],
        fechaProduccion: DateTime.parse(json["fecha_produccion"]),
        fechaProduccion2: json["fecha_produccion2"],
        creado: json["creado"],
        modificado: json["modificado"],
        estado: json["estado"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "idcategoria_cambios": idcategoriaCambios,
        "categoria_cambios": categoriaCambios,
        "version": version,
        "descripcion": descripcion,
        "observacion": observacion,
        "fecha_produccion": fechaProduccion.toIso8601String(),
        "fecha_produccion2": fechaProduccion2,
        "creado": creado,
        "modificado": modificado,
        "estado": estado,
    };
}
