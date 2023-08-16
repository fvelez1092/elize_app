import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/justification_response_model.dart';
import 'package:get/get.dart';

class JustificationProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.defaultDecoder = (map) {
      // if (map['ok'] == true) {
      return JustificationResponseModel.fromJson(map);
      // }

      // return User.fromJson(map);
    };
    httpClient.baseUrl = apiUrl + justification;
    // timeout
    httpClient.timeout = const Duration(seconds: timeout);
  }

  Future<JustificationResponseModel> getJustifications(
      {required int idPersonaEstudiante, required int idmatricula, required String token}) async {
    ////print(body);
    final response = await get(
      '?idpersona_estudiante=$idPersonaEstudiante&idmatricula=$idmatricula',
      headers: {
        "x-access-token": token,
      },
      // query: body
    );
    // //print(response.body);

    return response.body;
  }
}
