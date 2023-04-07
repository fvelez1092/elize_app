import 'dart:convert';
import 'dart:io';

import 'package:elize/app/data/models/refresh_activitie_response_model.dart';
import 'package:get/get.dart';
import 'package:mime/mime.dart';
import 'package:elize/app/data/helper.dart';

class RefreshActivitieProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.defaultDecoder = (map) {
      // if (map['ok'] == true) {
      return RefreshActivitieResponseModel.fromJson(map);
      // }

      // return User.fromJson(map);
    };
    httpClient.baseUrl = apiUrl + refreshActivitieUrl;
  }

  Future<RefreshActivitieResponseModel> postActivitieFile(
      {required int idPediodo,
      required int idPersonaEstudiante,
      required int idestudiante,
      required int idactividad,
      required int idclase,
      required int idparcial,
      required String? comentario,
      required List<File>? files,
      required int idusuario,
      required int idinstitucion,
      required String token}) async {
    List<MultipartFile> multipartImageList = <MultipartFile>[];
    if (files != null) {
      for (var i = 0; i < files.length; i++) {
        multipartImageList.add(
          MultipartFile(files[i],
              filename: files[i].path,
              contentType: lookupMimeType(files[i]
                  .path)!), //mapa que te devuelve el mimetype corresponddiente
        );
      }
    }

    final data = jsonEncode({
      "idperiodo": idPediodo,
      "idpersona_estudiante": idPersonaEstudiante,
      "idestudiante": idestudiante,
      "idactividad": idactividad,
      "idclase": idclase,
      "idparcial": idparcial,
      "comentario": comentario,
      "idusuario": idusuario,
      "idinstitucion": idinstitucion,
    });
    FormData form = FormData({});
    form.fields.add(MapEntry("data", data));
    for (var element in multipartImageList) {
      form.files.add(MapEntry("files", element));
    }
    ////print(body);
    final response = await post(
      "", form,
      headers: {
        "x-access-token": token,
      },
      // query: body
    );
    // //print(response.body);

    return response.body;
  }
}
