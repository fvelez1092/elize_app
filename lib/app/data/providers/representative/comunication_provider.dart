import 'dart:convert';
import 'dart:io';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/representative/comunication_response_model.dart';
import 'package:get/get.dart';
import 'package:mime/mime.dart';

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

  Future<ComunicationResponse> postComunication(
      {required List<Map<String, int>> personas,
      required String asunto,
      required String detalle,
      required List<File> files,
      required int idPersonaEstudiante,
      required int idPersonaRepresentante,
      required int idPEriodo,
      required String token}) async {
    final data = jsonEncode({"personas": personas, "asunto": asunto, "detalle": detalle, "idperiodo": idPEriodo});

    List<MultipartFile> multipartImageList = <MultipartFile>[];
    if (files.isNotEmpty) {
      for (var i = 0; i < files.length; i++) {
        multipartImageList.add(
          MultipartFile(
            files[i],
            filename: files[i].path,
            contentType: lookupMimeType(files[i].path)!,
          ), //mapa que te devuelve el mimetype corresponddiente
        );
      }
    }

    FormData form = FormData({});
    form.fields.add(MapEntry("data", data));
    for (var element in multipartImageList) {
      form.files.add(MapEntry("files", element));
    }

    var response = await post(
      "/registrar?idpersona_estudiante=$idPersonaEstudiante&idpersona_representante=$idPersonaRepresentante",
      form,
      headers: {
        "x-access-token": token,
      },
    );
    return response.body;
  }
}
