import 'package:get/get.dart';

import 'package:elize/app/data/helper.dart';

class PayRegisterProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.defaultDecoder = (map) {
      // if (map['ok'] == true) {
      // return ExpiredWalletResponseModel.fromJson(map);
      // }

      // return User.fromJson(map);
    };
    httpClient.baseUrl = apiUrl + collectingUrl;
    httpClient.timeout = const Duration(seconds: timeout);
  }

 
}
