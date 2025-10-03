import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/representative/pasarela/dw_checkout_req.dart';
import 'package:elize/app/data/models/representative/pasarela/dw_checkout_rsp.dart';
import 'package:elize/app/helpers/api_constants.dart';
import 'package:get/get.dart';

class GetCheckOutIdProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.defaultDecoder = (map) {
      return GetCheckOutIdResponseModel.fromJson(map);
    };
    httpClient.baseUrl = GlobalMemory.to.apiUrl + RepresentativeEndpoints.billing;
    httpClient.timeout = const Duration(seconds: ApiConfig.timeout);
  }

  Future<GetCheckOutIdResponseModel> getCheckOutId({
    required String token,
    required int idPersonaEstudiante,
    required int idPersona,
    required DWCheckOutReq req
  }) async {
    ////print(body);
    final response = await post(
      '/checkoutId?idpersona_estudiante=$idPersonaEstudiante&idpersona=$idPersona',
      req.getParams(),
      headers: {
        "x-access-token": token,
      },
      
      // query: body
    );
    // //print(response.body);

    return response.body;
  }

  //  static Future<DWCheckOutRsp> getCheckOutId( {required String token, required int idPersonaEstudiante, required int idPersona, required DWCheckOutReq req}) async {
  //   try {
  //     var uri = Uri(
  //       scheme: "http",
  //       host: urlBaseDev,
  //       port: 3100,
  //       path: "$collectingUrl/checkoutId",
  //       // queryParameters: req.getParams(),
  //       queryParameters: {
  //         'idpersona_estudiante': idPersonaEstudiante.toString(),
  //         'idpersona': idPersona.toString(),
  //       },
        
  //     );
  //     var response = await http.post(uri,
      
  //      headers: {
  //       "x-access-token": token,
  //      },
       
  //       body: req.getParams());
  //     if (response.statusCode == 200) {
  //       return DWCheckOutRsp.fromJson(jsonDecode(utf8.decode(response.bodyBytes)));
  //     } else {
  //       throw Exception('Error obteniendo CheckOut');
  //     }
  //   } on Exception catch (_) {
  //     throw Exception('Error obteniendo CheckOut');
  //   }
  // }
}
