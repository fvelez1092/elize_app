import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/representative/perfil_response_model.dart';
import 'package:elize/app/helpers/api_constants.dart';
import 'package:get/get.dart';

class PerfilProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.defaultDecoder = (map) {
      // if (map["ok"]) {
      return PerfilResponseModel.fromJson(map);
      // }

      // return User.fromJson(map);
    };
    httpClient.baseUrl = GlobalMemory.to.apiUrl;
    httpClient.timeout = const Duration(seconds: ApiConfig.timeout);
  }

  Future<PerfilResponseModel> getPerfil({
    required int idpersonaEstudiante,
    required int idpersona,
    required String token,
  }) async {
    var response = await get(
      '${GlobalMemory.to.isStudent ? StudentEndpoints.user : GlobalMemory.to.isPersonal ? PersonalEndpoints.user : RepresentativeEndpoints.user}/perfil?idpersona_estudiante=$idpersonaEstudiante&idpersona=$idpersona',
      headers: {
        "x-access-token": token,
      },
    );
    return response.body;
  }

  Future<PerfilResponseModel> setPerfil({
    required Perfil perfil,
    required String token,
    required int idpersona,
    required int idpersonaEstudiante,
  }) async {
    var response = await post(
      '${GlobalMemory.to.isPersonal ? PersonalEndpoints.user : RepresentativeEndpoints.user}/perfil?idpersona_estudiante=$idpersonaEstudiante&idpersona=$idpersona',
      perfil.toJson(),
      headers: {
        "x-access-token": token,
      },
    );
    return response.body;
  }
}
