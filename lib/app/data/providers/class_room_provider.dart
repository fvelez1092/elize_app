import 'package:elize/app/data/models/class_room_response_model.dart';
import 'package:get/get.dart';

import 'package:elize/app/data/helper.dart';

class ClassRoomProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.defaultDecoder = (map) {
      if (map['ok'] == true) {
        return ClassRoomResponse.fromJson(map);
      }

      // return User.fromJson(map);
    };
    httpClient.baseUrl = apiUrl + classRoomUrl;
    // timeout
    httpClient.timeout = const Duration(seconds: timeout);
  }

  Future<ClassRoomResponse> getClassRooms(
      {required int idPediodo,
      required int idPersonaEstudiante,
      required int idEstudiante,
      required String token}) async {
    ////print(body);
    final response = await get(
      '/mostrar-clases?periodo=$idPediodo&idpersona_estudiante=$idPersonaEstudiante&idestudiante=$idEstudiante',
      headers: {
        "x-access-token": token,
      },
      // query: body
    );
    // //print(response.body);

    return response.body;
  }

  
}
