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

class HomePersonalController extends GetxController {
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
  Future getDataResumeWithComunications() async {
    final conecction = ConnectionSubscriptionController.to.status.value;
    if (conecction == ConnecctionStatus.offline) {
      showSnackBar('¡No tienes conexión a internet!',
          type: TypeSnackBar.warning);
      return;
    }

    try {
      isLoading.value = true;

      // ✅ FIX: Usar PersonalComunicationProvider en lugar del endpoint original
      // Obtener comunicaciones del personal
      final personalCommunications =
          await personalComunicationProvider.getComunications(
        token: dashboardController.modules.token,
        idperiodo: GlobalMemory.to.periodSelected.idperiodo,
        idpersona: GlobalMemory.to.institution.idpersona,
        idinstitucion: GlobalMemory.to.institution.idinstitucion,
        isPersonal: 1, // Personal
        categoria: 0, // Todas las categorías
        tipo: 0, // Todos los tipos
        prioridad: 0, // Todas las prioridades
        archivo: 0, // Con y sin archivos
        page: 1,
        search: '',
      );

      // Obtener comunicaciones enviadas a representantes
      final representativesCommunications =
          await personalComunicationProvider.getComunications(
        token: dashboardController.modules.token,
        idperiodo: GlobalMemory.to.periodSelected.idperiodo,
        idpersona: GlobalMemory.to.institution.idpersona,
        idinstitucion: GlobalMemory.to.institution.idinstitucion,
        isPersonal: 0, // Representantes
        categoria: 0, // Todas las categorías
        tipo: 0, // Todos los tipos
        prioridad: 0, // Todas las prioridades
        archivo: 0, // Con y sin archivos
        page: 1,
        search: '',
      );

      if (personalCommunications.ok == true &&
          representativesCommunications.ok == true) {
        // Calcular estadísticas de comunicaciones del personal
        final personalStats =
            _calculateCommunicationStats(personalCommunications.datos ?? []);
        final representativesStats = _calculateCommunicationStats(
            representativesCommunications.datos ?? []);

        // ✅ NUEVO: Crear los datos con las estadísticas calculadas
        final comunicaciones = Comunicaciones(
          personal: InfoComunicaciones(
            enviadas: personalStats['enviadas'],
            leidas: personalStats['leidas'],
            porcentaje: personalStats['porcentaje'],
          ),
          representanttes: InfoComunicaciones(
            enviadas: representativesStats['enviadas'],
            leidas: representativesStats['leidas'],
            porcentaje: representativesStats['porcentaje'],
          ),
        );

        // Mantener los datos del aula del endpoint original
        var originalResponse = await hpp.getData(
            token: dashboardController.modules.token,
            idParcial: partialSelected!.idParcial!);

        if (originalResponse.ok) {
          // Combinar las comunicaciones calculadas con los datos originales del aula
          data = HomePersonalData(
            comunicaciones:
                comunicaciones, // Usar las comunicaciones calculadas
            aula: originalResponse
                .datos!.aula, // Mantener los datos del aula originales
          );
        }
      } else {
        // Fallback al método original si algo falla
        await getDataResume();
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
          proceso: "getDataResumeWithComunications home personal",
          token: dashboardController.modules.token);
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

    // Contar las comunicaciones que han sido leídas
    for (var comunicacion in comunicaciones) {
      // Verificar si tiene respuestas (indica que fue leída)
      if (comunicacion.respuestas != null &&
          comunicacion.respuestas.isNotEmpty) {
        totalLeidas++;
      }
      // O verificar un campo específico de estado de lectura si existe
      // if (comunicacion.fechaLectura != null) {
      //   totalLeidas++;
      // }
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
