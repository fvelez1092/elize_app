import 'package:elize/app/data/models/bank_response_model.dart';
import 'package:get/get.dart';

import 'package:elize/app/data/helper.dart';

class BankProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.defaultDecoder = (map) {
      // if (map['ok'] == true) {
      return BankResponseModel.fromJson(map);
      // }

      // return User.fromJson(map);
    };
    httpClient.baseUrl = apiUrl + collectingUrl;
    httpClient.timeout = const Duration(seconds: timeout);
  }

 Future<BankResponseModel> getbanks(
      {required String token}) async {
    ////print(body);
    final response = await get(
      '/mostrar-bancos',
      headers: {
        "x-access-token": token,
      },
      // query: body
    );
    // //print(response.body);

    return response.body;
  }
  
}
