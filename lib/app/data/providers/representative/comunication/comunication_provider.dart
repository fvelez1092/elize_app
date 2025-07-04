import 'dart:convert';
import 'dart:io';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/representative/comunication/representative_comunication_response_model.dart';
import 'package:get/get.dart';
import 'package:mime/mime.dart';

class ComunicationProvider extends GetConnect {
  @override
  void onInit() {
    // No configurar defaultDecoder para manejar errores manualmente
    httpClient.baseUrl = GlobalMemory.to.apiUrl +
        (GlobalMemory.to.isStudent ? studentComunicationUrl : comunicationUrl);
    httpClient.timeout = const Duration(seconds: timeout);
  }

  Future<ComunicationResponse> getDontReadComunication({
    required int idPersonaEstudiante,
    required int idPersonaRepresentante,
    required String token,
  }) async {
    final response = await get(
      '/no-leidas?idpersona_estudiante=$idPersonaEstudiante&idpersona_representante=$idPersonaRepresentante',
      headers: {
        "x-access-token": token,
      },
    );

    try {
      return ComunicationResponse.fromJson(response.body);
    } catch (e) {
      print("🚨 Error parsing getDontReadComunication: $e");
      return ComunicationResponse(
        ok: false,
        exit: null,
        observacion: "Error parsing response: $e",
        datos: [],
        verNotas: false,
        showButtonCreateComunication: false,
      );
    }
  }

  Future<ComunicationResponse> getComunications(
      {required int idPersonaEstudiante,
      required int idPersonaRepresentante,
      required int page,
      String search = '',
      int? categoria,
      int? tipo,
      int? prioridad,
      int? archivo,
      int? estado,
      int? idPeriodo,
      required String token}) async {
    // Construir la URL con filtros opcionales
    String url =
        '/mostrar?idpersona_estudiante=$idPersonaEstudiante&idpersona_representante=$idPersonaRepresentante&idperiodo=$idPeriodo&pagina=$page';

    if (categoria != null && categoria != 0) {
      url += '&categoria=$categoria';
    }

    if (tipo != null && tipo != 0) {
      url += '&tipo=$tipo';
    }

    if (prioridad != null && prioridad != 0) {
      url += '&prioridad=$prioridad';
    }

    if (archivo != null && archivo != 0) {
      url += '&archivo=$archivo';
    }

    if (estado != null && estado != 0) {
      url += '&estado=$estado';
    }

    if (search.isNotEmpty) {
      url += '&dato=$search';
    }

    final response = await get(
      url,
      headers: {
        "x-access-token": token,
      },
    );

    try {
      print(
          "🚀 [GET_COMUNICATIONS] Raw response from backend: ${response.body}");

      var parsedResponse = ComunicationResponse.fromJson(response.body);

      // Debug: Imprimir información de las primeras comunicaciones
      if (parsedResponse.datos?.isNotEmpty == true) {
        print("🔍 DEBUG First communication:");
        var firstCom = parsedResponse.datos!.first;
        print("   ID: ${firstCom.id}");
        print("   Asunto: '${firstCom.asunto}'");
        print("   idcategoria: ${firstCom.idcategoria}");
        print("   categoria: '${firstCom.categoria}'");
        print("   visto: ${firstCom.visto}");
        print("   respuesta: ${firstCom.respuesta}");
        print("   enviarRespuesta: ${firstCom.enviarRespuesta}");
        print("   emisor: '${firstCom.emisor}'");
        print("   ---");

        // Debug: Buscar comunicaciones con respuesta: true
        var comunicacionesConRespuesta = parsedResponse.datos!
            .where((com) => com.respuesta == true)
            .toList();
        if (comunicacionesConRespuesta.isNotEmpty) {
          print(
              "🔥 COMUNICACIONES CON RESPUESTA=TRUE (${comunicacionesConRespuesta.length}):");
          for (var com in comunicacionesConRespuesta.take(3)) {
            print(
                "   📝 ${com.asunto} -> respuesta: ${com.respuesta}, enviarRespuesta: ${com.enviarRespuesta}");
          }
        } else {
          print("⚠️ NO se encontraron comunicaciones con respuesta=true");
        }
      }

      print(
          "🚀 Comunications parsed successfully with ${parsedResponse.datos?.length ?? 0} items");
      return parsedResponse;
    } catch (e) {
      print("🚨 Error parsing getComunications: $e");
      return ComunicationResponse(
        ok: false,
        exit: null,
        observacion: "Error parsing response: $e",
        datos: [],
        verNotas: false,
        showButtonCreateComunication: false,
      );
    }
  }

