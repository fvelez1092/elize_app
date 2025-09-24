import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/global/justifications_response_model.dart';
import 'package:elize/app/data/models/global/justification_lista_models.dart';
import 'package:elize/app/helpers/api_constants.dart';
import 'package:get/get.dart';
import 'dart:convert';
import 'dart:io';
import 'package:elize/app/helpers/logger_profile.dart';
import 'package:mime/mime.dart';

  final logger = getLogger('JustificationProvider');

class JustificationProvider extends GetConnect {
  
  @override
  void onInit() {
    httpClient.baseUrl = GlobalMemory.to.apiUrl + RepresentativeEndpoints.justifications;
    httpClient.timeout = const Duration(seconds: ApiConfig.timeout);
  }
  
  /// Obtiene las justificaciones de un estudiante
  Future<JustificationsResponseModel> getJustifications({
    required int idPeriodo,
    required int idCursoParalelo,
    required int idParcial,
    required int idMatricula,
    required int idPersonaEstudiante,
    required String token
  }) async {
    
    final response = await get(
      '?idperiodo=$idPeriodo&idcursoparalelo=$idCursoParalelo&idparcial=$idParcial&idmatricula=$idMatricula&idpersona_estudiante=$idPersonaEstudiante',
      headers: {
        "x-access-token": token,
      },
    );

    if (response.body == null) {
      throw Exception("No se recibió respuesta del servidor");
    }

    return JustificationsResponseModel.fromJson(response.body);
  }

  /// Obtiene los parciales existentes de un periodo
  Future<ParcialesResponseModel> getParciales({
    required int idCursoParalelo,
    required int idMatricula,
    required int idPeriodo,
    required int idPersonaEstudiante,
    required String token,
  }) async {
    final response = await get(
      '/parciales?idperiodo=$idPeriodo&idcursoparalelo=$idCursoParalelo&idmatricula=$idMatricula&idpersona_estudiante=$idPersonaEstudiante',
      headers: {
        "x-access-token": token,
      },
    );

    if (response.body == null) {
      throw Exception("No se recibió respuesta del servidor");
    }

    return ParcialesResponseModel.fromJson(response.body);
  }

  /// Registra una justificación para un estudiante con archivos adjuntos opcionales
  /// 
  /// [lista] Campo complejo que contiene estructura de justificaciones por fecha/clase
  /// [files] Lista opcional de archivos para adjuntar a la justificación
  /// 
  /// Returns [JustificationsResponseModel] con el resultado de la creación
  Future<JustificationsResponseModel> registerJustification({
    required int idPersonaEstudiante,
    required int idcursoparalelo,
    required int idparcial,
    required int idmatricula,
    required int idperiodo,
    required int idtipojustificacion,
    required String descripcion,
    required int idinstitucion,
    required String token,
    required List<JustificationListaItem> lista,
    List<File>? files, // Agregar parámetro opcional para archivos
  }) async {

    // Crear FormData correctamente con GetX
    final data = {
      "idcursoparalelo": idcursoparalelo,
      "idparcial": idparcial,
      "idmatricula": idmatricula,
      "idperiodo": idperiodo,
      "idtipojustificacion": idtipojustificacion,
      "descripcion": descripcion,
      "idinstitucion": idinstitucion,
      "lista": lista.map((item) => item.toJson()).toList(),
    };

    FormData form = FormData({});

    for (var key in data.keys.toList()) {
      var value = data[key];
      if (value is String) {
        // Si es String, agregar directamente
        form.fields.add(MapEntry(key, value));
      } else {
        // Si no es String (int, List, etc.), convertir a JSON
        form.fields.add(MapEntry(key, jsonEncode(value)));
      }
    }

    // Procesar archivos adjuntos
    List<MultipartFile> multipartImageList = <MultipartFile>[];
    if (files != null && files.isNotEmpty) {
      for (var i = 0; i < files.length; i++) {
        multipartImageList.add(
          MultipartFile(
            files[i],
            filename: files[i].path,
            contentType: lookupMimeType(files[i].path)!,
          ),
        );
      }
    }

    // Archivos adjuntos
    for (int i = 0; i < multipartImageList.length; i++) {
      form.files.add(MapEntry("archivos", multipartImageList[i])); // Cambio: files[] en lugar de archivos[]
    }

    final response = await post(
      "/actualizar?idpersona_estudiante=$idPersonaEstudiante",
      form,
      headers: {
        "x-access-token": token
      },
    );
    
    if (response.body == null) {
      throw Exception("No se recibió respuesta del servidor");
    }

    return JustificationsResponseModel.fromJson(response.body);
  }
}
