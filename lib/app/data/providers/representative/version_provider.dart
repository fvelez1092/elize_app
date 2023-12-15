import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/representative/version_response_model.dart';
import 'package:get/get.dart';

class VersionProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.defaultDecoder = (map) {
      // if (map["ok"]) {
      // var a = json.encode(map);
      return VerionResponseModel.fromJson(map);
      // }

      // return User.fromJson(map);
    };
    httpClient.baseUrl = GlobalMemory.to.apiUrl + userUrl;
    httpClient.timeout = const Duration(seconds: timeout);
  }

  Future<VerionResponseModel> getVersions({
    int? idpersonaEstudiante,
    int? idrol,
    required String token,
  }) async {
    var response = await get(
      '/mostrar-versiones?idpersona_estudiante=$idpersonaEstudiante&idrol=$idrol',
      headers: {
        "x-access-token": token,
      },
    );
    return response.body;
  }
}
