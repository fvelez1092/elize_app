import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/note_response_model.dart';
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
    httpClient.baseUrl = GlobalMemory.to.apiUrl + noteUrl;
    httpClient.timeout = const Duration(seconds: timeout);
  }

  Future<NoteResponseModel> getNotes(
      {required int idPediodo,
      required int idPersonaEstudiante,
      required int idmatricula,
      required String idparcial,
      required int idmodalidadDetalle,
      required bool evaluacion,
      required bool acumulado,
      required List<List<int>> parciales,
      required String token}) async {
    ////print(body);
    final response = await get(
      '/?periodo=$idPediodo&idpersona_estudiante=$idPersonaEstudiante&idmatricula=$idmatricula&idparcial=$idparcial&idmodalidad_detalle=$idmodalidadDetalle&evaluacion=$evaluacion&acumulado=$acumulado&parciales=$parciales',

      headers: {
        "x-access-token": token,
      },
      // query: body
    );
    // //print(response.body);

    return response.body;
  }
}
