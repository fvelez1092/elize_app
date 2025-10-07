import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/helper.dart';
import 'package:elize/app/data/models/representative/collecting_response_model.dart';
import 'package:elize/app/data/models/representative/made_payments_response_model.dart';
import 'package:elize/app/data/providers/representative/collecting_provider.dart';
import 'package:elize/app/data/providers/representative/expired_wallet_provider.dart';
import 'package:elize/app/data/providers/representative/made_payments_provider.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
// import 'package:pull_to_refresh/pull_to_refresh.dart';

class CollectingController extends GetxController {
  final isLoading = false.obs;
  final isLoading2 = false.obs;
  DataCollecting? data;
  // final refreshController = RefreshController(initialRefresh: false);
  final pays = <int, double>{}.obs;

  final totalExpiredWallet = "0.00".obs;
  final totalPayMade = "0.00".obs;

  List<MadePayment>? madePayment;

  CollectingProvider cp;
  ExpiredWalletProvider ewp;
  MadePaymentsProvider mpp;

  CollectingController(
      {required this.cp, required this.ewp, required this.mpp});

  @override
  void onInit() async {
    // llamar varias peticones al mismo tiempo
    await refresPage();
    super.onInit();
  }

  Future<void> refresPage() async {
    final conecction = ConnectionSubscriptionController.to.status.value;
    if (conecction == ConnecctionStatus.offline) {
      showSnackBar('¡No tienes conexión a internet!',
          type: TypeSnackBar.warning);
      // refreshController.refreshCompleted();
      return;
    }
    await Future.wait([
      fetchProducts(isFirst: true),
      fetchExpiredWallet(),
      fetchTotalPay(),
      fetchMoviments(),
    ]);
  }

  Future<void> fetchMoviments() async {
    try {
      isLoading2.value = true;
      var response = await mpp.getMoviments(
        token: dashboardController.modules.token,
        idPersonaEstudiante:
            dashboardController.representativeSelected!.idpersonaEstudiante,
      );
      if (response.ok) {
        madePayment = response.datos!;
      } else {
        if (response.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: response.observacion);
        } else {
          showSnackBar(response.observacion, type: TypeSnackBar.warning);
        }
      }
    } catch (e, s) {
      if (kDebugMode) {
        logger.e(e);
      }
      showSnackBar(unexpectedError, type: TypeSnackBar.warning);
      saveError(
          action: "get",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "fetchMoviments collecting",
          token: dashboardController.modules.token);
    }
    isLoading2.value = false;
  }

  Future<void> fetchTotalPay() async {
    try {
      var response = await ewp.getTotalPay(
        token: dashboardController.modules.token,
        idPersonaEstudiante:
            dashboardController.representativeSelected!.idpersonaEstudiante,
      );
      if (response.ok) {
        totalPayMade.value = response.datos![0].total;
      } else {
        if (response.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: response.observacion);
        } else {
          showSnackBar(response.observacion, type: TypeSnackBar.warning);
        }
      }
    } catch (e, s) {
      if (kDebugMode) {
        logger.e(e);
      }
      showSnackBar(unexpectedError, type: TypeSnackBar.warning);
      saveError(
          action: "get",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "fetchTotalPay collecting",
          token: dashboardController.modules.token);
    }
  }

  Future<void> fetchExpiredWallet() async {
    try {
      var response = await ewp.getExpiredWallet(
        token: dashboardController.modules.token,
        idPersonaEstudiante:
            dashboardController.representativeSelected!.idpersonaEstudiante,
      );
      if (response.ok) {
        totalExpiredWallet.value = response.datos![0].total;
      } else {
        if (response.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: response.observacion);
        } else {
          showSnackBar(response.observacion, type: TypeSnackBar.warning);
        }
      }
    } catch (e, s) {
      if (kDebugMode) {
        logger.e(e);
      }
      showSnackBar("Error al recuperar cartera vencida",
          type: TypeSnackBar.warning);
      saveError(
          action: "get",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "fetchExpiredWallet collecting",
          token: dashboardController.modules.token);
    }
  }

  Future<void> fetchProducts({bool isFirst = false}) async {
    try {
      if (isFirst) {
        isLoading.value = true;
        // data = null;
      }
      pays.clear();
      var response = await cp.getProducts(
        idPersonaEstudiante:
            dashboardController.representativeSelected!.idpersonaEstudiante,
        token: dashboardController.modules.token,
      );
      // sort by date desc
      if (response.ok) {
        data = response.datos!.isEmpty ? null : response.datos![0];
      } else {
        if (response.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: response.observacion);
        } else {
          showSnackBar(response.observacion, type: TypeSnackBar.warning);
        }
      }
    } catch (e, s) {
      if (kDebugMode) {
        logger.e(e);
      }
      if (!isFirst) {
        showSnackBar(unexpectedError, type: TypeSnackBar.error);
      }
      saveError(
          action: "get",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "fetchProducts collecting",
          token: dashboardController.modules.token);
    }
    isLoading.value = false;
    // refreshController.refreshCompleted();
    // refreshController.loadComplete();
  }
}
