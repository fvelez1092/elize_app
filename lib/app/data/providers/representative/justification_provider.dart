import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/global/justifications_response_model.dart';
import 'package:elize/app/data/models/global/justification_lista_models.dart';
import 'package:elize/app/helper.dart';
import 'package:get/get.dart';
import 'dart:convert';

class JustificationProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.baseUrl = GlobalMemory.to.apiUrl + justification;
    httpClient.timeout = const Duration(seconds: timeout);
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

  /// Registra una justificación para un estudiante
  /// 
  /// [lista] Campo complejo que contiene estructura de justificaciones por fecha/clase
  /// basado en la lógica JavaScript del frontend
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
  }) async {

    // Convertir lista a JSON string como en el frontend
    String listaJson = jsonEncode(lista.map((item) => item.toJson()).toList());

    var body = {
      "idpersona_estudiante": idPersonaEstudiante,
      "idcursoparalelo": idcursoparalelo,
      "idparcial": idparcial,
      "idmatricula": idmatricula,
      "idperiodo": idperiodo,
      "idtipojustificacion": idtipojustificacion,
      "descripcion": descripcion,
      "idinstitucion": idinstitucion,
      "lista": listaJson,
    };

    final response = await post(
      "/actualizar",
      body,
      headers: {
        "x-access-token": token,
      },
    );
    
    if (response.body == null) {
      throw Exception("No se recibió respuesta del servidor");
    }

    return JustificationsResponseModel.fromJson(response.body);
  }
}
