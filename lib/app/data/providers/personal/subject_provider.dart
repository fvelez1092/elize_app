import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/personal/personal_subject_response_model.dart';
import 'package:get/get.dart';

class SubjectProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.defaultDecoder = (map) {
      // if (map['ok'] == true) {
      return PersonalSubjectResponseModel.fromJson(map);
      // }

      // return User.fromJson(map);
    };
    httpClient.baseUrl = GlobalMemory.to.apiUrl + subjectPersonalUrl;
    httpClient.timeout = const Duration(seconds: timeout);
  }

  Future<PersonalSubjectResponseModel> getData({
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
