import 'dart:convert';
import 'dart:io';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/personal/comunication/personal_comunication_response_model.dart';
import 'package:get/get.dart';
import 'package:mime/mime.dart';

class PersonalComunicationProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.defaultDecoder = (map) {
      // if (map['ok'] == true) {
      // return HomePersonalResponseModel.fromJson(map);
      // }

      return PersonalComunicationResponseModel.fromJson(map);
    };
    httpClient.baseUrl = GlobalMemory.to.apiUrl + comunicationPersonalUrl;
    httpClient.timeout = const Duration(seconds: timeout);
  }

  Future<PersonalComunicationResponseModel> getComunications({
    required String token,
    required int idperiodo,
    required int idpersona,
    required int idinstitucion,
    required int isPersonal,
    required int categoria,
    required int tipo,
    required int prioridad,
    required int archivo,
    required int page,
    required String search,
    int? fecha,
  }) async {
    ////print(body);
    final response = await get(
      '?idperiodo=$idperiodo&idpersona=$idpersona&idinstitucion=$idinstitucion&isPersonal=$isPersonal&categoria=$categoria&tipo=$tipo&prioridad=$prioridad&archivo=$archivo&pagina=$page&dato=$search&fecha=${fecha ?? ""}',
      headers: {
        "x-access-token": token,
      },
      // query: body
    );
    // //print(response.body);
    return response.body;
  }

  Future<PersonalComunicationResponseModel> getDetailComunication(
      {required int idEncabezado,
      required int isPersonal,
      required int idemisor,
      required int idCategoria,
      required String token}) async {
    final response = await get(
      '/detalle?idEncabezado=$idEncabezado&isPersonal=$isPersonal&idCategoria=$idCategoria&idemisor=$idemisor',
      headers: {
        "x-access-token": token,
      },
      // query: body
    );
    // //print(response.body);
    return response.body;
  }

  Future<PersonalComunicationResponseModel> postComunication(
      {required int idTipo,
      required List<Map<String, int>> personas,
      required int idPrioridad,
      required String asunto,
      required String detalle,
      required List<File> files,
      required int isPersonal,
      required bool respuesta,
      required DateTime? fechaCaducidad,
      required String token}) async {
    final data = jsonEncode({
      "idTipo": idTipo,
      "personas": personas,
      "idPrioridad": idPrioridad,
      "asunto": asunto,
      "detalle": detalle,
      "respuesta": respuesta,
      "isPersonal": isPersonal,
      "fechaCaducidad": fechaCaducidad?.toIso8601String()
    });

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
      "",
      form,
      headers: {
        "x-access-token": token,
      },
    );
    return response.body;
  }

  Future<PersonalComunicationResponseModel> sendResponseComunication(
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
