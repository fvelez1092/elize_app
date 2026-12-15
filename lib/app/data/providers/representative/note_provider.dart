import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/representative/note_response_model.dart';
import 'package:elize/app/helpers/api_constants.dart';
import 'package:flutter/foundation.dart' show debugPrint, kDebugMode;
import 'package:get/get.dart';

class NoteProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.defaultDecoder = (map) {
      // si contiene la clave emisor
      // if (map['datos'].containsKey("emisor")) {
      //   return DetalleComunicacion.fromJson(map['datos']);
      // }
      return NoteResponseModel.fromJson(map);

      // return User.fromJson(map);
    };
    httpClient.baseUrl = GlobalMemory.to.apiUrl +
        (GlobalMemory.to.isStudent
            ? StudentEndpoints.notes
            : RepresentativeEndpoints.notes);
    httpClient.timeout = const Duration(seconds: ApiConfig.timeout);
  }

  Future<NoteResponseModel> getNotes(
      {required int idPeriodo,
      required int idPersonaEstudiante,
      required int idmatricula,
      required String idparcial,
      required int idmodalidadDetalle,
      required String tipo,
      required String token}) async {
    ////print(body);
    final response = await get(
      '/?',
      query: {
        'periodo': idPeriodo.toString(),
        'idpersona_estudiante': idPersonaEstudiante.toString(),
        'idmatricula': idmatricula.toString(),
        'idparcial': idparcial,
        'idmodalidad_detalle': idmodalidadDetalle.toString(),
        'tipo': tipo,
      },
      headers: {
        "x-access-token": token,
      },
      // query: body
    );
    // //print(response.body);

    return response.body;
  }

  Future<PreviewQualificationResponseModel> getPreviewNotes({
    required int idMatricula,
    required int idParcial,
    required int idPersonaEstudiante,
    required int idmodalidadDetalle,
    required String token,
  }) async {
    final query = <String, String>{
      'idmatricula': idMatricula.toString(),
      'idparcial': idParcial.toString(),
      'idpersona_estudiante': idPersonaEstudiante.toString(),
      'idmodalidad_detalle': idmodalidadDetalle.toString(),
    };
    final url = '${GlobalMemory.to.apiUrl}'
        '${RepresentativeEndpoints.previewNotes}';

    if (kDebugMode) {
      debugPrint('[QUALIFICATION_PREVIEW] GET $url query=$query');
    }

    final response = await get<PreviewQualificationResponseModel>(
      url,
      query: query,
      headers: {
        'x-access-token': token,
      },
      decoder: (data) {
        return PreviewQualificationResponseModel.fromJson(data);
      },
    );

    final responseBody = response.bodyString?.trim();
    if (kDebugMode) {
      debugPrint(
        '[QUALIFICATION_PREVIEW] HTTP ${response.statusCode} '
        'body=${responseBody == null || responseBody.isEmpty ? response.body : responseBody}',
      );
    }

    if (!response.isOk || response.body == null) {
      final serverDetails = responseBody?.isNotEmpty == true
          ? responseBody
          : response.body?.observacion?.toString();
      throw Exception(
        'Calificaciones preview HTTP ${response.statusCode}: '
        '${response.statusText ?? 'sin respuesta del servidor'}'
        '${serverDetails == null || serverDetails.isEmpty ? '' : ' - $serverDetails'}',
      );
    }

    return response.body!;
  }
}
