import 'package:elize/app/data/models/activitie_pending_response_model.dart';
import 'package:get/get.dart';

import 'package:elize/app/data/helper.dart';

class ActivitiePendingProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.defaultDecoder = (map) {
      // if (map['ok'] == true) {
      return ActivitiePendingResponseModel.fromJson(map);
      // }

      // return User.fromJson(map);
    };
    httpClient.baseUrl = apiUrl + activitiePendingUrl;
    httpClient.timeout = const Duration(seconds: timeout);
  }

  Future<ActivitiePendingResponseModel> getActivitiesPending(
      {required int idPediodo,
      required int idPersonaEstudiante,
      required int idMatricula,
      required int idestudiante,
      required String token}) async {
    ////print(body);
    final response = await get(
      '?idperiodo=$idPediodo&idpersona_estudiante=$idPersonaEstudiante&idmatricula=$idMatricula&idestudiante=$idestudiante',
      headers: {
        "x-access-token": token,
      },
      // query: body
    );
    // //print(response.body);

    return response.body;
  }
}
