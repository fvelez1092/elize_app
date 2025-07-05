import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/representative/login_response_model.dart';
import 'package:get/get.dart';
import 'package:password_hash_plus/password_hash_plus.dart';

class UserProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.defaultDecoder = (map) {
      // print(map);
      return LoginResponse.fromJson(map);

      // return User.fromJson(map);
    };
    httpClient.timeout = const Duration(seconds: timeout);
  }

  Future<LoginResponse> login({required email, required password}) async {
    final body = {
      'cedula': email,
      // encrip password sha256
      'contrasena': sha256.convert(password.codeUnits).toString(),
    };
    ////print(body);
    final response =
        await post('${GlobalMemory.to.apiUrl + userUrl}/acceder', body);
    // //print(response.body);

    return response.body;
  }

  Future<void> logout({
    required int idinstitucion,
    required int idpersona,
    required String serie,
    required String token,
  }) async {
    // await post('${GlobalMemory.to.apiUrl + userUrl + (GlobalMemory.to.isPersonal ? "/personal" :GlobalMemory.to.isStudent ? "/estudiante" : "")}/salir', {
    await post(
        '${GlobalMemory.to.apiUrl + (GlobalMemory.to.isStudent ? studentUserUrl : userUrl)}/salir',
        {
          'idinstitucion': idinstitucion,
          'idpersona': idpersona,
          'idpersona_estudiante': GlobalMemory.to.isStudent ? idpersona : null,
          'serie': serie,
        },
        headers: {
          "x-access-token": token,
        });
  }

  Future<void> saveError({
    required String proceso,
    required String action,
    required String messageError,
    required String token,
  }) async {
    post('${GlobalMemory.to.apiUrl + userUrl}/errores', {
      'proceso': proceso,
      'action': action,
      'message_error': messageError,
    }, headers: {
      "x-access-token": token,
    });
  }

  Future<LoginResponse> resetPassword({required email}) async {
    final body = {
      'cedula': email,
    };
    ////print(body);
    final response = await post(
        '${GlobalMemory.to.apiUrl + userUrl}/recuperar-contrasena', body);
    // //print(response.body);

    return response.body;
  }

  Future<LoginResponse> changePassword({
    required int idpersona,
    required String oldPassword,
    required String newPassword,
    required String repitaContrasena,
    required int idinstitucion,
  }) async {
    final body = {
      'idpersona': idpersona,
      'contrasena_actual': sha256.convert(oldPassword.codeUnits).toString(),
      'nueva_contrasena': sha256.convert(newPassword.codeUnits).toString(),
      'repita_contrasena':
          sha256.convert(repitaContrasena.codeUnits).toString(),
      'idinstitucion': idinstitucion,
    };
    ////print(body);
    final response = await post(
        '${GlobalMemory.to.apiUrl + userUrl}/cambiar_contrasena', body);
    // //print(response.body);

    return response.body;
  }

  Future<LoginResponse> setSuggesst(
      {required int idpersona,
      required int? idpersonaEstudiante,
      required int idUsuario,
      required int idPeriodo,
      required String sugerencia,
      required String token,
      required bool isPersonal,
      required bool isStudent}) async {
    var response = await post(
      '${GlobalMemory.to.apiUrl + (isPersonal ? personalUserUrl : isStudent ? studentUserUrl : ("$userUrl/representante"))}/sugerencias',
      {
        'sugerencia': sugerencia,
        'idpersona': idpersona,
        'idpersona_estudiante': idpersonaEstudiante,
        'idusuario': idUsuario,
        'idperiodo': idPeriodo,
      },
      headers: {
        "x-access-token": token,
      },
    );
    // print(response);
    return response.body;
  }

  Future<Map> getData({required String token}) async {
    final response =
        await get('${GlobalMemory.to.apiUrl + userUrl}/datos', headers: {
      'authorization': 'bearer $token',
    });
    return response.body;
  }

  // Future<Response<User>> postUser(User user) async => await post('user', user);
  // Future<Response> deleteUser(int id) async => await delete('user/$id');
}
