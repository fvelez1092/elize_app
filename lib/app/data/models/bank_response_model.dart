// To parse this JSON data, do
//
//     final bancResponseModel = bancResponseModelFromJson(jsonString);

import 'dart:convert';

BankResponseModel bancResponseModelFromJson(String str) => BankResponseModel.fromJson(json.decode(str));


class BankResponseModel {
    bool ok;
    dynamic observacion;
    List<Bank>? datos;
    bool verNotas;

    BankResponseModel({
        required this.ok,
        this.observacion,
        this.datos,
        required this.verNotas,
    });

    factory BankResponseModel.fromJson(Map<String, dynamic> json) => BankResponseModel(
        ok: json["ok"],
        observacion: json["observacion"],
        datos:  List<Bank>.from(json["datos"].map((x) => Bank.fromJson(x))),
        verNotas: json["ver_notas"],
    );

   
}

class Bank {
    int id;
    String nombre;
    dynamic observacion;
    String creado;
    dynamic modificado;
    bool estado;

    Bank({
        required this.id,
        required this.nombre,
        this.observacion,
        required this.creado,
        this.modificado,
        required this.estado,
    });

    factory Bank.fromJson(Map<String, dynamic> json) => Bank(
        id: json["id"],
        nombre: json["nombre"],
        observacion: json["observacion"],
        creado: json["creado"],
        modificado: json["modificado"],
        estado: json["estado"],
    );
}
