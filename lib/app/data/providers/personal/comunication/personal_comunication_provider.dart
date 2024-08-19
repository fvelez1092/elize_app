import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/personal/comunication/personal_comunication_response_model.dart';
import 'package:get/get.dart';

class PersonalComunicationProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.defaultDecoder = (map) {
      // if (map['ok'] == true) {
      // return HomePersonalResponseModel.fromJson(map);
      // }

      return PersonalComunicationResponseModel.fromJson(map);
    };
    httpClient.baseUrl = GlobalMemory.to.apiUrl + filterComunicationPersonalUrl;
    httpClient.timeout = const Duration(seconds: timeout);
  }

  Future<PersonalComunicationResponseModel> getComunications({
    required String token,
    required int idperiodo,
    required int idpersona,
    required int idinstitucion,
    required bool isPersonal,
    required int categoria,
    required int tipo,
    required int prioridad,
    required int archivos,
    int? fecha,
  }) async {
    ////print(body);
    final response = await get(
      '?idperiodo=$idperiodo&idpersona=$idpersona&idinstitucion=$idinstitucion&isPersonal=$tipo&categoria=$categoria&tipo=$tipo&prioridad=$prioridad&archivos=$archivos&fecha=$fecha',
      headers: {
        "x-access-token": token,
      },
      // query: body
    );
    // //print(response.body);
    return response.body;
  }

  
}
