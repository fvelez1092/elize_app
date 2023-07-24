// To parse this JSON data, do
//
//     final activitiePendingResponseModel = activitiePendingResponseModelFromJson(jsonString);

import 'dart:convert';

RefreshActivitieResponseModel activitiePendingResponseModelFromJson(String str) => RefreshActivitieResponseModel.fromJson(json.decode(str));

String activitiePendingResponseModelToJson(RefreshActivitieResponseModel data) => json.encode(data.toJson());

class RefreshActivitieResponseModel {
    RefreshActivitieResponseModel({
        required this.ok,
        required this.observacion,
    });

    bool ok;
    dynamic observacion;
  

    factory RefreshActivitieResponseModel.fromJson(Map<String, dynamic> json) => RefreshActivitieResponseModel(
        ok: json["ok"],
        observacion: json["observacion"],
    );

    Map<String, dynamic> toJson() => {
        "ok": ok,
        "observacion": observacion,
    };
}
