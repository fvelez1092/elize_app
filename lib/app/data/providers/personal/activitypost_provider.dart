import 'dart:convert';
import 'dart:io';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/global/my_files.dart';
import 'package:elize/app/helpers/api_constants.dart';
import 'package:get/get.dart';
import 'package:mime/mime.dart';

class CreateActivityProvider extends GetConnect {
  @override
  void onInit() {
    // httpClient.defaultDecoder = (map) {
    //   // if (map['ok'] == true) {
    //   // return HomePersonalResponseModel.fromJson(map);
    //   // }

    //   // return User.fromJson(map);
    // };
    httpClient.baseUrl = GlobalMemory.to.apiUrl + PersonalEndpoints.activities;
    httpClient.timeout = const Duration(seconds: ApiConfig.timeout);
  }

  Future createActivitie(
      {int? id,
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
      // comunicado,
      // required String idTipoComunicacion,
      required String? idEstudiantes,
      required int idPeriodo,
      required int idInstitucion,
      required String token}) async {
    ////print(body);
    final data = jsonEncode({
      "id": id,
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
      // "comunicado": comunicado,
      // "idTipoComunicacion": idTipoComunicacion,
      "idEstudiantes": idEstudiantes,
      "idPeriodo": idPeriodo,
      "idInstitucion": idInstitucion,
      "archivos_anteriores": filesOld.isNotEmpty ? filesOld[0] : null,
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
}
