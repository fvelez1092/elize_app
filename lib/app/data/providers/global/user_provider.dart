import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/representative/login_response_model.dart';
import 'package:elize/app/helpers/api_constants.dart';
import 'package:elize/app/helpers/app_error_log.dart';
import 'package:flutter/foundation.dart' show debugPrint;
import 'package:get/get.dart';
import 'package:password_hash_plus/password_hash_plus.dart';

class UserProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.defaultDecoder = (map) {
      // 🛠️ FIX: Manejar tanto objetos como arrays del servidor
      try {
        // Si es un Map, procesarlo normalmente
        if (map is Map<String, dynamic>) {
          return LoginResponse.fromJson(map);
        }
        // Si es una List, devolver el primer elemento si existe
        else if (map is List &&
            map.isNotEmpty &&
            map.first is Map<String, dynamic>) {
          return LoginResponse.fromJson(map.first as Map<String, dynamic>);
        }
        // Si es una List vacía o de otro tipo, crear respuesta vacía
        else {
          return LoginResponse(
            ok: false,
            observacion: 'Respuesta inesperada del servidor',
            instituciones: [],
          );
        }
      } catch (e) {
        // En caso de error, crear respuesta de error
        return LoginResponse(
          ok: false,
          observacion: 'Error procesando respuesta: $e',
          instituciones: [],
        );
      }
    };
    httpClient.timeout = const Duration(seconds: ApiConfig.timeout);
  }

  Future<LoginResponse> login({required email, required password}) async {
    final body = {
      'cedula': email,
      // encrip password sha256
      'contrasena': sha256.convert(password.codeUnits).toString(),
    };
    ////print(body);
    final response = await post(
        '${GlobalMemory.to.apiUrl + RepresentativeEndpoints.user}/acceder',
        body);
    // //print(response.body);

    return response.body;
  }

  Future<void> logout({
    required int idinstitucion,
    required int idpersona,
    required String serie,
    required String token,
  }) async {
    // await post('${GlobalMemory.to.apiUrl + RepresentativeEndpoints.user + (GlobalMemory.to.isPersonal ? "/personal" :GlobalMemory.to.isStudent ? "/estudiante" : "")}/salir', {
    await post(
        '${GlobalMemory.to.apiUrl + (GlobalMemory.to.isStudent ? StudentEndpoints.user : RepresentativeEndpoints.user)}/salir',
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
    const endpoint = '/usuarios/errores';
    try {
      await AppErrorLog.record(
        process: proceso,
        action: action,
        error: messageError,
      );
    } catch (error, stackTrace) {
      // A local storage failure must not prevent the server report attempt.
      debugPrint('[ELIZE_DIAGNOSTIC] local write failed: $error\n$stackTrace');
    }

    try {
      final response = await post<dynamic>(
        '${GlobalMemory.to.apiUrl + RepresentativeEndpoints.user}/errores',
        {
          'proceso': proceso,
          'action': action,
          'message_error': messageError,
        },
        headers: {"x-access-token": token},
        // This endpoint does not return LoginResponse. Keep the server's
        // response shape intact instead of passing it through the provider's
        // global login decoder.
        decoder: (data) => data,
      );

      if (!response.isOk) {
        throw Exception(
          'HTTP ${response.statusCode}: '
          '${response.statusText ?? 'sin respuesta del servidor'}',
        );
      }

      final body = response.body;
      if (body is Map && body['ok'] == false) {
        throw Exception(
          body['observacion']?.toString() ?? 'El servidor rechazó el registro.',
        );
      }
    } catch (error, stackTrace) {
      try {
        await AppErrorLog.record(
          process: 'error_reporting',
          action: 'POST $endpoint ($proceso / $action)',
          error: error.toString(),
          stackTrace: stackTrace.toString(),
        );
      } catch (logError) {
        debugPrint(
            '[ELIZE_DIAGNOSTIC] report and local fallback failed: $logError');
      }
      rethrow;
    }
  }

  Future<LoginResponse> resetPassword({required email}) async {
    final body = {
      'cedula': email,
    };
    ////print(body);
    final response = await post(
        '${GlobalMemory.to.apiUrl + RepresentativeEndpoints.user}/recuperar-contrasena',
        body);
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
        '${GlobalMemory.to.apiUrl + RepresentativeEndpoints.user}/cambiar_contrasena',
        body);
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
      '${GlobalMemory.to.apiUrl + (isPersonal ? PersonalEndpoints.user : isStudent ? StudentEndpoints.user : ("$RepresentativeEndpoints.user/representante"))}/sugerencias',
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
    final response = await get(
        '${GlobalMemory.to.apiUrl + RepresentativeEndpoints.user}/datos',
        headers: {
          'authorization': 'bearer $token',
        });
    return response.body;
  }

  // Future<Response<User>> postUser(User user) async => await post('user', user);
  // Future<Response> deleteUser(int id) async => await delete('user/$id');
}
