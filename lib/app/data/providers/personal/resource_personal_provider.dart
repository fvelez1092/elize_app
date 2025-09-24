import 'dart:convert';
import 'dart:io';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/personal/personal_resource_response_model.dart';
import 'package:elize/app/data/models/global/my_files.dart';
import 'package:elize/app/helpers/api_constants.dart';
import 'package:get/get.dart';
import 'package:mime/mime.dart';

class PersonalResourceProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.defaultDecoder = (map) {
      return PersonalResourceResponseModel.fromJson(map);
    };

    httpClient.baseUrl = GlobalMemory.to.apiUrl + PersonalEndpoints.resources;
    httpClient.timeout = const Duration(seconds: ApiConfig.timeout);
  }

  Future<PersonalResourceResponseModel> getData({
    required String token,
    required int idclase,
    required int idparcial,
    required int idcursoparalelo,
  }) async {
    ////print(body);
    final response = await get(
      '?idclase=$idclase&idparcial=$idparcial&idcursoparalelo=$idcursoparalelo&search=edit 2',
      headers: {
        "x-access-token": token,
      },
      // query: body
    );
    // //print(response.body);

    return response.body;
  }

  Future<PersonalResourceResponseModel> createResource(
      {int? id,
      required int idParcial,
      required int idClase,
      required String nombre,
      required String detalles,
      required List<File> archivos,
      required List<MyFiles> filesOld,
      required int idPeriodo,
      required int idInstitucion,
      required String token}) async {
    ////print(body);
    final data = jsonEncode({
      "id": id,
      "idParcial": idParcial,
      "idClase": idClase,
      "nombre": nombre,
      "detalles": detalles,
      "idPeriodo": idPeriodo,
      "idInstitucion": idInstitucion,
      "archivosAnteriores": filesOld.isNotEmpty ? filesOld : null,
    });

    FormData form = FormData({});

    form.fields.add(MapEntry("data", data));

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

    for (var element in multipartImageList) {
      form.files.add(MapEntry("files", element));
    }

    if (id != null) {
      var response = await put(
        "",
        form,
        headers: {
          "x-access-token": token,
        },
      );
      return response.body;
    } else {
      var response = await post(
        "",
        form,
        headers: {
          "x-access-token": token,
        },
      );
      return response.body;
    }

    // //print(response.body);
    // return response.body;
  }

  Future<PersonalResourceResponseModel> deleteData({
    required String token,
    required int idResource,
  }) async {
    ////print(body);
    final response = await delete(
      '?id=$idResource',
      headers: {
        "x-access-token": token,
      },
      // query: body
    );
    // //print(response.body);

    return response.body;
  }
}
