import 'package:get/get.dart';

import 'package:elize/app/data/models/comunication_response_model.dart';

import 'package:elize/app/data/helper.dart';

class ComunicationProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.defaultDecoder = (map) {
      if (map['ok'] == true) {
        // si contiene la clave emisor
        // if (map['datos'].containsKey("emisor")) {
        //   return DetalleComunicacion.fromJson(map['datos']);
        // }
        return ComunicationResponse.fromJson(map);
      }

      // return User.fromJson(map);
    };
    httpClient.baseUrl = apiUrl + comunicationUrl;
    httpClient.timeout = const Duration(seconds: timeout);
  }

  Future<ComunicationResponse> getDontReadComunication(
      {required int idPediodo,
      required int idPersonaEstudiante,
      required int idPersonaRepresentante,
      required String token}) async {
    ////print(body);
    final response = await get(
      '/no-leidas?periodo=$idPediodo&idpersona_estudiante=$idPersonaEstudiante&idpersona_representante=$idPersonaRepresentante',
      headers: {
        "x-access-token": token,
      },
      // query: body
    );
    // //print(response.body);

    return response.body;
  }

  Future<ComunicationResponse> getComunication(
      {required int idPediodo,
      required int idPersonaEstudiante,
      required int idPersonaRepresentante,
      required int page,
      String search = '',
      required String token}) async {
    ////print(body);
    final response = await get(
      '/todas?periodo=$idPediodo&idpersona_estudiante=$idPersonaEstudiante&idpersona_representante=$idPersonaRepresentante&pagina=$page&dato=$search',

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
}
