import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/representative/total_home_response_model.dart';
import 'package:elize/app/helpers/api_constants.dart';
import 'package:get/get.dart';

class TotalHomeProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.defaultDecoder = (map) {
      // if (map['ok'] == true) {
      return TotalHomeResponseModel.fromJson(map);
      // }

      // return User.fromJson(map);
    };
    httpClient.baseUrl = GlobalMemory.to.apiUrl +
        (GlobalMemory.to.isStudent ? "/estudiante" : "");
    httpClient.timeout = const Duration(seconds: ApiConfig.timeout);
  }

  Future<TotalHomeResponseModel> getTotal(
      {required String token, required int idPersonaEstudiante}) async {
    ////print(body);
    final response = await get(
      '/principal?idpersona_estudiante=$idPersonaEstudiante',
      headers: {
        "x-access-token": token,
      },
      // query: body
    );
    // //print(response.body);

    return response.body;
  }
}
