import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/personal/attendance/daily_attendance_response_model.dart';
import 'package:get/get.dart';

class DailyAttendanceProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.defaultDecoder = (map) {
      // if (map['ok'] == true) {
      // return HomePersonalResponseModel.fromJson(map);
      // }

      return DailyAttendanceResponseModel.fromJson(map);
    };
    httpClient.baseUrl = GlobalMemory.to.apiUrl + dailyAttendancePersonalUrl;
    httpClient.timeout = const Duration(seconds: timeout);
  }

  Future<DailyAttendanceResponseModel> getData(
      {required String token,
      required int idclase,
      required int idparcial,
      required int idcursoparalelo,
      required String fecha}) async {
    ////print(body);
    final response = await get(
      '?idclase=$idclase&idparcial=$idparcial&idcursoparalelo=$idcursoparalelo&fecha=$fecha',
      headers: {
        "x-access-token": token,
      },
      // query: body
    );
    // //print(response.body);
    return response.body;
  }

  Future<DailyAttendanceResponseModel> createAttendance({
    required String token,
    required int idclase,
    required int idparcial,
    required int idcursoparalelo,
    required String fecha,
  }) async {
    ////print(body);
    var body = {
      "idclase": idclase,
      "idparcial": idparcial,
      "idcursoparalelo": idcursoparalelo,
      "fecha": fecha,
    };
    final response = await post(
      "",
      // '?idclase=$idclase&idparcial=$idparcial&idcursoparalelo=$idcursoparalelo&fecha=$fecha',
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
