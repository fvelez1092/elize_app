import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/personal/student_pick_response_model.dart';
import 'package:get/get.dart';

class StudentPickPersonalProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.defaultDecoder = (map) {
      // if (map['ok'] == true) {
      return StudentPickResponseModel.fromJson(map);
      // }

      // return User.fromJson(map);
    };
    httpClient.baseUrl = GlobalMemory.to.apiUrl + studentPickPersonalUrl;
    httpClient.timeout = const Duration(seconds: timeout);
  }

  Future<StudentPickResponseModel> getEstudents(
      {required int idperiodo,
      required int idcursoparalelo,
      required String token}) async {
    final response = await get(
      '?idperiodo=$idperiodo&idcursoparalelo=$idcursoparalelo',
      headers: {
        "x-access-token": token,
      },
      // query: body
    );
    // //print(response.body);

    return response.body;
  }
}
