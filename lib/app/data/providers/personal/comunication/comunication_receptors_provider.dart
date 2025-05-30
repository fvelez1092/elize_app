import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/personal/comunication/receptors_comunication_response_model.dart';
import 'package:get/get.dart';

class ComunicationReceptorsProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.defaultDecoder = (map) {
      // if (map['ok'] == true) {
      // return HomePersonalResponseModel.fromJson(map);
      // }

      return ReceptorsStudentResponseModel.fromJson(map);
    };
    httpClient.baseUrl = GlobalMemory.to.apiUrl;
    httpClient.timeout = const Duration(seconds: timeout);
  }

  Future<ReceptorsStudentResponseModel> getReceptorsApi({
    required String token,
    required int idperiodo,
    required int idpersona,
    required int idinstitucion,
    required int isPersonal,
  }) async {
    ////print(body);
    final response = await get(
      '$comunicationPersonalUrl/receptores?idperiodo=$idperiodo&idpersona=$idpersona&idinstitucion=$idinstitucion&isPersonal=$isPersonal',
      headers: {
        "x-access-token": token,
      },
      // query: body
    );
    // //print(response.body);
    return response.body;
  }

  Future<ReceptorsStudentResponseModel> getPersonalApi({
    required String token,
    required int idperiodo,
    required int idinstitucion,
    required int idPersonaEstudiante,
    required int idPersonaRepresentante,
  }) async {
    ////print(body);
    final response = await get(
      '$comunicationReceptorsPersonalUrl?idperiodo=$idperiodo&idinstitucion=$idinstitucion&idpersona_representante=$idPersonaRepresentante&idpersona_estudiante=$idPersonaEstudiante',
      headers: {
        "x-access-token": token,
      },
      // query: body
    );
    // //print(response.body);
    return response.body;
  }
}
