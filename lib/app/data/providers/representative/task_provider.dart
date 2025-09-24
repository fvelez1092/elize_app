import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/representative/activitie_response_model.dart';
import 'package:elize/app/helpers/api_constants.dart';
import 'package:get/get.dart';

class TaskProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.defaultDecoder = (map) {
      // if (map['ok'] == true) {
      // try {
      return ActivitieResponse.fromJson(map);

      // }

      // return User.fromJson(map);
    };
    httpClient.baseUrl = GlobalMemory.to.apiUrl +
        (GlobalMemory.to.isStudent ? StudentEndpoints.tasks : RepresentativeEndpoints.tasks);
    httpClient.timeout = const Duration(seconds: ApiConfig.timeout);
  }

  Future<ActivitieResponse> getTask(
      {
      // required int idPeriodo,
      required int idPersonaEstudiante,
      // required int idEstudiante,
      required int tipo,
      int page = 1,
      String search = '',
      int? idClase,
      required String token}) async {
    ////print(body);
    final response = await get(
      '?idpersona_estudiante=$idPersonaEstudiante&dato=$search&pagina=$page&tipo=$tipo&idclase=${idClase ?? ''}',
      headers: {
        "x-access-token": token,
      },
      // query: body
    );
    // //print(response.body);

    return response.body;
  }
}
