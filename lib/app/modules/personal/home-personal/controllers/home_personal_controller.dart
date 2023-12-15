import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/personal/home_personal_response_model.dart';
import 'package:elize/app/data/models/personal/partial_curse_response_model.dart';
import 'package:elize/app/data/providers/personal/home_personal_provider.dart';
import 'package:elize/app/data/providers/personal/partiales_curse_provider.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:get/get.dart';

class HomePersonalController extends GetxController {
  final isLoading = false.obs;
  final isLoadingc = false.obs;
  // final loadingTotal = false.obs;

  HomePersonalProvider hpp;
  PartialCurseProvider pcp;

  HomePersonalData? data;
  PartialCurse? dataPartial;
  final cursosParalelosView = <CursoParalelo>[].obs;
  Parcial? partialSelected;

  HomePersonalController({required this.hpp, required this.pcp});

  @override
  void onReady() async {
    await onRefreshData();
    super.onReady();
  }

  Future onRefreshData() async {
    await getPartialCurse();
    if (partialSelected?.idParcial != null) await getDataResume();
  }

  Future getDataResume() async {
    final conecction = ConnectionSubscriptionController.to.status.value;
    if (conecction == ConnecctionStatus.offline) {
      showSnackBar('¡No tienes conexión a internet!', type: TypeSnackBar.warning);
      // refreshController.refreshCompleted();
      return;
    }
    try {
      isLoading.value = true;

      var response =
          await hpp.getData(token: dashboardController.modules.token, idParcial: partialSelected!.idParcial!);
      if (response.ok) {
        data = response.datos[0];
      } else {
        // showSnackBar(response.observacion, type: TypeSnackBar.warning);
        if (response.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: response.observacion);
        } else {
          showSnackBar(response.observacion, type: TypeSnackBar.warning);
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      showSnackBar(unexpectedError, type: TypeSnackBar.error);
    } finally {
      isLoading.value = false;
    }
  }

  Future getPartialCurse() async {
    try {
      var box = GlobalMemory.to.box;
      // si tyene datos en la base de datos local
      isLoadingc.value = true;
      // box.remove('partialCurse');
      if (box.hasData('partialCurse')) {
        var data = box.read('partialCurse');
        dataPartial = PartialCurse.fromJson(data);
        cursosParalelosView.value = dataPartial!.cursosParalelos??[];
        partialSelected = dataPartial!.parciales!.firstWhereOrNull((element) => element.enCurso!);
        return;
      }
      var response = await pcp.getData(token: dashboardController.modules.token);
      if (response.ok!) {
        dataPartial = response.datos!;
        cursosParalelosView.value = dataPartial!.cursosParalelos??[];
        box.write('partialCurse', dataPartial);
        partialSelected = dataPartial!.parciales!.firstWhereOrNull((element) => element.enCurso!);
      } else {
        if (response.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: response.observacion);
        } else {
          showSnackBar(response.observacion!, type: TypeSnackBar.warning);
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      showSnackBar(unexpectedError, type: TypeSnackBar.error);
    } finally {
      isLoadingc.value = false;
    }
  }
}
