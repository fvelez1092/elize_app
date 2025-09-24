import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/representative/class_room_response_model.dart';
import 'package:elize/app/helpers/api_constants.dart';
import 'package:get/get.dart';

class ClassRoomProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.defaultDecoder = (map) {
      // if (map['ok'] == true) {
      return ClassRoomResponse.fromJson(map);
      // }

      // return User.fromJson(map);
    };
    httpClient.baseUrl = GlobalMemory.to.apiUrl +
        (GlobalMemory.to.isStudent ? StudentEndpoints.classRoom : RepresentativeEndpoints.classRoom);
    // timeout
    httpClient.timeout = const Duration(seconds: ApiConfig.timeout);
  }

  Future<ClassRoomResponse> getClassRooms(
      {required int idPersonaEstudiante, required String token}) async {
    ////print(body);
    final response = await get(
      '/mostrar-clases?idpersona_estudiante=$idPersonaEstudiante',
      headers: {
        "x-access-token": token,
      },
      // query: body
    );
    // //print(response.body);

    return response.body;
  }
}
