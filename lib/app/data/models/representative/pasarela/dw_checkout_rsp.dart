// To parse this JSON data, do
//
//     final getCheckOutIdResponseModel = getCheckOutIdResponseModelFromJson(jsonString);

import 'dart:convert';

GetCheckOutIdResponseModel getCheckOutIdResponseModelFromJson(String str) => GetCheckOutIdResponseModel.fromJson(json.decode(str));

// String getCheckOutIdResponseModelToJson(GetCheckOutIdResponseModel data) => json.encode(data.toJson());

class GetCheckOutIdResponseModel {
    bool? ok;
    dynamic observacion;
    DWCheckOutRsp? data;
    bool? verNotas;

    GetCheckOutIdResponseModel({
        this.ok,
        this.observacion,
        this.data,
        this.verNotas,
    });

    factory GetCheckOutIdResponseModel.fromJson(Map<String, dynamic> json) => GetCheckOutIdResponseModel(
        ok: json["ok"],
        observacion: json["observacion"],
        data: json["datos"] == null ? null : DWCheckOutRsp.fromJson(json["datos"]),
        verNotas: json["ver_notas"],
    );

    // Map<String, dynamic> toJson() => {
    //     "ok": ok,
    //     "observacion": observacion,
    //     "datos": datos?.toJson(),
    //     "ver_notas": verNotas,
    // };
}

class DWCheckOutRsp {
    Result? result;
    String? buildNumber;
    String? timestamp;
    String? ndc;
    String? checkoutId;

    DWCheckOutRsp({
        this.result,
        this.buildNumber,
        this.timestamp,
        this.ndc,
        this.checkoutId,
    });

    factory DWCheckOutRsp.fromJson(Map<String, dynamic> json) => DWCheckOutRsp(
        result: json["result"] == null ? null : Result.fromJson(json["result"]),
        buildNumber: json["buildNumber"],
        timestamp: json["timestamp"],
        ndc: json["ndc"],
        checkoutId: json["id"],
    );

    // Map<String, dynamic> toJson() => {
    //     "result": result?.toJson(),
    //     "buildNumber": buildNumber,
    //     "timestamp": timestamp,
    //     "ndc": ndc,
    //     "id": checkoutId,
    // };
}

class Result {
    String? code;
    String? description;

    Result({
        this.code,
        this.description,
    });

    factory Result.fromJson(Map<String, dynamic> json) => Result(
        code: json["code"],
        description: json["description"],
    );

    Map<String, dynamic> toJson() => {
        "code": code,
        "description": description,
    };
}
