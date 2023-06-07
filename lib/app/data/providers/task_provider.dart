import 'package:elize/app/data/models/activitie_response_model.dart';
import 'package:get/get.dart';

import 'package:elize/app/data/helper.dart';

class TaskProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.defaultDecoder = (map) {
      // if (map['ok'] == true) {
      try {
        return ActivitieResponse.fromJson(map);
      } catch (e) {
        // print(e);
      }
      // }

      // return User.fromJson(map);
    };
    httpClient.baseUrl = apiUrl + taskUrl;
    httpClient.timeout = const Duration(seconds: timeout);
  }

  Future<ActivitieResponse> getTask(
      {
      // required int idPediodo,
      required int idPersonaEstudiante,
      required int idEstudiante,
      required int tipo,
      int page = 1,
      String search = '',

      int? idClase,
      required String token}) async {
    ////print(body);
    final response = await get(
      '?idpersona_estudiante=$idPersonaEstudiante&idestudiante=$idEstudiante&dato=$search&pagina=$page&tipo=$tipo&idclase=$idClase',
     headers: {
        "x-access-token": token,
      },
      // query: body
    );
    // //print(response.body);

    return response.body;
  }
}
