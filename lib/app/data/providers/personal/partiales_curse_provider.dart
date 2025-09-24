import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/personal/partial_curse_response_model.dart';
import 'package:elize/app/helpers/api_constants.dart';
import 'package:get/get.dart';

class PartialCurseProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.defaultDecoder = (map) {
      // if (map['ok'] == true) {
      // print(map);
      return PartialCurseResponseModel.fromJson(map);
      // }

      // return User.fromJson(map);
    };
    httpClient.baseUrl = GlobalMemory.to.apiUrl + PersonalEndpoints.partialCourse;
    httpClient.timeout = const Duration(seconds: ApiConfig.timeout);
  }

  Future<PartialCurseResponseModel> getData(
      {required String token, int? idParcial}) async {
    ////print(body);
    final response = await get(
      '?idParcial=${idParcial ?? ""}',
      headers: {
        "x-access-token": token,
      },
      // query: body
    );
    // //print(response.body);

    return response.body;
  }
}
