import 'package:elize_app/app/data/helper.dart';
import 'package:elize_app/app/data/models/user_model.dart';
import 'package:get/get.dart';

class UserProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.defaultDecoder = (map) {
      if (map['ok']) {
          return User.fromJson(map['datos']);
      }
      return User.fromJson(map);
    };
    httpClient.baseUrl = apiUrl  + userUrl;
  }

  Future<User> login({required email, required password}) async {
    final body = {
      'correo': email,
      'password': password,
    };
    ////print(body);
    final response = await post('/iniciar', body);
    // //print(response.body);

    return response.body;
  }

  Future<User> register(
      {required String email,
      required String password,
      required String name,
      required String ruc,
      required String phone}) async {
    final body = {
      'correo': email,
      'password': password,
      'nombres': name,
      'ruc': ruc,
      'telefono': phone
    };
    final response = await post('/registrar', body);

    return response.body;
  }

  Future<Map> getData({required String token}) async {
    final response = await get('/datos', headers: {
      'authorization': 'bearer $token',
    });
    return response.body;
  }

  // Future<Response<User>> postUser(User user) async => await post('user', user);
  // Future<Response> deleteUser(int id) async => await delete('user/$id');
}
