import 'dart:convert';
import 'dart:io';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/representative/collecting_response_model.dart';
import 'package:elize/app/data/models/representative/refresh_activitie_response_model.dart';
import 'package:elize/app/helpers/api_constants.dart';
import 'package:get/get.dart';

class PayRegisterProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.defaultDecoder = (map) {
      // if (map['ok'] == true) {
      return RefreshActivitieResponseModel.fromJson(map);
      // }

      // return User.fromJson(map);
    };
    httpClient.baseUrl = GlobalMemory.to.apiUrl + RepresentativeEndpoints.billing;
    httpClient.timeout = const Duration(seconds: ApiConfig.timeout);
  }

  Future<RefreshActivitieResponseModel> registerPay(
      {required int idCliente,
      required List<Producto> productos,
      required double descuento,
      required Map<String, dynamic> tipoPago,
      required String fechaMovimiento,
      required double pago,
      required String? nombresFactura,
      required String? celularFactura,
      required String? correoFactura,
      required String? direccioFactura,
      required File file,
      required String token,
      required int idPersonaEstudiante}) async {
    MultipartFile fileMP = MultipartFile(
      file,
      filename: file.path.split('/').last,
    );

    FormData form = FormData({
      "idCliente": idCliente,
      "total": pago,
      "productos": jsonEncode(productos),
      "descuento": descuento,
      "tipoPago": jsonEncode([tipoPago]),
      "fecha_movimiento": fechaMovimiento,
      "pago": jsonEncode([
        {
          "valor": pago,
          "fecha": fechaMovimiento,
        }
      ]),
      "observacion": "",
      "estado": true,
      "accion": "registrar",
      "datos_facturacion": jsonEncode({
        "activar_facturacion": false,
        "nombres_factura": nombresFactura,
        "celular_factura": celularFactura,
        "correo_factura": correoFactura,
        "direccion_factura": direccioFactura,
      }),
    });
    form.files.add(MapEntry("archivos", fileMP));
    var response = await post(
      "/actualizar-movimiento?idpersona_estudiante=$idPersonaEstudiante",
      form,
      headers: {
        "x-access-token": token,
      },
    );
    return response.body;
  }
}
