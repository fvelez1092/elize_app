import 'dart:convert';
import 'dart:io';

import 'package:elize/app/data/models/collecting_response_model.dart';
import 'package:get/get.dart';

import 'package:elize/app/data/helper.dart';

class PayRegisterProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.defaultDecoder = (map) {
      // if (map['ok'] == true) {
      // return ExpiredWalletResponseModel.fromJson(map);
      // }

      // return User.fromJson(map);
    };
    httpClient.baseUrl = apiUrl + collectingUrl;
    httpClient.timeout = const Duration(seconds: timeout);
  }

  Future<Response> registerPay({
    required String cliente,
    required double total,
    required List<Producto> productos,
    required int descuento,
    required tipoPago,
    required DateTime fechaMovimiento,
    required int pago,
    required File file,
  }) async {
    final data = jsonEncode({
      "cliente": cliente,
      "total": total,
      "productos": productos,
      "descuento": descuento,
      "tipo_pago": tipoPago,
      "fecha_movimiento": fechaMovimiento,
      "pago": pago,
    });
    MultipartFile body = MultipartFile(
      file,
      filename: file.path.split('/').last,
    );

    FormData form = FormData({});
    form.fields.add(MapEntry("data", data));
    form.files.add(MapEntry("file", body));
    return await post("/actializar-movimiento", body);
  }
}
