import 'dart:async';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/representative/comunication_response_model.dart';
import 'package:elize/app/data/providers/representative/comunication_provider.dart';
import 'package:elize/app/modules/comunication-chat/controllers/comunication_chat_controller.dart';
import 'package:elize/app/modules/representative/comunications-detail/controllers/comunication_detail_controller.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ComunicationsController extends GetxController {
  ComunicationProvider cp;
  ComunicationsController({required this.cp});

  final isActive = 0.obs;

  final searchController = TextEditingController();
  final searchController2 = TextEditingController();

  late ScrollController scrollController;
  late ScrollController scrollController2;

  Timer? _debounce;
  Timer? _debounce2;

  final isLoading = false.obs;
  final isLoading2 = false.obs;

  bool noMoreData = false;
  bool noMoreData2 = false;

  int page = 1;
  int page2 = 1;

  RxList<Comunication> coonicationsDontRead = <Comunication>[].obs;

  RxList<Comunication> comunicationsRead = <Comunication>[].obs;

  @override
  void onInit() {
    // classRoom = Get.arguments as ClassRoom;
    scrollController = ScrollController();
    scrollController2 = ScrollController();
    scrollController.addListener(() async {
      if (scrollController.position.pixels == scrollController.position.maxScrollExtent) {
        if (isLoading.value || noMoreData) {
          return;
        }
        await fetchActiveTask();
      }
    });
    scrollController2.addListener(() async {
      if (scrollController2.position.pixels == scrollController2.position.maxScrollExtent) {
        if (isLoading2.value || noMoreData2) {
          return;
        }
        await fetchFinishTask();
      }
    });
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();

    fetchActiveTask(isFirst: true);
    fetchFinishTask(isFirst: true);
  }

  @override
  void onClose() {
    // scrollController.dispose();
    // scrollController2.dispose();
    super.onClose();
  }

  Future<void> fetchActiveTask({
    bool isFirst = false,
    bool search = false,
  }) async {
    try {
      // if (isFirst) {
      final conecction = ConnectionSubscriptionController.to.status.value;
      if (conecction == ConnecctionStatus.offline) {
        showSnackBar('¡No tienes conexión a internet!', type: TypeSnackBar.warning);
        return;
      }
      if (GlobalMemory.to.dataNotification != null) {
        // esperar a que se monte
        // while (!Get.isRegistered<ComunicationDetailController>()) {
        //   await Future.delayed(const Duration(milliseconds: 200));
        //   // si estoy cargando aguantarme hasta que termine de cargar
        //   while (Get.find<ComunicationDetailController>().isLoading.value) {
        //     await Future.delayed(const Duration(milliseconds: 200));
        //   }
        // }
        while (!Get.isRegistered<ComunicationDetailController>()) {
          // Si estoy cargando, aguantarme hasta que termine de cargar
          await Future.delayed(const Duration(milliseconds: 200));
        }

        // Verificar si el controlador está cargando
        while (Get.find<ComunicationDetailController>().isLoading.value) {
          await Future.delayed(const Duration(milliseconds: 200));
        }
      }
      // }

      if (isFirst) {
        page = 1;
        noMoreData = false;
      }
      isLoading.value = true;
      var response = await cp.getComunications(
        idPersonaEstudiante: dashboardController.representativeSelected!.idpersonaEstudiante,
        idPersonaRepresentante: GlobalMemory.to.institution.idpersona,
        tipo: 1,
        page: page,
        search: searchController.text,
        token: dashboardController.modules.token,
      );
      if (response.ok) {
        if (response.datos!.isNotEmpty) {
          if (page == 1) {
            coonicationsDontRead.clear();
          }
          if (response.datos!.length < 10) {
            noMoreData = true;
          }
          coonicationsDontRead.addAll(response.datos!);
        } else {
          if (isFirst) {
            coonicationsDontRead.clear();
          }

          noMoreData = true;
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
        print(e);
      }
      if (!isFirst) {
        showSnackBar(unexpectedError, type: TypeSnackBar.error);
      }
      saveError(
          action: "get",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "fetchActiveTAsk comunications repre",
          token: dashboardController.modules.token);
    }
    isLoading.value = false;
    page++;
  }

  Future<void> fetchFinishTask({
    bool isFirst = false,
    bool search = false,
  }) async {
    try {
      // if (!isFirst) {
      final conecction = ConnectionSubscriptionController.to.status.value;
      if (conecction == ConnecctionStatus.offline) {
        showSnackBar('¡No tienes conexión a internet!', type: TypeSnackBar.warning);
        return;
      }
      if (GlobalMemory.to.dataNotification != null) {
        // esperar a que se monte
        // while (!Get.isRegistered<ComunicationDetailController>()) {
        //   // si estoy cargando aguantarme hasta que termine de cargar
        //   await Future.delayed(const Duration(milliseconds: 200));
        //   while (Get.find<ComunicationDetailController>().isLoading.value) {
        //     await Future.delayed(const Duration(milliseconds: 200));
        //   }
        // }

        while (!Get.isRegistered<ComunicationDetailController>()) {
          // Si estoy cargando, aguantarme hasta que termine de cargar
          await Future.delayed(const Duration(milliseconds: 200));
        }

        // Verificar si el controlador está cargando
        while (Get.find<ComunicationDetailController>().isLoading.value) {
          await Future.delayed(const Duration(milliseconds: 200));
        }
      }
      // }

      if (isFirst) {
        page2 = 1;
        noMoreData2 = false;
      }
      isLoading2.value = true;
      var response = await cp.getComunications(
        idPersonaEstudiante: dashboardController.representativeSelected!.idpersonaEstudiante,
        idPersonaRepresentante: GlobalMemory.to.institution.idpersona,
        tipo: 2,
        page: page2,
        search: searchController2.text,
        token: dashboardController.modules.token,
      );
      if (response.ok) {
        if (response.datos!.isNotEmpty) {
          if (page2 == 1) {
            comunicationsRead.clear();
          }
          if (response.datos!.length < 10) {
            noMoreData2 = true;
          }
          comunicationsRead.addAll(response.datos!);
        } else {
          if (isFirst) {
            comunicationsRead.clear();
          }
          noMoreData2 = true;
        }

        // print(listActivitiesActives);
      } else {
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
      if (!isFirst) {
        showSnackBar(unexpectedError, type: TypeSnackBar.error);
      }
      saveError(
          action: "get",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "fetchcFinishTask comunications repre",
          token: dashboardController.modules.token);
    }
    isLoading2.value = false;
    page2++;
  }

  void onSearchChanged() {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 1000), () {
      // Hacer la petición de búsqueda aquí
      fetchActiveTask(isFirst: true, search: true);
    });
  }

  void onSearchChanged2() {
    if (_debounce2?.isActive ?? false) _debounce2!.cancel();
    _debounce2 = Timer(const Duration(milliseconds: 1000), () {
      // Hacer la petición de búsqueda aquí
      fetchFinishTask(isFirst: true, search: true);
    });
  }

  void clearSearch() {
    searchController.clear();

    // clear focus and close keyboard
    Get.focusScope!.unfocus();
    fetchActiveTask(isFirst: true);
  }

  void clearSearch2() {
    searchController2.clear();

    // clear focus and close keyboard
    Get.focusScope!.unfocus();
    fetchFinishTask(isFirst: true);
  }

  void addComunication(Comunication comunication) {
    // only push home becose is rigth now
    coonicationsDontRead.insert(0, comunication);
    // delete last element
// para analizar
    // coonicationsDontRead.removeLast();
  }

  void onTapComunication({required Comunication comunication, bool goTochat = false}) async {
    if (Get.focusScope != null) {
      Get.focusScope!.unfocus();
    }

    if (isLoading.value) return;
    comunication.visto = true;

    // dontReadComunications.refresh();
    // si ya existe la pagina de comunication detail borrala y crea una nueva

    if (goTochat) {
      if (Get.isRegistered<ComunicationChatController>()) {
        // Get.back();

        // await 1.delay(); // Espera un momento para asegurar la eliminación
        ComunicationChatController controller = Get.find();
        controller.comunication = comunication;
        controller.getDetail();
      } else {
        Get.toNamed(Routes.COMUNICATION_CHAT, arguments: comunication);
      }
    } else {
      if (Get.isRegistered<ComunicationDetailController>()) {
        Get.back();
        await 1.delay();
      }
      Get.toNamed(Routes.comunicationDetail, arguments: comunication);
    }
    GlobalMemory.to.dataNotification = null;
  }
}
