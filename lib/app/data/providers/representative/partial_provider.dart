import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/representative/partial_response_model.dart';
import 'package:elize/app/helpers/api_constants.dart';
import 'package:get/get.dart';

class PartialProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.defaultDecoder = (map) {
      // si contiene la clave emisor
      // if (map['datos'].containsKey("emisor")) {
      //   return DetalleComunicacion.fromJson(map['datos']);
      // }
      return PartialResponseModel.fromJson(map);

      // return User.fromJson(map);
    };
    httpClient.baseUrl = GlobalMemory.to.apiUrl +
        (GlobalMemory.to.isStudent ? StudentEndpoints.partials : RepresentativeEndpoints.partials);
    httpClient.timeout = const Duration(seconds: ApiConfig.timeout);
  }

  Future<PartialResponseModel> getPartials(
      {required int idPeriodo,
      required int idPersonaEstudiante,
      required String token}) async {
    ////print(body);
    final response = await get(
      '/?periodo=$idPeriodo&idpersona_estudiante=$idPersonaEstudiante',

      headers: {
        "x-access-token": token,
      },
      // query: body
    );
    // //print(response.body);

    return response.body;
  }
}
