import 'dart:convert';
import 'dart:io';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/personal/activity_response_model.dart';
import 'package:elize/app/data/models/representative/activitie_response_model.dart';
import 'package:get/get.dart';
import 'package:mime/mime.dart';

class ActivityProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.defaultDecoder = (map) {
      // if (map['ok'] == true) {
      return ActivityResponseModel.fromJson(map);
      // }

      // return User.fromJson(map);
    };
    httpClient.baseUrl = GlobalMemory.to.apiUrl + activityPersonalUrl;
    httpClient.timeout = const Duration(seconds: timeout);
  }

  Future<ActivityResponseModel> getData({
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

  // crear o Modificar
  Future<ActivityResponseModel> createActivitie(
      {int? id,
      required bool estado,
      required List<MyFiles> filesOld,
      required int idParcial,
      required String modalidad,
      required int idClase,
      required String clase,
      required int idCursoParalelo,
      required String curso,
      required int idParametroCalificacion,
      required String parametro,
      required int? idModoCalificacion,
      required bool mostrarAgenda,
      required bool enviarComunicacion,
      required bool establecerFechaEntrega,
      required String? fechaEntrega,
      required String nombreActividad,
      required File? archivoInstruccion,
      required String instruccionesActividad,
      required bool calificar,
      required bool mostrarCalificacion,
      required bool archivos,
      required bool comentarios,
      required bool? programar,
      required String? fechaProgramacion,
      bool? comunicado,
      // required String idTipoComunicacion,
      required String? idEstudiantes,
      required int idPeriodo,
      required int idInstitucion,
      required String token}) async {
    ////print(body);
    final data = jsonEncode({
      "id": id,
      "estado": estado,
      "idParcial": idParcial,
      "modalidad": modalidad,
      "idClase": idClase,
      "clase": clase,
      "idCursoParalelo": idCursoParalelo,
      "curso": curso,
      "idParametroCalificacion": idParametroCalificacion,
      "parametro": parametro,
      "idModoCalificacion": idModoCalificacion,
      "mostrarAgenda": mostrarAgenda,
      "enviarComunicacion": enviarComunicacion,
      "establecerFechaEntrega": establecerFechaEntrega,
      "fechaEntrega": fechaEntrega,
      "nombreActividad": nombreActividad,
      // "archivoInstruccion": archivoInstruccion,
      "instruccionesActividad": instruccionesActividad,
      "calificar": calificar,
      "mostrarCalificacion": mostrarCalificacion,
      "archivos": archivos,
      "comentarios": comentarios,
      "programar": programar,
      "fechaProgramacion": fechaProgramacion,
      "comunicado": comunicado,
      // "idTipoComunicacion": idTipoComunicacion,
      "idEstudiantes": idEstudiantes,
      "idPeriodo": idPeriodo,
      "idInstitucion": idInstitucion,
      "archivosAnteriores": filesOld.isNotEmpty ? filesOld[0] : null,
    });

    FormData form = FormData({});

    form.fields.add(MapEntry("data", data));

    if (archivoInstruccion != null) {
      form.files.add(MapEntry(
          "files",
          MultipartFile(
            archivoInstruccion,
            filename: archivoInstruccion.path,
            contentType: lookupMimeType(archivoInstruccion.path)!,
          )));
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
  }

  Future<ActivityResponseModel> deleteData({
    required String token,
    required int idactividad,
  }) async {
    ////print(body);
    final response = await delete(
      '?id=$idactividad',
      headers: {
        "x-access-token": token,
      },
      // query: body
    );
    // //print(response.body);

    return response.body;
  }
}
