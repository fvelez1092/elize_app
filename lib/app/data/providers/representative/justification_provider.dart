import 'dart:convert';
import 'dart:io';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/representative/justification_response_model.dart';
import 'package:get/get.dart';
import 'package:mime/mime.dart';

class JustificationProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.defaultDecoder = (map) {
      // if (map['ok'] == true) {
      return JustificationResponseModel.fromJson(map);
      // }

      // return User.fromJson(map);
    };
    httpClient.baseUrl = GlobalMemory.to.apiUrl + justification;
    // timeout
    httpClient.timeout = const Duration(seconds: timeout);
  }

  Future<JustificationResponseModel> getJustifications(
      {required int idPersonaEstudiante,
      required int idmatricula,
      required String token}) async {
    ////print(body);
    final response = await get(
      '?idpersona_estudiante=$idPersonaEstudiante&idmatricula=$idmatricula',
      headers: {
        "x-access-token": token,
      },
      // query: body
    );
    // //print(response.body);

    return response.body;
  }

  Future<JustificationResponseModel> registerJustification({
    required int idcursoparalelo,
    required int idparcial,
    required int idperiodo,
    required int idmatricula,
    required int idpersonaRepresentante,
    required int idtipojustificacion,
    required List<Map> clases,
    required List<String> fecha,
    required List<File> archivos,
    required String descripcion,
    required int idpersona,
    required int idusuario,
    required int idinstitucion,
    required int idPersonaEstudiante,
    required String token,
  }) async {
    List<MultipartFile> multipartImageList = <MultipartFile>[];
    if (archivos.isNotEmpty) {
      for (var i = 0; i < archivos.length; i++) {
        multipartImageList.add(
          MultipartFile(
            archivos[i],
            filename: archivos[i].path,
            contentType: lookupMimeType(archivos[i].path)!,
          ), //mapa que te devuelve el mimetype corresponddiente
        );
      }
    }

    FormData form = FormData({
      "idcursoparalelo": idcursoparalelo,
      "idparcial": idparcial,
      "idperiodo": idperiodo,
      "idmatricula": idmatricula,
      "idpersona_representante": idpersonaRepresentante,
      "idtipojustificacion": idtipojustificacion,
      "clases": jsonEncode(clases),
      "fecha": jsonEncode(fecha),
      "descripcion": descripcion,
      "idpersona": idpersona,
      // "idusuario": idusuario,
      "idinstitucion": idinstitucion,
    });
    for (var element in multipartImageList) {
      form.files.add(MapEntry("archivos", element));
    }

    var response = await post(
      "/actualizar?idpersona_estudiante=$idPersonaEstudiante",
      form,
      headers: {
        "x-access-token": token,
      },
    );
    return response.body;
  }
}
