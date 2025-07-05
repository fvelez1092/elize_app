import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/representative/class_schedule_response_model.dart';
import 'package:get/get.dart';

class ClassScheduleProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.defaultDecoder = (map) {
      // if (map['ok'] == true) {
      // si contiene la clave emisor
      // if (map['datos'].containsKey("emisor")) {
      //   return DetalleComunicacion.fromJson(map['datos']);
      // }
      return ClassScheduleResponseModel.fromJson(map);
      // }

      // return User.fromJson(map);
    };
    httpClient.baseUrl = GlobalMemory.to.apiUrl +
        (GlobalMemory.to.isStudent ? studentClassSheduleUrl : classSheduleUrl);
    // httpClient.baseUrl =
    //     GlobalMemory.to.apiUrl + classSheduleUrl;
    httpClient.timeout = const Duration(seconds: timeout);
  }

  Future<ClassScheduleResponseModel> getData(
      {required int idPediodo,
      required int idcursoParalelo,
      required int idpersonEstudiante,
      required String token}) async {
    ////print(body);
    final response = await get(
      '?idperiodo=$idPediodo&idcurso_paralelo=$idcursoParalelo&idpersona_estudiante=$idpersonEstudiante',

      headers: {
        "x-access-token": token,
      },
      // query: body
    );
    // //print(response.body);

    return response.body;
  }
}
