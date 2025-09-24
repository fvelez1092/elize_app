import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/personal/attendance/initial_attendance_response_model.dart';
import 'package:elize/app/helpers/api_constants.dart';
import 'package:get/get.dart';

class InitialAttendanceProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.defaultDecoder = (map) {
      // if (map['ok'] == true) {
      // return HomePersonalResponseModel.fromJson(map);
      // }

      return InitialAttendanceResponseModel.fromJson(map);
    };
    httpClient.baseUrl = GlobalMemory.to.apiUrl + PersonalEndpoints.initialAttendance;
    httpClient.timeout = const Duration(seconds: ApiConfig.timeout);
  }

  Future<InitialAttendanceResponseModel> getData({
    required String token,
    required int idclase,
    required int idparcial,
    required int idcursoparalelo,
  }) async {
    ////print(body);
    final response = await get(
      '?idclase=$idclase&idparcial=$idparcial&idcursoparalelo=$idcursoparalelo',
      headers: {
        "x-access-token": token,
      },
      // query: body
    );
    // //print(response.body);

    return response.body;
  }
}
