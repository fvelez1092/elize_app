import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/representative/room_class_resume_response_model.dart';
import 'package:elize/app/helpers/api_constants.dart';
import 'package:get/get.dart';

class RoomClassResumeProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.defaultDecoder = (map) {
      // if (map['ok'] == true) {
      return ClassRoomResumeResponseModel.fromJson(map);
      // }

      // return User.fromJson(map);
    };
    httpClient.baseUrl = GlobalMemory.to.apiUrl +
        (GlobalMemory.to.isStudent
            ? StudentEndpoints.classRoomResume
            : RepresentativeEndpoints.classRoomResume);
    // timeout
    httpClient.timeout = const Duration(seconds: ApiConfig.timeout);
  }

  Future<ClassRoomResumeResponseModel> getResume(
      {required int idPersonaEstudiante,
      required int idCurso,
      required String token}) async {
    ////print(body);
    final response = await get(
      '?idpersona_estudiante=$idPersonaEstudiante&idclase=$idCurso',
      headers: {
        "x-access-token": token,
      },
      // query: body
    );
    // //print(response.body);

    return response.body;
  }
}
