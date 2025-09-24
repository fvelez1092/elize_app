import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/representative/resource_response_model.dart';
import 'package:elize/app/helpers/api_constants.dart';
import 'package:get/get.dart';

class ResourseProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.defaultDecoder = (map) {
      return ResourseResponse.fromJson(map);

      // return User.fromJson(map);
    };
    httpClient.baseUrl = GlobalMemory.to.apiUrl +
        (GlobalMemory.to.isStudent ? StudentEndpoints.resources : RepresentativeEndpoints.resources);
    httpClient.timeout = const Duration(seconds: ApiConfig.timeout);
  }

  Future<ResourseResponse> getResourses(
      {required int idPersonaEstudiante,
      required int idClase,
      int? page,
      String? search,
      required String token}) async {
    ////print(body);
    final response = await get(
      '?idpersona_estudiante=$idPersonaEstudiante&idclase=$idClase&pagina=${page ?? 1}&dato=${search ?? ''}',
      headers: {
        "x-access-token": token,
      },
      // query: body
    );
    // //print(response.body);

    return response.body;
  }
}
