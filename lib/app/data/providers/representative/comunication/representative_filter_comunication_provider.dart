import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/representative/comunication/representative_filter_comunication_response_model.dart';
import 'package:get/get.dart';

class RepresentativeFilterComunicationProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.baseUrl = GlobalMemory.to.apiUrl + comunicationRepresentanteUrl;
    httpClient.timeout = const Duration(seconds: timeout);
  }

  Future<FilterComunicationResponseModel> getFiltros(
      {required String token,
      required int idPersonaEstudiante,
      required int idPersonaRepresentante}) async {
    final url =
        '/filtros?idpersona_estudiante=$idPersonaEstudiante&idpersona_representante=$idPersonaRepresentante';

    final response = await get(
      url,
      headers: {
        "x-access-token": token,
      },
    );

    try {
      print("🚀 Filtros fetched successfully: ${response.body}");
      return FilterComunicationResponseModel.fromJson(response.body);
    } catch (e) {
      print("🚨 Error parsing filtros: $e");
      return FilterComunicationResponseModel(
        ok: false,
        observacion: "Error parsing response: $e",
        datos: null,
      );
    }
  }
}
