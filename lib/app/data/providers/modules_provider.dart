import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/global/modules_response_model.dart';
import 'package:elize/app/helpers/api_constants.dart';
import 'package:get/get.dart';

class ModulesProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.defaultDecoder = (map) {
      // if (map['ok'] == true) {;
      return ModulesResponse.fromJson(map);
      // }

      // return User.fromJson(map);
    };
    // httpClient.baseUrl = GlobalMemory.to.apiUrl + userUrl;
    httpClient.timeout = const Duration(seconds: ApiConfig.timeout);
  }

  Future<ModulesResponse> getModules({
    required int idinstitucion,
    required int idtipoAcceso,
    required String tipoAcceso,
    required int idpersona,
    required int idperiodo,
    required int? idpersonaEstudiante,
    required int? idRol,
    String accedioLogin = 'no',
    // required String plataforma,
    String? serie,
  }) async {
    var body = {
      "idinstitucion": idinstitucion,
      "idtipo_acceso": idtipoAcceso,
      "tipo_acceso": tipoAcceso,
      "idpersona": idpersona,
      "idperiodo": idperiodo,
      "idpersona_estudiante": idpersonaEstudiante,
      "idrol": idRol,
      "plataforma": "MÓVIL",
      "serie": serie,
      "accedio_login": accedioLogin,
    };

    final response =
        await post('${GlobalMemory.to.apiUrl + RepresentativeEndpoints.user}/iniciar_modulos', body);

    return response.body;
  }
}
