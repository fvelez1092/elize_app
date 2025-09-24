import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/representative/version_response_model.dart';
import 'package:elize/app/helpers/api_constants.dart';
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
    httpClient.baseUrl = GlobalMemory.to.apiUrl;
    httpClient.timeout = const Duration(seconds: ApiConfig.timeout);
  }

  Future<VerionResponseModel> getVersions({
    int? idpersonaEstudiante,
    int? idrol,
    required bool isPersonal,
    required bool isStudent,
    required String token,
  }) async {
    var response = await get(
      '${(isPersonal ? PersonalEndpoints.user : isStudent ? StudentEndpoints.user : (RepresentativeEndpoints.user))}/mostrar-versiones?idpersona_estudiante=$idpersonaEstudiante&idrol=$idrol',
      headers: {
        "x-access-token": token,
      },
    );
    return response.body;
  }
}
