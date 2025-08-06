import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/helper.dart';
import 'package:elize/app/data/models/personal/comunication/personal_comunication_response_model.dart';
import 'package:elize/app/data/providers/personal/comunication/personal_comunication_provider.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import 'package:get/get.dart';

final _logger = Logger();

class PersonalComunicationDetailController extends GetxController {
  final isLoading = true.obs;
  final isLoadingChat = false.obs;
  late PersonalComunication comunication;
  late bool isPersonal;
  PersonalComunicationProvider pp;

  PersonalComunication get getComunication => comunication;

  ExpansibleController controllerExpantioTile = ExpansibleController();

  PersonalComunicationDetailController({
    required this.pp,
  });

  @override
  void onInit() {
    comunication = Get.arguments["comunication"];
    isPersonal = Get.arguments["isPersonal"];

    getDetail();
    super.onInit();
  }

  /// Actualiza la comunicación del detalle actual con una nueva comunicación
  ///
  /// Permite reutilizar el controlador existente sin crear uno nuevo,
  /// evitando conflictos de navegación y mejorando la experiencia del usuario.
  ///
  /// [newComunication] - La nueva comunicación a cargar
  /// [newIsPersonal] - Si la nueva comunicación es del tipo personal
  Future<void> updateComunication(
    PersonalComunication newComunication, {
    bool? newIsPersonal,
  }) async {
    try {
      _logger.i('''
      🔄 [DETAIL UPDATE] Actualizando comunicación:
       • Anterior ID: ${comunication.idEncabezado}
       • Nueva ID: ${newComunication.idEncabezado}
       • Anterior Personal: $isPersonal
       • Nueva Personal: ${newIsPersonal ?? isPersonal}
       • Nueva categoría: ${newComunication.categoria}
      ''');

      // Limpiar estado actual
      isLoading.value = true;

      // Actualizar con la nueva comunicación
      comunication = newComunication;
      if (newIsPersonal != null) {
        isPersonal = newIsPersonal;
      }

      // Recargar datos del detalle desde el servidor
      await getDetail();

      // Actualizar UI
      update();

      _logger.i('✅ [DETAIL UPDATE] Comunicación actualizada exitosamente');
    } catch (e, s) {
      _logger.e('''
      ❌ [DETAIL UPDATE] Error actualizando comunicación:
       • Error: $e
       • Stack: $s
      ''');

      // En caso de error, mostrar mensaje al usuario
      showSnackBar('Error al actualizar la comunicación',
          type: TypeSnackBar.error);
      saveError(
        action: "update",
        error: e.toString(),
        stackTrace: s.toString(),
        proceso: "updateComunication personal detail",
        token: dashboardController.modules.token,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> getDetail({Function? callback}) async {
    try {
      if (callback == null) {
        isLoading.value = true;
      } else {
        isLoadingChat.value = true;
      }
      var response = await pp.getDetailComunication(
        idEncabezado: comunication.idEncabezado!,
        isPersonal: isPersonal ? 1 : 0,
        idCategoria: comunication.idcategoria ?? 0,
        idemisor: comunication.idemisor ?? 0,
        token: dashboardController.modules.token,
      );
      if (response.ok ?? false) {
        comunication = comunication.copyWith(communication: response.datos![0]);

        if (comunication.respuesta ?? false) {
          if (callback != null) {
            callback();
          }
        }
      } else {
        if (response.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: response.observacion);
        } else {
          showSnackBar(response.observacion, type: TypeSnackBar.warning);
        }
      }
    } catch (e, s) {
      if (kDebugMode) {
        _logger.e(e);
        _logger.e(s);
      }
      showSnackBar(unexpectedError, type: TypeSnackBar.error);
      saveError(
          action: "get",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "fetchDetail comunication_detail personal",
          token: dashboardController.modules.token);
    } finally {
      if (callback == null) {
        isLoading.value = false;
      } else {
        isLoadingChat.value = false;
      }
    }
  }
}
