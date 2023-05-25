// To parse this JSON data, do
//
//     final typePayResponseModel = typePayResponseModelFromJson(jsonString);

import 'dart:convert';

PaymentTypeResponseModel typePayResponseModelFromJson(String str) => PaymentTypeResponseModel.fromJson(json.decode(str));

class PaymentTypeResponseModel {
    bool ok;
    dynamic observacion;
    List<PaymentType>? datos;
    bool verNotas;

    PaymentTypeResponseModel({
        required this.ok,
        this.observacion,
        this.datos,
        required this.verNotas,
    });

    factory PaymentTypeResponseModel.fromJson(Map<String, dynamic> json) => PaymentTypeResponseModel(
        ok: json["ok"],
        observacion: json["observacion"],
        datos: List<PaymentType>.from(json["datos"].map((x) => PaymentType.fromJson(x))),
        verNotas: json["ver_notas"],
    );

  
}

class PaymentType {
    int id;
    String tipo;
    String creado;
    dynamic modificado;
    bool estado;

    PaymentType({
        required this.id,
        required this.tipo,
        required this.creado,
        this.modificado,
        required this.estado,
    });

    factory PaymentType.fromJson(Map<String, dynamic> json) => PaymentType(
        id: json["id"],
        tipo: json["tipo"],
        creado: json["creado"],
        modificado: json["modificado"],
        estado: json["estado"],
    );

  
}
