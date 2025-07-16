import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/helper.dart';
import 'package:elize/app/data/models/personal/home_personal_response_model.dart';
import 'package:elize/app/data/models/personal/partial_curse_response_model.dart';
import 'package:elize/app/data/providers/personal/activity_provider.dart';
import 'package:elize/app/data/providers/personal/home_personal_provider.dart';
import 'package:elize/app/data/providers/personal/partiales_curse_provider.dart';
import 'package:elize/app/data/providers/personal/resource_personal_provider.dart';
import 'package:elize/app/data/providers/personal/comunication/personal_comunication_provider.dart';
import 'package:elize/app/modules/personal/personal-classroom/controllers/personal_classroom_controller.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:get/get.dart';
import 'package:logger/logger.dart';

class HomePersonalController extends GetxController {
  final logger = Logger(); // Para debugging del nuevo método
  final isLoading = false.obs;
  final isLoadingDP = false.obs;
  // final isLoadingAP = false.obs;
  // final loadingTotal = false.obs;

  HomePersonalProvider hpp;
  PartialCurseProvider pcp;
  PersonalComunicationProvider personalComunicationProvider;

  HomePersonalData? data;
  PartialCurse? dataPartial;

  Parcial? partialSelected;
  final partialSelectedTexto = ''.obs;
  Parcial? partialSelectedOther;

  HomePersonalController(
      {required this.hpp,
      required this.pcp,
      required this.personalComunicationProvider});

  @override
  void onReady() async {
    Get.put(PersonalResourceProvider());
    Get.put(ActivityProvider());

    await onRefreshData();
    super.onReady();
  }

  Future onRefreshData() async {
    // esperar todo de golpe
    await getPartialCurse();
    await getDataResumeWithComunications(); // ✅ NUEVO: Usar el método que obtiene comunicaciones directamente
    // await Future.wait([
    //   // await getActivePartial();
    //   // if (partialSelected?.idParcial != null)
    // ]);
  }

  // Future getActivePartial() async {
  //   try {
  //     isLoadingAP.value = true;
  //     var response = await rpp.getActualPartial(token: dashboardController.modules.token);
  //     if (response["ok"] == true) {
  //       var data = response["datos"];
  //       var personalClassRoomController = Get.find<PersonalClassRoomController>();
  //       // find partial selected
  //       partialSelected = dataPartial?.parciales?.firstWhereOrNull((element) => element.idParcial == data["id"]);
  //       partialSelectedTexto.value = "${partialSelected?.modalidadDetalle} - ${partialSelected?.nombre ?? ''}";
  //       partialSelectedOther = partialSelected;
  //       personalClassRoomController.partialSelected = partialSelected;
  //       personalClassRoomController.partialSelectedText.value = partialSelectedTexto.value;
  //     } else {
  //       showSnackBar(response["observacion"] ?? unexpectedError, type: TypeSnackBar.warning);
  //       // if (response.exit == true && GlobalMemory.to.isLogout == false) {
  //       //   logout(text: response.observacion);
  //       // } else {
  //       //   showSnackBar(response.observacion, type: TypeSnackBar.warning);
  //       // }
  //     }
  //   } catch (e, s) {
  //     if (kDebugMode) {
  //       print(e);
  //     }
  //     showSnackBar(unexpectedError, type: TypeSnackBar.error);
  //   } finally {
  //     // isLoading.value = false;
  //     isLoadingAP.value = false;
  //   }
  // }

