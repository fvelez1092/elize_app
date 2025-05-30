import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/representative/comunication_response_model.dart';
import 'package:get/get.dart';

class ComunicationProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.defaultDecoder = (map) {
      // if (map['ok'] == true) {
      // si contiene la clave emisor
      // if (map['datos'].containsKey("emisor")) {
      //   return DetalleComunicacion.fromJson(map['datos']);
      // }
      return ComunicationResponse.fromJson(map);
      // }

      // return User.fromJson(map);
    };
    httpClient.baseUrl =
        GlobalMemory.to.apiUrl + (GlobalMemory.to.isStudent ? studentComunicationUrl : comunicationUrl);
    httpClient.timeout = const Duration(seconds: timeout);
  }

  Future<ComunicationResponse> getDontReadComunication({
    required int idPersonaEstudiante,
    required int idPersonaRepresentante,
    required String token,
  }) async {
    ////print(body);
    final response = await get(
      '/no-leidas?idpersona_estudiante=$idPersonaEstudiante&idpersona_representante=$idPersonaRepresentante',
      headers: {
        "x-access-token": token,
      },
      // query: body
    );
    // //print(response.body);

    return response.body;
  }

  Future<ComunicationResponse> getComunications(
      {required int idPersonaEstudiante,
      required int idPersonaRepresentante,
      required int tipo,
      required int page,
      String search = '',
      required String token}) async {
    ////print(body);
    final response = await get(
      '/todas?&idpersona_estudiante=$idPersonaEstudiante&idpersona_representante=$idPersonaRepresentante&pagina=$page&dato=$search&tipo=$tipo',

      headers: {
        "x-access-token": token,
      },
      // query: body
    );
    // //print(response.body);

    return response.body;
  }

  Future<ComunicationResponse> getDetalle(
      {required int idPediodo,
      // required int idemisor,
      required int idPersonaEstudiante,
      required int idPersonaRepresentante,
      required int idcomunicacion,
      required String token}) async {
    ////print(body);
    final response = await get(
      '/ver-detalle-comunicacion?periodo=$idPediodo&idpersona_estudiante=$idPersonaEstudiante&idpersona_representante=$idPersonaRepresentante&idcomunicacion=$idcomunicacion',

      headers: {
        "x-access-token": token,
      },
      // query: body
    );
    // //print(response.body);

    return response.body;
  }

  Future<ComunicationResponse> sendResponseComunication(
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
      '/respuesta', body,
      headers: {
        "x-access-token": token,
      },
      // query: body
    );
    // //print(response.body);

    return response.body;
  }
}
