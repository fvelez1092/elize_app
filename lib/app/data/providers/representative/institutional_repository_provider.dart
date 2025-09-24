import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/representative/institutional_repository_response_model.dart';
import 'package:elize/app/helpers/api_constants.dart';
import 'package:get/get.dart';

class InstitutionalRepositoryProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.defaultDecoder = (map) {
      return InstitutionalRepositoryResponseModel.fromJson(map);

      // return User.fromJson(map);
    };
    httpClient.baseUrl = GlobalMemory.to.apiUrl +
        (GlobalMemory.to.isStudent
            ? StudentEndpoints.institutionalRepository
            : RepresentativeEndpoints.institutionalRepository);
    httpClient.timeout = const Duration(seconds: ApiConfig.timeout);
  }

  Future<InstitutionalRepositoryResponseModel> getResourses(
      {required String token, int? idPersonaEstudiante}) async {
    ////print(body);
    final response = await get(
      '?idpersona_estudiante=$idPersonaEstudiante',
      headers: {
        "x-access-token": token,
      },
      // query: body
    );
    // //print(response.body);

    return response.body;
  }
}
