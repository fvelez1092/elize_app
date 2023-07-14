import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/note_response_model.dart';
import 'package:elize/app/data/models/partial_response_model.dart';
import 'package:elize/app/data/providers/note_provider.dart';
import 'package:elize/app/data/providers/partial_provider.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
// import 'package:pull_to_refresh/pull_to_refresh.dart';

class QualificationController extends GetxController {
  final isLoading = false.obs;
  final isLoadingN = true.obs;
  // final refreshController = RefreshController(initialRefresh: false);

  final partials = <Partial>[].obs;
  late List<Map<String, String>> modes;
  final modeSelected = "1".obs;
  final isDetail = 1.obs;
  final idPartialSelected = "-1".obs;
  late Partial partialSelected;
  final promedio = 0.0.obs;
  final comportamiento = 0.0.obs;

  Notes? notes;

  PartialProvider pp;
  NoteProvider np;

  QualificationController({required this.pp, required this.np});

  @override
  void onInit() async {
    super.onInit();
    modes = [
      {"id": "1", "name": "Detallado"},
      {"id": "2", "name": "Gráfico"},
    ];
    await fetchPartials(isFirst: true);
  }

  Future<void> fetchPartials({bool isFirst = false}) async {
    try {
      if (!isFirst) {
        final conecction = ConnectionSubscriptionController.to.status.value;
        if (conecction == ConnecctionStatus.offline) {
          showSnackBar('¡No tienes conexión a internet!',
              type: TypeSnackBar.warning);
          // refreshController.refreshCompleted();
          return;
        }
      }
      if (isFirst) {
        isLoading.value = true;
      }
      var response = await pp.getPartials(
        idPediodo: dashboardController.representativeSelected.idperiodo,
        idPersonaEstudiante:
            dashboardController.representativeSelected.idpersonaEstudiante,
        token: dashboardController.modules.token,
      );
      // sort by date desc
      partials.value = [];
      if (response.ok) {
        int i = -1;
        response.datos!.sectiones.forEach((key, value) {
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
          if (isFirst) idPartialSelected.value = partialSelected.id.toString();
          await fetchNotes();
        }
      } else {
        if (response.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: response.observacion);
        } else {
          showSnackBar(response.observacion, type: TypeSnackBar.warning);
          isLoading.value = false;
          // return refreshController.loadNoData();
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      // if (!isFirst) {
      showSnackBar(unexpectedError, type: TypeSnackBar.error);
      // }
    }
    isLoading.value = false;
    // refreshController.refreshCompleted();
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
      final conecction = ConnectionSubscriptionController.to.status.value;
      if (conecction == ConnecctionStatus.offline) {
        showSnackBar('¡No tienes conexión a internet!',
            type: TypeSnackBar.warning);
        // refreshController.refreshCompleted();
        return;
      }

      isLoadingN.value = true;
      notes = null;
      var response = await np.getNotes(
        idPediodo: dashboardController.representativeSelected.idperiodo,
        idPersonaEstudiante:
            dashboardController.representativeSelected.idpersonaEstudiante,
        idmatricula: dashboardController.representativeSelected.idmatricula,
        idmodalidadDetalle: partialSelected.idmodalidadDetalle,
        idparcial: idPartialSelected.value,
        evaluacion: partialSelected.evaluacion,
        token: dashboardController.modules.token,
      );
      // sort by date desc
      if (response.ok) {
        notes = response.datos;
      } else {
        showSnackBar(response.observacion, type: TypeSnackBar.warning);
      }
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      showSnackBar(unexpectedError, type: TypeSnackBar.error);
    }
    isLoadingN.value = false;
  }
}
