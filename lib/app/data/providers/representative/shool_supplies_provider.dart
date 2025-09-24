import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/representative/school_supplies_response_model.dart';
import 'package:elize/app/helpers/api_constants.dart';
import 'package:get/get.dart';

class SchoolSuppliesProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.defaultDecoder = (map) {
      // if (map['ok'] == true) {
      // si contiene la clave emisor
      // if (map['datos'].containsKey("emisor")) {
      //   return DetalleComunicacion.fromJson(map['datos']);
      // }
      return SchoolSuppliesResponseModel.fromJson(map);
      // }

      // return User.fromJson(map);
    };
    httpClient.baseUrl = GlobalMemory.to.apiUrl +
        (GlobalMemory.to.isStudent
            ? StudentEndpoints.schoolSupplies
            : RepresentativeEndpoints.schoolSupplies);
    httpClient.timeout = const Duration(seconds: ApiConfig.timeout);
  }

  Future<SchoolSuppliesResponseModel> getData(
      {required int idPeriodo,
      required int idcursoParalelo,
      required int idpersonEstudiante,
      required String token}) async {
    ////print(body);
    final response = await get(
      '?idperiodo=$idPeriodo&idcurso_paralelo=$idcursoParalelo&idpersona_estudiante=$idpersonEstudiante',

      headers: {
        "x-access-token": token,
      },
      // query: body
    );
    // //print(response.body);

    return response.body;
  }
}
