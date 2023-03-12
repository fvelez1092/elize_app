import 'package:get/get.dart';

import 'package:elize_app/app/data/models/comunication_dont_read_response_model.dart';

import 'package:elize_app/app/data/helper.dart';

class ComunicationProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.defaultDecoder = (map) {
      if (map['ok'] == true) {
        return ComunicationResponse.fromJson(map);
      }

      // return User.fromJson(map);
    };
    httpClient.baseUrl = apiUrl + comunicationUrl;
  }

  Future<ComunicationResponse> getDontReadComunication(
      {required int idPediodo,
      required int idPersonaEstudiante,
      required int idPersonaRepresentante,
      required String token}) async {
    ////print(body);
    final response = await get(
      '/no-leidas?periodo=$idPediodo&idpersona_estudiante=$idPersonaEstudiante&idpersona_representante=$idPersonaRepresentante',
      headers: {
        "x-access-token": token,
      },
      // query: body
    );
    // //print(response.body);

    return response.body;
  }
}
