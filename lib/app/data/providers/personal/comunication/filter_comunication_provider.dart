import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/personal/comunication/filter_comunication_response_model.dart';
import 'package:get/get.dart';

class FilterComunicationProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.defaultDecoder = (map) {
      // if (map['ok'] == true) {
      // return HomePersonalResponseModel.fromJson(map);
      // }

      return FilterComunicationResponseModel.fromJson(map);
    };
    httpClient.baseUrl = GlobalMemory.to.apiUrl + filterComunicationPersonalUrl;
    httpClient.timeout = const Duration(seconds: timeout);
  }

  Future<FilterComunicationResponseModel> getFiltros({required String token, required int idinstitucion}) async {
    ////print(body);
    final response = await get(
      '/filtros?idinstitucion=$idinstitucion',
      headers: {
        "x-access-token": token,
      },
      // query: body
    );
    // //print(response.body);
    return response.body;
  }
}
