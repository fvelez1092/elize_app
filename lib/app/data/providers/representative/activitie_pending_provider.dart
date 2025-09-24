import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/representative/activitie_pending_response_model.dart';
import 'package:elize/app/helpers/api_constants.dart';
import 'package:get/get.dart';

class ActivitiePendingProvider extends GetConnect {
  @override
  void onInit() {

    httpClient.defaultDecoder = (map) {
      return ActivitiePendingResponseModel.fromJson(map);
    };

    httpClient.baseUrl = GlobalMemory.to.apiUrl +
        (GlobalMemory.to.isStudent
            ? StudentEndpoints.pendingActivities
            : RepresentativeEndpoints.pendingActivities);
            
    httpClient.timeout = const Duration(seconds: ApiConfig.timeout);
  }

  Future<ActivitiePendingResponseModel> getActivitiesPending(
      {required int idPeriodo,
      required int idPersonaEstudiante,
      required int idMatricula,
      required int idestudiante,
      required String token}) async {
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
