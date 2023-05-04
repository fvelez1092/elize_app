import 'package:elize/app/data/models/collecting_response_model.dart';
import 'package:get/get.dart';

import 'package:elize/app/data/helper.dart';

class CollectingProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.defaultDecoder = (map) {
      // if (map['ok'] == true) {
      return CollectingResponseModel.fromJson(map);
      // }

      // return User.fromJson(map);
    };
    httpClient.baseUrl = apiUrl + collectingUrl;
    httpClient.timeout = const Duration(seconds: timeout);
  }

  Future<CollectingResponseModel> getProducts(
      {required int idPersonaEstudiante, required String token}) async {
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
