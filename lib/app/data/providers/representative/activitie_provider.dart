import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/representative/activitie_response_model.dart';
import 'package:elize/app/helpers/api_constants.dart';
import 'package:get/get.dart';

class ActivitieProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.defaultDecoder = (map) {
      // if (map['ok'] == true) {

      return ActivitieResponse.fromJson(map);

      // }

      // return User.fromJson(map);
    };
    httpClient.baseUrl = GlobalMemory.to.apiUrl +
        (GlobalMemory.to.isStudent ? StudentEndpoints.activities : RepresentativeEndpoints.activities);
    httpClient.timeout = const Duration(seconds: ApiConfig.timeout);
  }

  Future<ActivitieResponse> getActivitiesClass(
      {
      // required int idPeriodo,
      required int idPersonaEstudiante,
      // required int idEstudiante,
      int page = 1,
      String search = '',
      required int idClase,
      required int tipo,
      required String token}) async {
    ////print(body);
    final response = await get(
      '?idpersona_estudiante=$idPersonaEstudiante&idclase=$idClase&dato=$search&pagina=$page&tipo=$tipo',
      headers: {
        "x-access-token": token,
      },
      // query: body
    );
    // //print(response.body);

    return response.body;
  }
}