  Future<ComunicationResponse> getDetalle(
      {required int idPediodo,
      required int idPersonaEstudiante,
      required int idPersonaRepresentante,
      required int idcomunicacion,
      required String token}) async {
    final response = await get(
      '/ver-detalle-comunicacion?periodo=$idPediodo&idpersona_estudiante=$idPersonaEstudiante&idpersona_representante=$idPersonaRepresentante&idcomunicacion=$idcomunicacion',
      headers: {
        "x-access-token": token,
      },
    );

    try {
      print("🚀 [GET_DETALLE] Raw response from backend: ${response.body}");

      var parsedResponse = ComunicationResponse.fromJson(response.body);

      // Debug: Imprimir información específica del detalle
      if (parsedResponse.datos?.isNotEmpty == true) {
        var detalle = parsedResponse.datos!.first;
        print("🔍 [GET_DETALLE] Communication detail:");
        print("   ID: ${detalle.id}");
        print("   Asunto: '${detalle.asunto}'");
        print("   respuesta: ${detalle.respuesta}");
        print("   enviarRespuesta: ${detalle.enviarRespuesta}");
        print("   visto: ${detalle.visto}");
        print("   ---");
      }

      return parsedResponse;
    } catch (e) {
      print("🚨 Error parsing getDetalle: $e");
      return ComunicationResponse(
        ok: false,
        exit: null,
        observacion: "Error parsing response: $e",
        datos: [],
        verNotas: false,
        showButtonCreateComunication: false,
      );
    }
  }

  Future<ComunicationResponse> sendResponseComunication(
      {required int idPediodo,
      required int idPersonaEstudiante,
      required int idPersonaRepresentante,
      required int idcomunicacion,
      required int idEmisor,
      required String comentario,
      required String token}) async {
    var body = {
      "idpersona_estudiante": idPersonaEstudiante,
      "idpersona_representante": idPersonaRepresentante,
      "idcomunicacion": idcomunicacion,
      "idemisor": idEmisor,
      "idperiodo": idPediodo,
      "comentario": comentario
    };
    final response = await post(
      '/respuesta',
      body,
      headers: {
        "x-access-token": token,
      },
    );

    try {
      return ComunicationResponse.fromJson(response.body);
    } catch (e) {
      print("🚨 Error parsing sendResponseComunication: $e");
      return ComunicationResponse(
        ok: false,
        exit: null,
        observacion: "Error parsing response: $e",
        datos: [],
        verNotas: false,
        showButtonCreateComunication: false,
      );
    }
  }

  Future<ComunicationResponse> postComunication(
      {required List<Map<String, int>> personas,
      required String asunto,
      required String detalle,
      required List<File> files,
      required int idPersonaEstudiante,
      required int idPersonaRepresentante,
      required int idPEriodo,
      required String token}) async {
    final data = jsonEncode({
      "personas": personas,
      "asunto": asunto,
      "detalle": detalle,
      "idperiodo": idPEriodo
    });

    List<MultipartFile> multipartImageList = <MultipartFile>[];
    if (files.isNotEmpty) {
      for (var i = 0; i < files.length; i++) {
        multipartImageList.add(
          MultipartFile(
            files[i],
            filename: files[i].path,
            contentType: lookupMimeType(files[i].path)!,
          ),
        );
      }
    }

    FormData form = FormData({});
    form.fields.add(MapEntry("data", data));
    for (var element in multipartImageList) {
      form.files.add(MapEntry("files", element));
    }

    var response = await post(
      "/registrar?idpersona_estudiante=$idPersonaEstudiante&idpersona_representante=$idPersonaRepresentante",
      form,
      headers: {
        "x-access-token": token,
      },
    );

    try {
      return ComunicationResponse.fromJson(response.body);
    } catch (e) {
      print("🚨 Error parsing postComunication: $e");
      return ComunicationResponse(
        ok: false,
        exit: null,
        observacion: "Error parsing response: $e",
        datos: [],
        verNotas: false,
        showButtonCreateComunication: false,
      );
    }
  }
}
