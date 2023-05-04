import 'dart:convert';

import 'package:elize/app/data/models/version_response_model.dart';
import 'package:get/get.dart';

import 'package:elize/app/data/helper.dart';

class VersionProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.defaultDecoder = (map) {
      // if (map["ok"]) {
      var a = json.encode(map);
      return versionResponseModelFromJson(a);
      // }

      // return User.fromJson(map);
    };
    httpClient.baseUrl = apiUrl + userUrl;
    httpClient.timeout = const Duration(seconds: timeout);
  }

  Future<List<VersionResponseModel>> getVersions({
    required int idpersonaEstudiante,
    required String token,
  }) async {
    var response = await get(
      '/mostrar-versiones?idpersona_estudiante=$idpersonaEstudiante',
      headers: {
        "x-access-token": token,
      },
    );
    return response.body;
  }
}
