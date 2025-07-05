import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/personal/home_personal_response_model.dart';
import 'package:get/get.dart';

class HomePersonalProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.defaultDecoder = (map) {
      // if (map['ok'] == true) {
      return HomePersonalResponseModel.fromJson(map);
      // }

      // return User.fromJson(map);
    };
    httpClient.baseUrl = GlobalMemory.to.apiUrl + homePersonalUrl;
    httpClient.timeout = const Duration(seconds: timeout);
  }

  Future<HomePersonalResponseModel> getData(
      {required String token, required int idParcial}) async {
    ////print(body);
    final response = await get(
      '?idParcial=$idParcial',
      headers: {
        "x-access-token": token,
      },
      // query: body
    );
    // //print(response.body);

    return response.body;
  }
}
