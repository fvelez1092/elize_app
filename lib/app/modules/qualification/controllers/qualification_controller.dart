import 'package:elize_app/app/data/models/note_response_model.dart';
import 'package:elize_app/app/data/models/partial_response_model.dart';
import 'package:elize_app/app/data/providers/note_provider.dart';
import 'package:elize_app/app/data/providers/partial_provider.dart';
import 'package:elize_app/app/modules/utils/my_const.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class QualificationController extends GetxController {
  final isLoading = false.obs;
  final isLoadingN = true.obs;
  final refreshController = RefreshController(initialRefresh: false);

  List<List<String>> tableData = [
    ['1', '4', '7'],
    ['2', '5', '8'],
    ['20', '5', '8'],
    ['3', '6', '9'],
  ];
  late List<Partial> partials;
  late List<Map<String, String>> modes;
  final modeSelected = "1".obs;
  final idPartialSelected = "-1".obs;
  late Partial partialSelected;

  Notes? notes;

  PartialProvider pp;
  NoteProvider np;

  QualificationController({required this.pp, required this.np});

  @override
  void onInit() async {
    super.onInit();
    modes = [
      {"id": "1", "name": "Detallado"},
      {"id": "2", "name": "Grafico"},
    ];
    await fetchPartials(isFirst: true);
  }

  Future<void> fetchPartials({bool isFirst = false}) async {
    try {
      if (refreshController.isRefresh || isFirst) {
        isLoading.value = true;
        partials = [];
      }
      var response = await pp.getPartials(
        idPediodo: dashboardController.representativeSelected.idperiodo,
        idPersonaEstudiante:
            dashboardController.representativeSelected.idpersonaEstudiante,
        token: dashboardController.modules.token,
      );
      // sort by date desc
      if (response.ok) {
        int i = -1;
        response.datos.sectiones.forEach((key, value) {
          // print(key);
          // print(value);
          partials.add(Partial(
              id: i,
              periodo: 5,
              nombre: "nombre",
              alias: key,
              idmodalidadDetalle: 5,
              modalidadDetalle: "modalidadDetalle",
              aliasModalidad: "aliasModalidad",
              idestadoParcial: 11,
              estadoParcial: "estadoParcial",
              porcentaje: "60",
              evaluacion: true,
              supletorio: true,
              fechaInicio: DateTime.now(),
              fechaFin: DateTime.now(),
              orden: 5,
              enCurso: false,
              estado: false,
              creado: "creado",
              modificado: "modificado"));
          partials.addAll(value);
          i--;
        });

        if (partials.isNotEmpty) {
          partialSelected =
              // last variable "estado parcial" == "ABIERTO"
              partials
                  .lastWhere((element) => element.estadoParcial == "ABIERTO");
          idPartialSelected.value = partialSelected.id.toString();
          await fetchNotes();
        }
      } else {
        isLoading.value = false;
        return refreshController.loadNoData();
      }
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }
    isLoading.value = false;
    refreshController.refreshCompleted();
  }

  void onchangePartial(String? value) async {
    if (value != null) {
      partialSelected =
          partials.firstWhere((element) => element.id == int.parse(value));
      idPartialSelected.value = value;
    }
    await fetchNotes();
  }

  void onchangeMode(String? value) async {
    if (value != null) {
      modeSelected.value = value;
    }
  }

  Future<void> fetchNotes() async {
    try {
      isLoadingN.value = true;
      notes = null;
      var response = await np.getNotes(
        idPediodo: dashboardController.representativeSelected.idperiodo,
        idPersonaEstudiante:
            dashboardController.representativeSelected.idpersonaEstudiante,
        idmatricula: dashboardController.representativeSelected.idmatricula,
        idmodalidadDetalle: partialSelected.idmodalidadDetalle,
        idparcial: idPartialSelected.value,
        token: dashboardController.modules.token,
      );
      // sort by date desc
      if (response.ok) {
        notes = response.datos;
      }
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }
    isLoadingN.value = false;
  }
}
