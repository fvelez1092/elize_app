import 'package:elize/app/data/models/resource_response_model.dart';
import 'package:get/get.dart';

import 'package:elize/app/data/helper.dart';

class ResourseProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.defaultDecoder = (map) {
      return ResourseResponse.fromJson(map);

      // return User.fromJson(map);
    };
    httpClient.baseUrl = apiUrl + resourseUrl;
    httpClient.timeout = const Duration(seconds: timeout);
  }

  Future<ResourseResponse> getResourses(
      {required int idPediodo,
      required int idPersonaEstudiante,
      required int idEstudiante,
      required int idClase,
      int? page,
      String? search,
      required String token}) async {
    ////print(body);
    final response = await get(
      '?idperiodo=$idPediodo&idpersona_estudiante=$idPersonaEstudiante&idestudiante=$idEstudiante&idclase=$idClase&pagina=${page ?? 1}&dato=${search ?? ''}',
      headers: {
        "x-access-token": token,
      },
      // query: body
    );
    // //print(response.body);

    return response.body;
  }
}
