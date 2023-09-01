import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/collecting_response_model.dart';
import 'package:get/get.dart';

class CollectingProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.defaultDecoder = (map) {
      // if (map['ok'] == true) {
      return CollectingResponseModel.fromJson(map);
      // }

      // return User.fromJson(map);
    };
    httpClient.baseUrl = GlobalMemory.to.apiUrl + collectingUrl;
    httpClient.timeout = const Duration(seconds: timeout);
  }

  Future<CollectingResponseModel> getProducts({required String token, required int idPersonaEstudiante}) async {
    ////print(body);
    final response = await get(
      '/mostrar-deudas?idpersona_estudiante=$idPersonaEstudiante',
      headers: {
        "x-access-token": token,
      },
      // query: body
    );
    // //print(response.body);

    return response.body;
  }
}
