// To parse this JSON data, do
//
//     final collectingResponseModel = collectingResponseModelFromJson(jsonString);

import 'dart:convert';

ExpiredWalletResponseModel collectingResponseModelFromJson(String str) => ExpiredWalletResponseModel.fromJson(json.decode(str));


class ExpiredWalletResponseModel {
    bool ok;
    dynamic observacion;
    List<DataExpiredWallet>? datos;
    bool? verNotas;

    ExpiredWalletResponseModel({
        required this.ok,
        this.observacion,
        required this.datos,
        required this.verNotas,
    });

    factory ExpiredWalletResponseModel.fromJson(Map<String, dynamic> json) => ExpiredWalletResponseModel(
        ok: json["ok"],
        observacion: json["observacion"],
        datos: List<DataExpiredWallet>.from(json["datos"].map((x) => DataExpiredWallet.fromJson(x))),
        verNotas: json["ver_notas"],
    );

}

class DataExpiredWallet {
   String total;

    DataExpiredWallet({
        required this.total,
    });

    factory DataExpiredWallet.fromJson(Map<String, dynamic> json) => DataExpiredWallet(
        total: json["total"]?? "0.00",
    );

}
// To parse this JSON data, do
//
//     final dataFacturacion = dataFacturacionFromJson(jsonString);
