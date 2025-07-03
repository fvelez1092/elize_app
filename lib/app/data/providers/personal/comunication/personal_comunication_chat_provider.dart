import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/representative/comunication/representative_comunication_respuestas_response_model.dart';
import 'package:get/get.dart';

class PersonalComunicationChatProvider extends GetConnect {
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
    httpClient.baseUrl = GlobalMemory.to.apiUrl + comunicationChatPersonalUrl;
    httpClient.timeout = const Duration(seconds: timeout);
  }

  Future<ComunicationRespuestasResponseModel> getDetailComunication(
      {required int idEncabezado,
      required int isPersonal,
      required int idemisor,
      required int idCategoria,
      required String token}) async {
    final response = await get(
      '?idEncabezado=$idEncabezado&isPersonal=$isPersonal&idCategoria=$idCategoria&idemisor=$idemisor',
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
      // required int idPersonaEstudiante,
      // required int idPersonaRepresentante,
      required int idcomunicacion,
      required int idEmisor,
      required String comentario,
      required int idRespuesta,
      required int idPersonaEstudiante,
      required int idPersonaRepresentante,
      required String token}) async {
    var body = {
      // "idpersona_estudiante": idPersonaEstudiante,
      // "idpersona_representante": idPersonaRepresentante,
      "idcomunicacion": idcomunicacion,
      "idemisor": idEmisor,
      "idPersonaEstudiante": idPersonaEstudiante,
      "idPersonaRepresentante": idPersonaRepresentante,
      "idperiodo": idPediodo,
      "comentario": comentario,
      "idrespuesta": idRespuesta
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