  Future getDataResume() async {
    final conecction = ConnectionSubscriptionController.to.status.value;
    if (conecction == ConnecctionStatus.offline) {
      showSnackBar('¡No tienes conexión a internet!',
          type: TypeSnackBar.warning);
      // refreshController.refreshCompleted();
      return;
    }
    try {
      isLoading.value = true;
      var response = await hpp.getData(
          token: dashboardController.modules.token,
          idParcial: partialSelected!.idParcial!);
      if (response.ok) {
        data = response.datos;
      } else {
        // showSnackBar(response.observacion, type: TypeSnackBar.warning);
        if (response.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: response.observacion);
        } else {
          showSnackBar(response.observacion, type: TypeSnackBar.warning);
        }
      }
    } catch (e, s) {
      if (kDebugMode) {
        print(e);
      }
      showSnackBar(unexpectedError, type: TypeSnackBar.error);
      saveError(
          action: "get",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "getDataResume home personal ",
          token: dashboardController.modules.token);
    } finally {
      isLoading.value = false;
    }
  }

  /// Obtiene los datos del resumen usando el PersonalComunicationProvider
  /// en lugar del endpoint original para mayor consistencia
  /// ✅ FIX: Implementado con fallback automático para errores 502
  Future getDataResumeWithComunications() async {
    final conecction = ConnectionSubscriptionController.to.status.value;
    if (conecction == ConnecctionStatus.offline) {
      showSnackBar('¡No tienes conexión a internet!',
          type: TypeSnackBar.warning);
      return;
    }

    try {
      isLoading.value = true;

      logger.i('🔄 [HomePersonal] Intentando nuevo método con PersonalComunicationProvider...');
      
      // ✅ CONSERVADOR: Solo obtener comunicaciones del personal para evitar sobrecarga
      // La información de representantes se mantendrá del endpoint original por ahora
      final personalCommunications =
          await personalComunicationProvider.getComunications(
        token: dashboardController.modules.token,
        idperiodo: GlobalMemory.to.periodSelected.idperiodo,
        idpersona: GlobalMemory.to.institution.idpersona,
        idinstitucion: GlobalMemory.to.institution.idinstitucion,
        isPersonal: 1, // Solo personal
        categoria: 0,
        tipo: 0,
        prioridad: 0,
        archivo: 0,
        page: 1,
        search: '',
      );

      if (personalCommunications.ok == true) {
        logger.i('✅ [HomePersonal] Comunicaciones del personal obtenidas: ${personalCommunications.datos?.length ?? 0}');
        
        // Calcular estadísticas solo del personal
        final personalStats = _calculateCommunicationStats(personalCommunications.datos ?? []);
        
        logger.i('''📊 [HomePersonal] Stats Personal - Enviadas: ${personalStats['enviadas']}, Leídas: ${personalStats['leidas']}, %: ${personalStats['porcentaje']}''');

        // Obtener datos del aula del endpoint original (incluye stats de representantes)
        var originalResponse = await hpp.getData(
            token: dashboardController.modules.token,
            idParcial: partialSelected!.idParcial!);

        if (originalResponse.ok) {
          // ✅ HÍBRIDO: Combinar stats del personal calculados con datos originales
          final comunicacionesHibridas = Comunicaciones(
            personal: InfoComunicaciones(
              enviadas: personalStats['enviadas'],
              leidas: personalStats['leidas'],
              porcentaje: personalStats['porcentaje'],
            ),
            // Mantener los datos de representantes del endpoint original
            representanttes: originalResponse.datos!.comunicaciones.representanttes ?? 
                InfoComunicaciones(enviadas: 0, leidas: 0, porcentaje: 0.0),
          );

          data = HomePersonalData(
            comunicaciones: comunicacionesHibridas,
            aula: originalResponse.datos!.aula,
          );
          
          logger.i('✅ [HomePersonal] Método híbrido completado exitosamente');
          return; // Éxito - salir del método
        }
      }
      
      // Si llegamos aquí, algo falló - ejecutar fallback
      logger.w('⚠️ [HomePersonal] Fallo en método híbrido, ejecutando fallback...');
      await getDataResume();
      
    } catch (e, s) {
      // ✅ FALLBACK ROBUSTO: Detectar errores específicos del servidor
      final isServerError = e.toString().contains('502') || 
                           e.toString().contains('Bad Gateway') ||
                           e.toString().contains('Server Error');
      
      if (isServerError) {
        logger.w('🔧 [HomePersonal] Error 502 detectado, usando fallback inmediato');
      } else {
        logger.e('❌ [HomePersonal] Error en nuevo método: $e');
      }
      
      // Ejecutar fallback en todos los casos
      try {
        await getDataResume();
        logger.i('✅ [HomePersonal] Fallback ejecutado exitosamente');
      } catch (fallbackError) {
        logger.e('❌ [HomePersonal] Error crítico - fallback también falló: $fallbackError');
        
        if (kDebugMode) {
          print('Error original: $e');
          print('Error fallback: $fallbackError');
        }
        
        showSnackBar(unexpectedError, type: TypeSnackBar.error);
        saveError(
          action: "get",
          error: 'Original: $e | Fallback: $fallbackError',
          stackTrace: s.toString(),
          proceso: "getDataResumeWithComunications home personal - fallback crítico",
          token: dashboardController.modules.token
        );
      }
    } finally {
      isLoading.value = false;
    }
  }

  /// Calcula las estadísticas de comunicaciones a partir de una lista de comunicaciones
  Map<String, dynamic> _calculateCommunicationStats(
      List<dynamic> comunicaciones) {
    if (comunicaciones.isEmpty) {
      return {
        'enviadas': 0,
        'leidas': 0,
        'porcentaje': 0.0,
      };
    }

    int totalEnviadas = comunicaciones.length;
    int totalLeidas = 0;

    // ✅ MEJORADO: Lógica más robusta para determinar comunicaciones "leídas"
    for (var comunicacion in comunicaciones) {
      bool esLeida = false;
      
      // Verificar si tiene respuestas (indica que fue leída e interactuada)
      if (comunicacion.respuestas != null && comunicacion.respuestas.isNotEmpty) {
        esLeida = true;
      }
      // Verificar si tiene fecha de lectura específica (si el campo existe)
      else if (comunicacion.fechaLectura != null) {
        esLeida = true;
      }
      // Para comunicaciones tipo anuncio/circular, considerar como leída
      // si no requiere respuesta y han pasado más de 24h desde creación
      else if (comunicacion.fechaCreacion != null && 
               comunicacion.idcategoria != 1) { // 1 = categoria que requiere respuesta
        final horasTranscurridas = DateTime.now().difference(comunicacion.fechaCreacion).inHours;
        if (horasTranscurridas > 24) {
          esLeida = true; // Asumir como leída después de 24h para comunicaciones informativas
        }
      }
      
      if (esLeida) {
        totalLeidas++;
      }
    }

    double porcentaje =
        totalEnviadas > 0 ? (totalLeidas / totalEnviadas) * 100 : 0.0;

    return {
      'enviadas': totalEnviadas,
      'leidas': totalLeidas,
      'porcentaje': porcentaje,
    };
  }

  void changePartial(Parcial? parcial) {
    partialSelectedOther = parcial;
    if (dashboardController.idModuleSelected.value == 13) {
      Get.find<PersonalClassRoomController>().getData();
    }

    // getDataResume();
  }

  Future getPartialCurse({int? idParcial}) async {
    try {
      // var box = GlobalMemory.to.box;
      // si tyene datos en la base de datos local
      isLoadingDP.value = true;
      // box.remove('partialCurse');
      var personalClassRoomController = Get.find<PersonalClassRoomController>();
      // if (box.hasData('partialCurse')) {
      //   var data = box.read('partialCurse');
      //   dataPartial = PartialCurse.fromJson(data);
      //   personalClassRoomController.cursosParalelosView.value = dataPartial!.cursosParalelos ?? [];
      //   personalClassRoomController.dataPartial = dataPartial;
      //   return;
      // }
      var response = await pcp.getData(
          token: dashboardController.modules.token, idParcial: idParcial);
      if (response.ok!) {
        dataPartial = response.datos!;

        personalClassRoomController.cursosParalelosView.value =
            dataPartial!.cursosParalelos ?? [];
        // box.write('partialCurse', dataPartial!.toJson());

        personalClassRoomController.dataPartial = dataPartial;

        partialSelected = dataPartial?.parciales
                ?.firstWhereOrNull((element) => element.enCurso == true) ??
            dataPartial?.parciales?.first;
        partialSelectedTexto.value =
            "${partialSelected?.modalidadDetalle} - ${partialSelected?.nombre ?? ''}";
        if (idParcial == null) {
          partialSelectedOther = partialSelected;
          personalClassRoomController.partialSelected = partialSelected;
          personalClassRoomController.partialSelectedText.value =
              partialSelectedTexto.value;
        }
      } else {
        if (response.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: response.observacion);
        } else {
          showSnackBar(response.observacion!, type: TypeSnackBar.warning);
        }
      }
    } catch (e, s) {
      if (kDebugMode) {
        print(e);
      }
      showSnackBar(unexpectedError, type: TypeSnackBar.error);
      saveError(
          action: "get",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "getPartialCurse home personal ",
          token: dashboardController.modules.token);
    } finally {
      isLoadingDP.value = false;
    }
  }
}
