import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/representative/expired_wallet_response_model.dart';
import 'package:elize/app/helpers/api_constants.dart';
import 'package:get/get.dart';

class ExpiredWalletProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.defaultDecoder = (map) {
      // if (map['ok'] == true) {
      return ExpiredWalletResponseModel.fromJson(map);
      // }

      // return User.fromJson(map);
    };
    httpClient.baseUrl = GlobalMemory.to.apiUrl + RepresentativeEndpoints.billing;
    httpClient.timeout = const Duration(seconds: ApiConfig.timeout);
  }

  Future<ExpiredWalletResponseModel> getExpiredWallet(
      {required String token, required int idPersonaEstudiante}) async {
    ////print(body);
    final response = await get(
      '/mostrar-cartera-vencida?idpersona_estudiante=$idPersonaEstudiante',
      headers: {
        "x-access-token": token,
      },
      // query: body
    );
    // //print(response.body);

    return response.body;
  }

  Future<ExpiredWalletResponseModel> getTotalPay(
      {required String token, required int idPersonaEstudiante}) async {
    ////print(body);
    final response = await get(
      '/mostrar-pago-total?idpersona_estudiante=$idPersonaEstudiante',
      headers: {
        "x-access-token": token,
      },
      // query: body
    );
    // //print(response.body);

    return response.body;
  }
}
