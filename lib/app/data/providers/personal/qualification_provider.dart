import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/personal/qualification_response_model.dart';
import 'package:elize/app/helpers/api_constants.dart';
import 'package:get/get.dart';

class QualificationProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.defaultDecoder = (map) {
      // if (map['ok'] == true) {
      return QualificationResponseModel.fromJson(map);
      // }

      // return User.fromJson(map);
    };
    httpClient.baseUrl = GlobalMemory.to.apiUrl + PersonalEndpoints.qualifications;
    httpClient.timeout = const Duration(seconds: ApiConfig.timeout);
  }

  Future<QualificationResponseModel> getData(
      {required String token,
      required int idactividad,
      required int idcursoparalelo}) async {
    ////print(body);
    final response = await get(
      '?idactividad=$idactividad&idcursoparalelo=$idcursoparalelo',
      headers: {
        "x-access-token": token,
      },
      // query: body
    );
    // //print(response.body);

    return response.body;
  }

  Future<QualificationResponseModel> postData({
    required String token,
    required int idactividad,
    required int idclase,
    required int idparcial,
    required List<Map<String, dynamic>> notas,
  }) async {
    ////print(body);
    var body = {
      "idclase": idclase,
      "idparcial": idparcial,
      "idactividad": idactividad,
      "notas": notas,
    };
    final response = await post(
      '',
      body,
      headers: {
        "x-access-token": token,
      },
      // query: body
    );
    // //print(response.body);

    return response.body;
  }
}
