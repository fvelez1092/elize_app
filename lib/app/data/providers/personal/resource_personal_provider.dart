import 'dart:convert';
import 'dart:io';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:get/get.dart';
import 'package:mime/mime.dart';

class ResourcePersonalProvider extends GetConnect {
  @override
  void onInit() {
    // httpClient.defaultDecoder = (map) {
    //   // if (map['ok'] == true) {
    //   // return HomePersonalResponseModel.fromJson(map);
    //   // }

    //   // return User.fromJson(map);
    // };
    httpClient.baseUrl = GlobalMemory.to.apiUrl;
    httpClient.timeout = const Duration(seconds: timeout);
  }

  Future createResource(
      {required int idParcial,
      required int idClase,
      required String nombre,
      required String detalles,
      required List<File> archivos,
      required int idPeriodo,
      required int idInstitucion,
      required String token}) async {
    ////print(body);
    final data = jsonEncode({
      "idParcial": idParcial,
      "idClase": idClase,
      "nombre": nombre,
      "detalles": detalles,
      "idPeriodo": idPeriodo,
      "idInstitucion": idInstitucion,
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

    final response = await post(
      resourcePersonalUrl,
      form,
      headers: {
        "x-access-token": token,
      },
    );
    // //print(response.body);

    return response.body;
  }

  Future<Map<String, dynamic>> getActualPartial({required String token}) async {
    final response = await get(
      activePartialPersonalUrl,
      headers: {
        "x-access-token": token,
      },
    );
    // //print(response.body);

    return response.body;
  }
}
