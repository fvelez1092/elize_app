import 'package:get/get.dart';

import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/login_response_model.dart';
import 'package:password_hash_plus/password_hash_plus.dart';

class UserProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.defaultDecoder = (map) {
      return LoginResponse.fromJson(map);

      // return User.fromJson(map);
    };
    httpClient.baseUrl = apiUrl + userUrl;
  }

  Future<LoginResponse> login({required email, required password}) async {
    final body = {
      'cedula': email,
      // encrip password sha256
      'contrasena': sha256.convert(password.codeUnits).toString(),
    };
    ////print(body);
    final response = await post('/acceder', body);
    // //print(response.body);

    return response.body;
  }

  Future<void> logout({
    required int idinstitucion,
    required int idpersona,
    required String serie,
    required String token,
  }) async {
    var response =await post('/salir', {
      'idinstitucion': idinstitucion,
      'idpersona': idpersona,
      'serie': serie,
    }, headers: {
      "x-access-token": token,
    });
  }

  Future<LoginResponse> resetPassword({required email}) async {
    final body = {
      'cedula': email,
    };
    ////print(body);
    final response = await post('/recuperar-contrasena', body);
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
    final response = await post('/cambiar_contrasena', body);
    // //print(response.body);

    return response.body;
  }

  // Future<User> register(
  //     {required String email,
  //     required String password,
  //     required String name,
  //     required String ruc,
  //     required String phone}) async {
  //   final body = {
  //     'correo': email,
  //     'password': password,
  //     'nombres': name,
  //     'ruc': ruc,
  //     'telefono': phone
  //   };
  //   final response = await post('/registrar', body);

  //   return response.body;
  // }

  Future<Map> getData({required String token}) async {
    final response = await get('/datos', headers: {
      'authorization': 'bearer $token',
    });
    return response.body;
  }

  // Future<Response<User>> postUser(User user) async => await post('user', user);
  // Future<Response> deleteUser(int id) async => await delete('user/$id');
}
