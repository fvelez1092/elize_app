import 'dart:convert';
import 'dart:io';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/global/my_files.dart';
import 'package:elize/app/data/models/representative/refresh_activitie_response_model.dart';
import 'package:elize/app/helpers/api_constants.dart';
import 'package:get/get.dart';
import 'package:mime/mime.dart';

class RefreshActivitieProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.defaultDecoder = (map) {
      // if (map['ok'] == true) {
      return RefreshActivitieResponseModel.fromJson(map);
      // }

      // return User.fromJson(map);
    };
    httpClient.baseUrl = GlobalMemory.to.apiUrl +
        (GlobalMemory.to.isStudent

            ? StudentEndpoints.activities
            : RepresentativeEndpoints.activities);
    httpClient.timeout = const Duration(seconds: ApiConfig.timeout);
  }

  Future<RefreshActivitieResponseModel> postActivitieFile(
      {required int idPeriodo,
      required int idPersonaEstudiante,
      required int idestudiante,
      required int idactividad,
      required int idclase,
      required int idparcial,
      required String? comentario,
      required List<File> files,
      required List<MyFiles> filesOld,
      required int idusuario,
      required int idinstitucion,
      required String token}) async {
    final data = jsonEncode({
      "idperiodo": idPeriodo,
      "idpersona_estudiante": idPersonaEstudiante,
      "idestudiante": idestudiante,
      "idactividad": idactividad,
      "idclase": idclase,
      "idparcial": idparcial,
      "comentario": comentario,
      "idusuario": idusuario,
      "idinstitucion": idinstitucion,
      "archivos_anteriores": filesOld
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
    ////print(body);
    final response = await post(
      "?idpersona_estudiante=$idPersonaEstudiante", form,
      headers: {
        "x-access-token": token,
      },
      // query: body
    );
    // //print(response.body);

    return response.body;
  }
}
