import 'package:elize_app/app/data/models/activitie_response_model.dart';
import 'package:get/get.dart';

import 'package:elize_app/app/data/helper.dart';

class ActivitieProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.defaultDecoder = (map) {
      if (map['ok'] == true) {
        return ActivitieResponse.fromJson(map);
      }

      // return User.fromJson(map);
    };
    httpClient.baseUrl = apiUrl + activitieUrl;
  }

  Future<ActivitieResponse>   getActivitiesClass(
      {required int idPediodo,
      required int idPersonaEstudiante,
      required int idEstudiante,
      required int idClase,
      required String token}) async {
    ////print(body);
    final response = await get(
      '?periodo=$idPediodo&idpersona_estudiante=$idPersonaEstudiante&idestudiante=$idEstudiante&idclase=$idClase',
      headers: {
        "x-access-token": token,
      },
      // query: body
    );
    // //print(response.body);

    return response.body;
  }

  
}
