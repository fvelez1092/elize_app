// import 'dart:collection';

// import 'package:elize/app/data/global_memory.dart';
// import 'package:elize/app/data/helper.dart';
// import 'package:elize/app/data/models/representative/activitie_pending_response_model.dart';
// import 'package:elize/app/data/models/representative/pasarela/colors_ios.dart';
// import 'package:elize/app/data/models/representative/pasarela/dw_status_req.dart';
// import 'package:elize/app/data/models/representative/pasarela/dw_status_rsp.dart';
// import 'package:flutter/services.dart';
// import 'package:get/get.dart';

// class ProcessPaymentProvider extends GetConnect {
//   @override
//   void onInit() {
//     httpClient.defaultDecoder = (map) {
//       // if (map['ok'] == true) {
//       return ActivitiePendingResponseModel.fromJson(map);
//       // }

//       // return User.fromJson(map);
//     };
//     httpClient.baseUrl =
//         GlobalMemory.to.apiUrl + (GlobalMemory.to.isStudent ? studentActivitiePendingUrl : activitiePendingUrl);
//     httpClient.timeout = const Duration(seconds: timeout);
//   }

//   static const platform = MethodChannel("com.elize.app.paymentMethod");

//   // Future<ActivitiePendingResponseModel> getActivitiesPending(
//   //     {required int idPediodo,
//   //     required int idPersonaEstudiante,
//   //     required int idMatricula,
//   //     required int idestudiante,
//   //     required String token}) async {
//   //   ////print(body);
//   //   final response = await get(
//   //     '?idpersona_estudiante=$idPersonaEstudiante',
//   //     headers: {
//   //       "x-access-token": token,
//   //     },
//   //     // query: body
//   //   );
//   //   // //print(response.body);

//   //   return response.body;
//   // }

//   static Future<DWStatusRsp> ProcessPayment(String checkoutId, int tpayment, [bool isToken = false]) async {
//     DWStatusReq req = DWStatusReq(checkoutId: checkoutId);

//     Map<String, String> payParams = HashMap<String, String>();
//     payParams['Config_Ambiente'] = "TEST";
//     payParams['Config_Brands'] = "VISA,MASTER,AMEX,DINERS,DISCOVER";
//     payParams['Config_MostrarTotal'] = "true";
//     payParams['Config_SkipCVV'] = "true";
//     payParams['Config_Tokenize'] = "1";
//     payParams['Pago_Diferidos'] = "3,6,9";
//     payParams['Estilo_Tema'] = "Dark";
//     payParams['Estilo_Idioma'] = "es_ES";
//     payParams['Config_TipoPayment'] = "0";

//     ColorsChechout colors = ColorsChechout(
//         primaryBackgroundColor: "#FFFFFF",
//         primaryForegroundColor: "#000000",
//         confirmationButtonColor: "#0095FF",
//         confirmationButtonTextColor: "#FFFFFF",
//         errorColor: "#FF0000",
//         separatorColor: "#E1E1E1",
//         navigationBarTintColor: "#FFFFFF",
//         navigationBarBackgroundColor: "#0095FF",
//         navigationBarTextAttributes: "#FFFFFF",
//         navigationItemTextAttributes: "#FFFFFF",
//         cellHighlightedBackgroundColor: "#0095FF",
//         cellHighlightedTextColor: "#FFFFFF",
//         primaryFont: 14.0,
//         secondaryFont: 12.0,
//         confirmationButtonFont: 15.0,
//         errorFont: 12.0);
//     Map<String, dynamic> colorParams = colors.toJson();
//     try {
//       var result = await platform.invokeMethod('getPaymentMethod', <String, dynamic>{
//         'checkoutId': checkoutId,
//         "payParams": payParams,
//         "colorParams": colorParams,
//         "isToken": isToken
//       });
//       print(result);
//     } on PlatformException catch (e) {
//       print(e.message);
//       if (e.code == "someKnownError") {
//         //TODO
//       }
//     }

//     try {
//       var uri = Uri(
//         scheme: "https",
//         host: urlBaseDev,
//         path: "/msdkApi.php/payment",
//         queryParameters: {
//           'CheckoutId': checkoutId,
//         },
//       );
//       var response = await http.get(uri);
//       if (response.statusCode == 200) {
//         print(response.body);

//         return DWStatusRsp.fromJson(jsonDecode(utf8.decode(response.bodyBytes)));
//       } else {
//         return DWStatusRsp(CodRsp: "ERR", MsjRsp: "Error en laa peticion");
//       }
//     } catch (err) {
//       return DWStatusRsp(CodRsp: "ERR", MsjRsp: err.toString());
//     }
//   }

// }
