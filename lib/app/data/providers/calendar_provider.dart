import 'package:elize/app/data/models/calendar_model_response.dart';
import 'package:get/get.dart';

import 'package:elize/app/data/helper.dart';

class CalendarProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.defaultDecoder = (map) {
      // if (map['ok'] == true) {
      return CalendarResponseModel.fromJson(map);
      // }

      // return User.fromJson(map);
    };
    httpClient.baseUrl = apiUrl + calendarUrl;
    httpClient.timeout = const Duration(seconds: timeout);
  }

  Future<CalendarResponseModel> getEvents(
      {required int idPediodo,
      required int idPersonaEstudiante,
      required String token}) async {
    ////print(body);
    final response = await get(
      '?periodo=$idPediodo&idpersona_estudiante=$idPersonaEstudiante',
      headers: {
        "x-access-token": token,
      },
      // query: body
    );
    // //print(response.body);

    return response.body;
  }
}
