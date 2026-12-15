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

  // NUEVO: loading exclusivo para la vista previa.
  final isLoadingPreview = false.obs;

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

  /// Respuesta actual de /calificaciones/ver-notas.
  Notes? notes;

  /// NUEVO:
  /// Respuesta completa de /calificaciones/ver-promedios-preview.
  ///
  /// Keeps the preview payload separate from the detailed notes response.
  PreviewQualificationResponseModel? previewQualificationResponse;

  PartialProvider pp;
  NoteProvider np;

  QualificationController({
    required this.pp,
    required this.np,
  });

  @override
  void onInit() async {
    super.onInit();

    modes = [
      {
        "id": "1",
        "name": "Detallado",
      },
      {
        "id": "2",
        "name": "Gráfico",
      },
    ];

    await fetchPartials(isFirst: true);
  }

  Future<void> fetchPartials({
    bool isFirst = false,
  }) async {
    try {
      if (!isFirst) {
        final conecction = ConnectionSubscriptionController.to.status.value;

        if (conecction == ConnecctionStatus.offline) {
          showSnackBar(
            '¡No tienes conexión a internet!',
            type: TypeSnackBar.warning,
          );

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

        final sectiones =
            response.datos?.sectiones ?? <String, List<Partial>>{};
        final sectionValues = sectiones.values.toList();
        final visibleSectionCount = (sectionValues.length - 1).clamp(
          0,
          sectionValues.length,
        );
        partialsIdsWithoutFinal = sectionValues
            .take(visibleSectionCount)
            .map((items) => items.map((item) => item.id).toList())
            .toList();

        int i = -1;
        sectiones.forEach((key, value) {
          partials.add(
            Partial(
              id: i,
              nombre: key,
            ),
          );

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
          // var indexSelected =
          //     partials.lastIndexWhere((element) => element.enCurso);

          // if (indexSelected == -1) {
          //   partialSelected = partials.last;
          // } else {

          final currentId = int.tryParse(idPartialSelected.value);
          final selected = (currentId == null || currentId == -1
                  ? null
                  : partials
                      .firstWhereOrNull((item) => item.id == currentId)) ??
              partials.firstWhereOrNull((item) => item.enCurso) ??
              partials.firstWhereOrNull((item) => item.id > 0) ??
              partials.firstWhereOrNull((item) => item.id <= -100);

          if (selected != null) {
            partialSelected = selected;
            idPartialSelected.value = selected.id.toString();
            // TODO(backend-preview): request preview data after the endpoint is deployed.
            await fetchNotes();
          }
        }
      } else {
        if (response.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: response.observacion);
        } else {
          showSnackBar(
            response.observacion,
            type: TypeSnackBar.warning,
          );

          // return refreshController.loadNoData();
        }
      }

      isLoading.value = false;
    } catch (e, s) {
      if (kDebugMode) {
        // "type 'Null' is not a subtype of
        // type 'FutureOr<PartialResponseModel>'"
        logger.e(e);
      }

      if (!isFirst) {
        showSnackBar(
          unexpectedError,
          type: TypeSnackBar.error,
        );
      }

      saveError(
        action: "get",
        error: e.toString(),
        stackTrace: s.toString(),
        proceso: "fetchPartials qualification repre",
        token: dashboardController.modules.token,
      );
    }

    isLoading.value = false;

    // refreshController.refreshCompleted();
  }

  void onchangePartial(String? value) async {
    final id = int.tryParse(value ?? '');
    final selected = id == null
        ? null
        : partials.firstWhereOrNull((element) => element.id == id);
    if (selected == null) return;

    partialSelected = selected;
    idPartialSelected.value = selected.id.toString();
    // TODO(backend-preview): request preview data after the endpoint is deployed.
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
        showSnackBar(
          '¡No tienes conexión a internet!',
          type: TypeSnackBar.warning,
        );

        // refreshController.refreshCompleted();
        return;
      }

      isLoadingN.value = true;
      notes = null;

      // var examen =
      //     partialSelected.evaluacion && !partialSelected.supletorio;

      // var nFinal =
      //     !partialSelected.evaluacion && partialSelected.supletorio;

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
      if (response.ok && response.datos != null) {
        notes = response.datos;

        promedio.value = notes!.promedioGeneral.promedio;

        promedioTxt.value = notes!.promedioGeneral.description;

        comportamiento.value = notes!.comportamiento.promedio;

        comportamientoTxt.value = notes!.comportamiento.description;
      } else {
        notes = null;
        showSnackBar(
          response.observacion ?? 'No hay calificaciones disponibles.',
          type: TypeSnackBar.warning,
        );
      }
    } catch (e, s) {
      if (kDebugMode) {
        logger.e(e);
      }

      // si en los modulos tengo el modulo de qualificacion
      if (dashboardController.modulesMain.any(
        (element) => element.icono == 'emoji_events',
      )) {
        showSnackBar(
          unexpectedError,
          type: TypeSnackBar.error,
        );
      }

      saveError(
        action: "get",
        error: e.toString(),
        stackTrace: s.toString(),
        proceso: "fetchNotes qualification repre",
        token: dashboardController.modules.token,
      );
    } finally {
      isLoadingN.value = false;
    }
  }

  /// TODO(backend-preview): Re-enable this request after the backend deploys
  /// `/calificaciones/ver-promedios-preview`.
  ///
  /// Consulta:
  /// /calificaciones/ver-promedios-preview
  ///
  /// Keep this method dormant until the backend endpoint is deployed.
  Future<void> fetchPreviewQualifications() async {
    try {
      final conecction = ConnectionSubscriptionController.to.status.value;

      if (conecction == ConnecctionStatus.offline) {
        showSnackBar(
          '¡No tienes conexión a internet!',
          type: TypeSnackBar.warning,
        );
        return;
      }

      final int? idParcial = int.tryParse(idPartialSelected.value);

      if (idParcial == null || idParcial <= 0) {
        previewQualificationResponse = null;

        showSnackBar(
          'Seleccione un parcial válido.',
          type: TypeSnackBar.warning,
        );
        return;
      }

      isLoadingPreview.value = true;
      previewQualificationResponse = null;

      final PreviewQualificationResponseModel response =
          await np.getPreviewNotes(
        idMatricula: dashboardController.representativeSelected!.idmatricula,
        idParcial: idParcial,
        idPersonaEstudiante:
            dashboardController.representativeSelected!.idpersonaEstudiante,
        idmodalidadDetalle: partialSelected.idmodalidadDetalle,
        token: dashboardController.modules.token,
      );

      if (response.ok) {
        previewQualificationResponse = response;
      } else {
        showSnackBar(
          response.observacion,
          type: TypeSnackBar.warning,
        );
      }
    } catch (e, s) {
      if (kDebugMode) {
        logger.e(e);
      }

      showSnackBar(
        unexpectedError,
        type: TypeSnackBar.error,
      );

      saveError(
        action: "get",
        error: e.toString(),
        stackTrace: s.toString(),
        proceso: "fetchPreviewQualifications qualification repre",
        token: dashboardController.modules.token,
      );
    } finally {
      isLoadingPreview.value = false;
    }
  }

  /// Permite limpiar únicamente la información del preview.
  void clearPreviewQualifications() {
    previewQualificationResponse = null;
    isLoadingPreview.value = false;
  }
}
