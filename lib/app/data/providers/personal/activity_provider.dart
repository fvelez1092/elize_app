import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/personal/activity_response_model.dart';
import 'package:get/get.dart';

class ActivityProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.defaultDecoder = (map) {
      // if (map['ok'] == true) {
      return ActivityResponseModel.fromJson(map);
      // }

      // return User.fromJson(map);
    };
    httpClient.baseUrl = GlobalMemory.to.apiUrl + actividyPersonalUrl;
    httpClient.timeout = const Duration(seconds: timeout);
  }

  Future<ActivityResponseModel> getData({
    required String token,
    required int idclase,
    required int idparcial,
    required int idcursoparalelo,
  }) async {
    ////print(body);
    final response = await get(
      '?idclase=$idclase&idparcial=$idparcial&idcursoparalelo=$idcursoparalelo&search=edit 2',
      headers: {
        "x-access-token": token,
      },
      // query: body
    );
    // //print(response.body);

    return response.body;
  }

  Future<ActivityResponseModel> deleteData({
    required String token,
    required int idactividad,
  }) async {
    ////print(body);
    final response = await delete(
      '?id=$idactividad',
      headers: {
        "x-access-token": token,
      },
      // query: body
    );
    // //print(response.body);

    return response.body;
  }
}
