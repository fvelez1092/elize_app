import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/personal/attendance/daily_attendance_response_model.dart';
import 'package:elize/app/helpers/api_constants.dart';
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
    httpClient.baseUrl = GlobalMemory.to.apiUrl + PersonalEndpoints.dailyAttendance;
    httpClient.timeout = const Duration(seconds: ApiConfig.timeout);
  }

  Future<DailyAttendanceResponseModel> getData(
      {required String token,
      required int idclase,
      required int idparcial,
      required int idcursoparalelo,
      required int idHora,
      required String fecha}) async {
    ////print(body);
    final response = await get(
      '?idclase=$idclase&idparcial=$idparcial&idcursoparalelo=$idcursoparalelo&fecha=$fecha&idHora=$idHora',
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
    required int idmodalidaddetalle,
    required String clase,
    required String fecha,
    required String observation,
    required int idtypeattendance,
    required bool state,
  }) async {
    ////print(body);
    var body = {
      "idclase": idclase,
      "idparcial": idparcial,
      "idcursoparalelo": idcursoparalelo,
      "idmodalidad_detalle": idmodalidaddetalle,
      "clase": clase,
      "fecha": fecha,
      "observacion": observation,
      "idtipo_asistencia": idtypeattendance,
      "estado": state,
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

  // put
  Future<DailyAttendanceResponseModel> updateAttendance({
    required List<Map<String, dynamic>>? asistencias,
    required int idclase,
    required int idparcial,
    required int idcursoparalelo,
    required String clase,
    required int idmodalidaddetalle,
    required String token,
    required bool estado,
    required int idHora,
    required int idDia,
    required String observacion,
    int? idAttendance,
    bool deleteA = false,
  }) async {
    ////print(body);
    var body = {
      "asistencias": asistencias,
      "idclase": idclase,
      "idparcial": idparcial,
      "idcursoparalelo": idcursoparalelo,
      "clase": clase,
      "idmodalidad_detalle": idmodalidaddetalle,
      "estado": estado,
      "observacion": observacion,
      "eliminar": deleteA,
      "idasistencia": idAttendance,
      "idHora": idHora,
      "idDia": idDia,
    };

    final response = await put(
      "",
      body,
      headers: {
        "x-access-token": token,
      },
    );
    return response.body;
  }
}
