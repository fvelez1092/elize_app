import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/representative/comunication_response_model.dart';
import 'package:elize/app/data/models/representative/comunication_respuestas_response_model.dart';
import 'package:get/get.dart';

class ComunicationChatProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.defaultDecoder = (map) {
      // if (map['ok'] == true) {
      // si contiene la clave emisor
      // if (map['datos'].containsKey("emisor")) {
      //   return DetalleComunicacion.fromJson(map['datos']);
      // }
      return ComunicationRespuestasResponseModel.fromJson(map);
      // }

      // return User.fromJson(map);
    };
    httpClient.baseUrl = GlobalMemory.to.apiUrl +
        (GlobalMemory.to.isStudent ? studentComunicationUrl : comunicationChatUrl);
    httpClient.timeout = const Duration(seconds: timeout);
  }

 

  Future<ComunicationRespuestasResponseModel> getChatComplete(
      {required int idPediodo,
      required int idemisor,
      required int idPersonaEstudiante,
      required int idPersonaRepresentante,
      required int idcomunicacion,
      required String token}) async {
    ////print(body);
    final response = await get(
      '?periodo=$idPediodo&idpersona_estudiante=$idPersonaEstudiante&idpersona_representante=$idPersonaRepresentante&idcomunicacion=$idcomunicacion&idemisor=$idemisor',

      headers: {
        "x-access-token": token,
      },
      // query: body
    );
    // //print(response.body);

    return response.body;
  }

  Future<ComunicationRespuestasResponseModel> sendResponseComunication(
      {required int idPediodo,
      required int idPersonaEstudiante,
      required int idPersonaRepresentante,
      required int idcomunicacion,
      required int idEmisor,
      required String comentario,
      required String token}) async {
    var body = {
      "idpersona_estudiante": idPersonaEstudiante,
      "idpersona_representante": idPersonaRepresentante,
      "idcomunicacion": idcomunicacion,
      "idemisor": idEmisor,
      "idperiodo": idPediodo,
      "comentario": comentario
    };
    final response = await post(
      '', body,
      headers: {
        "x-access-token": token,
      },
      // query: body
    );
    // //print(response.body);

    return response.body;
  }
}
