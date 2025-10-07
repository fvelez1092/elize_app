import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/helper.dart';
import 'package:elize/app/data/models/representative/note_response_model.dart';
import 'package:elize/app/data/models/representative/partial_response_model.dart';
import 'package:elize/app/data/providers/representative/note_provider.dart';
import 'package:elize/app/data/providers/representative/partial_provider.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
// import 'package:pull_to_refresh/pull_to_refresh.dart';

class QualificationController extends GetxController {
  final isLoading = true.obs;
  final isLoadingN = false.obs;
  final verNotas = true.obs;
  // final refreshController = RefreshController(initialRefresh: false);

  final partials = <Partial>[].obs;
  List<List<int>> partialsIdsWithoutFinal = [];
  late List<Map<String, String>> modes;
  // final modeSelected = "0".obs;
  final isDetail = 0.obs;
  final idPartialSelected = "-1".obs;
  late Partial partialSelected;
  final promedio = "".obs;
  final promedioTxt = "".obs;
  final comportamiento = "".obs;
  final comportamientoTxt = "".obs;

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
      // if (isFirst) {
      isLoading.value = true;
      // }
      var response = await pp.getPartials(
        idPeriodo: dashboardController.representativeSelected!.idperiodo,
        idPersonaEstudiante:
            dashboardController.representativeSelected!.idpersonaEstudiante,
        token: dashboardController.modules.token,
      );
      // sort by date desc
      partials.value = [];
      if (response.ok) {
        verNotas.value = response.verNotas;
        // verNotas.value = false;
        int i = -1;
        // delete last item in response.datos.sectiones

        partialsIdsWithoutFinal = response.datos!.sectiones.values
            .toList()
            .sublist(0, response.datos!.sectiones.length - 1)
            .map((e) => e.map((e) => e.id).toList())
            .toList();
        response.datos!.sectiones.forEach((key, value) {
          // print(key);
          // print(value);
          partials.add(Partial(
            id: i,
            nombre: key,
          ));
          for (var element in value) {
            if (element.id == 0) {
              element.id = i - 100;
              partials.add(element);
            } else {
              partials.add(element);
            }
          }
          // partials.addAll(value);
          i--;
        });

        if (partials.isNotEmpty) {
          // var indexSelected = partials.lastIndexWhere((element) => element.enCurso);
          // if (indexSelected == -1) {
          //   partialSelected = partials.last;
          // } else {
          if (idPartialSelected.value == "-1") {
            partialSelected =
                // last variable "estado parcial" == "ABIERTO"
                partials.lastWhere((element) => element.enCurso);
            if (isFirst) {
              idPartialSelected.value = partialSelected.id.toString();
            }
          }
          // }
          await fetchNotes();
        }
      } else {
        if (response.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: response.observacion);
        } else {
          showSnackBar(response.observacion, type: TypeSnackBar.warning);
          // return refreshController.loadNoData();
        }
      }
      isLoading.value = false;
    } catch (e, s) {
      if (kDebugMode) {
        // "type 'Null' is not a subtype of type 'FutureOr<PartialResponseModel>'"
        logger.e(e);
      }
      if (!isFirst) {
        showSnackBar(unexpectedError, type: TypeSnackBar.error);
      }
      saveError(
          action: "get",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "fetchPartials qualification repre",
          token: dashboardController.modules.token);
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

  // void onchangeMode(String? value) async {
  //   if (value != null) {
  //     modeSelected.value = value;
  //   }
  // }

  Future<void> fetchNotes() async {
    try {
      // forzar un error
      // throw Exception('Error forzado');
      final conecction = ConnectionSubscriptionController.to.status.value;
      if (conecction == ConnecctionStatus.offline) {
        showSnackBar('¡No tienes conexión a internet!',
            type: TypeSnackBar.warning);
        // refreshController.refreshCompleted();
        return;
      }

      isLoadingN.value = true;
      notes = null;
      // var examen = partialSelected.evaluacion && !partialSelected.supletorio;
      // var nFinal = !partialSelected.evaluacion && partialSelected.supletorio;
      // await 3.delay();
      var response = await np.getNotes(
        idPeriodo: dashboardController.representativeSelected!.idperiodo,
        idPersonaEstudiante:
            dashboardController.representativeSelected!.idpersonaEstudiante,
        idmatricula: dashboardController.representativeSelected!.idmatricula,
        idmodalidadDetalle: partialSelected.idmodalidadDetalle,
        idparcial: idPartialSelected.value,
        tipo: partialSelected.tipo,
        token: dashboardController.modules.token,
      );
      // sort by date desc
      if (response.ok) {
        notes = response.datos;
        promedio.value = notes!.promedioGeneral.promedio;
        promedioTxt.value = notes!.promedioGeneral.description;
        comportamiento.value = notes!.comportamiento.promedio;
        comportamientoTxt.value = notes!.comportamiento.description;
      } else {
        showSnackBar(response.observacion, type: TypeSnackBar.warning);
      }
    } catch (e, s) {
      if (kDebugMode) {
        logger.e(e);
      }
      // si en los modulos tengo el modulo de qualificacion
      if (dashboardController.modulesMain
          .any((element) => element.icono == 'emoji_events')) {
        showSnackBar(unexpectedError, type: TypeSnackBar.error);
      }
      saveError(
          action: "get",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "fetchNotes qualification repre",
          token: dashboardController.modules.token);
    } finally {
      isLoadingN.value = false;
    }
  }
}
