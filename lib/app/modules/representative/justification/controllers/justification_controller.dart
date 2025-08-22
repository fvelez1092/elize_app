import 'dart:async';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/global/justifications_response_model.dart';
import 'package:elize/app/helper.dart';
import 'package:elize/app/data/providers/representative/justification_provider.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';

Logger _logger = Logger();

class JustificationController extends GetxController {
  JustificationProvider jp;

  final justifications = [].obs;
  final searchController2 = TextEditingController();
  final isLoading = false.obs;
  final isLoadingPartials = false.obs;

  // FIX: Variables para manejar parciales
  final partials = <ParcialInfo>[].obs;
  final idPartialSelected = "-1".obs;
  final hasErrorPartials = false.obs;
  late ParcialInfo partialSelected;

  // FIX: Agregar variable para almacenar las clases disponibles
  final clasesInfo = <ClaseInfo>[].obs;

  /// Conversores para compatibilidad con ParcialSelectorWidget
  ParcialInfo? get selectedPartialForWidget {
    if (partials.isEmpty || idPartialSelected.value == "-1") return null;
    try {
      return partials.firstWhere(
        (p) => p.id.toString() == idPartialSelected.value
      );
    } catch (e) {
      return null;
    }
  }

  /// Maneja cambio de parcial desde el widget unificado
  Future<void> onPartialChangedFromWidget(ParcialInfo? parcial) async {
    if (parcial != null) {
      await onChangePartial(parcial.id.toString());
    }
  }

  JustificationController({required this.jp});

  @override
  void onInit() async {
    // FIX: Cargar parciales primero, luego justificaciones
    await fetchPartials();
    super.onInit();
  }

  final int idPersonaEstudiante = dashboardController.representativeSelected!.idpersonaEstudiante;
  final int idPeriodo = dashboardController.representativeSelected!.idperiodo;
  final int idCursoParalelo = dashboardController.representativeSelected!.idcursoparalelo;
  final int idMatricula = dashboardController.representativeSelected!.idmatricula;
  final String token = dashboardController.modules.token;

  Future<void> fetchJustifications({bool isFirst = false}) async {

    if (!isFirst) {
      final conecction = ConnectionSubscriptionController.to.status.value;
      if (conecction == ConnecctionStatus.offline) {
        showSnackBar('¡No tienes conexión a internet!',
            type: TypeSnackBar.warning);
        return;
      }
    }

    try {
      isLoading.value = true;
      
      var response = await jp.getJustifications(
        idPeriodo: idPeriodo,
        idCursoParalelo: idCursoParalelo,
        idParcial: idPartialSelected.value != "-1" ? int.parse(idPartialSelected.value) : 0,
        idMatricula: idMatricula,
        idPersonaEstudiante: idPersonaEstudiante,
        token: token,
      );
      
      if (response.ok) {
        justifications.value = response.datos ?? [];
        // FIX: Almacenar las clases disponibles para reutilizar en registro
        clasesInfo.value = response.clasesInfo ?? [];
        
      } else {
        if (response.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: response.observacion);
        } else {
          showSnackBar(response.observacion, type: TypeSnackBar.warning);
        }
      }
    } catch (e, s) {
      if (kDebugMode) {
        _logger.e('''Error al cargar justificaciones: $e
        StackTrace: $s''');
      }

      showSnackBar(unexpectedError, type: TypeSnackBar.error);
      // saveError(
        // action: "get",
        // error: e.toString(),
        // stackTrace: s.toString(),
        // proceso: "fetchJustifications justification repre",
        // token: dashboardController.modules.token);

    }
    isLoading.value = false;
  }

  /// Obtiene los parciales disponibles y filtra los que no tienen idParametroCalificacion
  Future<void> fetchPartials() async {
    final conecction = ConnectionSubscriptionController.to.status.value;
    if (conecction == ConnecctionStatus.offline) {
      showSnackBar('¡No tienes conexión a internet!', type: TypeSnackBar.warning);
      return;
    }

    try {
      isLoadingPartials.value = true;
      hasErrorPartials.value = false;

      var parcialesResponse = await jp.getParciales(
        idCursoParalelo: idCursoParalelo,
        idMatricula: idMatricula,
        idPeriodo: idPeriodo,
        idPersonaEstudiante: idPersonaEstudiante,
        token: token
      );

      if (!parcialesResponse.ok) {
        if (parcialesResponse.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: parcialesResponse.observacion);
        }
        showSnackBar(parcialesResponse.observacion, type: TypeSnackBar.warning);
        hasErrorPartials.value = true;
        return;
      }

      if (parcialesResponse.datos.isEmpty) {
        showSnackBar("No hay parciales disponibles", type: TypeSnackBar.warning);
        hasErrorPartials.value = true;
        return;
      }

      partials.value = parcialesResponse.datos;

      final ParcialInfo? parcialEnCurso = partials.firstWhereOrNull(
        (element) => element.enCurso && element.estadoParcial == "ABIERTO"
      );

      if (parcialEnCurso != null) {
        partialSelected = parcialEnCurso;
        idPartialSelected.value = partialSelected.id.toString();
        
      } else if (partials.isNotEmpty) {
        partialSelected = partials.first;
        idPartialSelected.value = partialSelected.id.toString();
      }
      
      if (idPartialSelected.value != "-1") {
        await fetchJustifications(isFirst: true);
      }

    } catch (e, s) {
      _logger.e('''
      ERROR en fetchPartials:
      Mensaje: $e
      Stack: $s
      ''');
      
      hasErrorPartials.value = true;
      showSnackBar("Error al cargar parciales", type: TypeSnackBar.error);
      saveError(
        action: "get",
        error: e.toString(),
        stackTrace: s.toString(),
        proceso: "fetchPartials justification repre",
        token: dashboardController.modules.token,
      );
    }
    
    isLoadingPartials.value = false;
  }

  /// Cambia el parcial seleccionado y recarga las justificaciones
  /// 
  /// [value] identificador del parcial a seleccionar
  /// Resultado: actualiza justificaciones según el parcial seleccionado
  Future<void> onChangePartial(String? value) async {
    try {
      if (value != null && value != idPartialSelected.value) {
        
        partialSelected = partials.firstWhere((element) => element.id == int.parse(value));
        idPartialSelected.value = value;
        await fetchJustifications();
      }
    } catch (e, st) {
      _logger.e('''
      ERROR en onChangePartial:
      Mensaje: $e
      Stack: $st
      ''');
    }
  }

}
