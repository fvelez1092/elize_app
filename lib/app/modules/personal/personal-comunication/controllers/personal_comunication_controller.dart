import 'dart:async';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/personal/comunication/filter_comunication_response_model.dart';
import 'package:elize/app/data/models/personal/comunication/personal_comunication_response_model.dart';
import 'package:elize/app/data/providers/personal/comunication/filter_comunication_provider.dart';
import 'package:elize/app/data/providers/personal/comunication/personal_comunication_provider.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PersonalComunicationController extends GetxController {
  final searchController = TextEditingController();
  final searchControllerPerso = TextEditingController();
  Timer? _debounce;
  int page = 1;
  bool noMoreData = false;
  final isLoading = true.obs;

  Timer? _debouncePerso;
  int pagePerso = 1;
  bool noMoreDataPerso = false;
  final isLoadingPerso = false.obs;

  final isPerso = 0.obs;
  ScrollController scrollController1 = ScrollController();
  ScrollController scrollController2 = ScrollController();

  FilterComunicationProvider fp;
  PersonalComunicationProvider pc;
  FilterComunication? filterComunication;
  List<PersonalComunication> comunicationsRepre = [];
  List<PersonalComunication> comunicationsPerso = [];
  final categorySelectedRepre = 0.obs;
  final categorySelectedPerso = 0.obs;
  final typeSelectedRepre = 0.obs;
  final typeSelectedPerso = 0.obs;
  final prioritySelectedRepre = 0.obs;
  final prioritySelectedPerso = 0.obs;
  final fileSelectedRepre = 0.obs;
  final fileSelectedPerso = 0.obs;
  final dateSelected = "".obs;

  PersonalComunicationController({required this.fp, required this.pc});

  // List<ModulosDetalle> get subModules =>
  //     dashboardController.modulesMain.firstWhere((element) => element.id == 7).modulosDetalle!;
  List<String> aux = dashboardController.modulesMain
      .firstWhere((element) => element.id == 7)
      .modulosDetalle!
      .map((e) => e.tipo?.capitalizeFirst! ?? "desconocido")
      .toList();
  bool get isPersonal => aux.length == 1
      ? aux[0].toLowerCase() == "personal"
          ? true
          : false
      : isPerso.value == 1;

  @override
  void onInit() async {
    await fetchFilters();

    await fetchComunicationsRepre(isFirst: true);

    scrollController1.addListener(() {
      if (scrollController1.position.pixels ==
          scrollController1.position.maxScrollExtent) {
        // creo que si le le pongo el async await no tiene sentido, poner esto pero por si acaso
        if (isLoading.value || noMoreData) {
          return;
        }
        fetchComunicationsRepre();
      }
    });
    
    if (aux.contains("personal")) {
      await fetchComunicationsPerso(isFirst: true);
      scrollController2.addListener(() {
        if (scrollController2.position.pixels ==
            scrollController2.position.maxScrollExtent) {
          if (isLoadingPerso.value || noMoreDataPerso) {
            return;
          }
          fetchComunicationsPerso();
        }
      });
    }

    // Listener para cambio de pestañas - cargar datos automáticamente
    if (aux.length > 1) {
      isPerso.listen((tabIndex) {
        if (kDebugMode) {
          print('🔄 Cambio de pestaña detectado: ${tabIndex == 0 ? "Representante" : "Personal"}');
        }
        
        if (tabIndex == 1) {
          // Cambió a pestaña "Personal"
          if (comunicationsPerso.isEmpty && !isLoadingPerso.value) {
            if (kDebugMode) {
              print('📋 Cargando comunicaciones de Personal automáticamente...');
            }
            fetchComunicationsPerso(isFirst: true);
          }
        } else {
          // Cambió a pestaña "Representante"  
          if (comunicationsRepre.isEmpty && !isLoading.value) {
            if (kDebugMode) {
              print('📋 Cargando comunicaciones de Representante automáticamente...');
            }
            fetchComunicationsRepre(isFirst: true);
          }
        }
      });
    }

    super.onInit();
  }

  Future<void> fetchOnchangeFilters() async {
    try {
      if (isPersonal) {
        if (scrollController2.hasClients) {
          scrollController2.jumpTo(0);
        }
        fetchComunicationsPerso(isFirst: true);
      } else {
        if (scrollController1.hasClients) {
          scrollController1.jumpTo(0);
        }
        fetchComunicationsRepre(isFirst: true);
      }
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }
  }

  Future<void> fetchFilters() async {
    try {
      // if (isFirst) {
      final conecction = ConnectionSubscriptionController.to.status.value;
      if (conecction == ConnecctionStatus.offline) {
        showSnackBar('¡No tienes conexión a internet!',
            type: TypeSnackBar.warning);
        return;
      }
      var response = await fp.getFiltros(
          token: dashboardController.modules.token,
          idinstitucion: GlobalMemory.to.institution.idinstitucion);
      if (response.ok ?? false) {
        filterComunication = response.datos;
        categorySelectedRepre.value =
            filterComunication!.categoriasRepresentante![0].id!;
        categorySelectedPerso.value =
            filterComunication!.categoriasPersonal![0].id!;
        typeSelectedRepre.value =
            filterComunication!.tiposRepresentante![0].id!;
        typeSelectedPerso.value = filterComunication!.tiposPersonal![0].id!;
        prioritySelectedRepre.value = filterComunication!.prioridad![0].id!;
        fileSelectedRepre.value = filterComunication!.archivos![0].id!;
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
      showSnackBar(unexpectedError, type: TypeSnackBar.error);
      saveError(
          action: "get",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "getFilters comunication personal",
          token: dashboardController.modules.token);
    }
  }

  void addComunication(PersonalComunication com) {
    // isLoading.value = true;
    // com.tipoComunicacion = com.tipoComunicacion!.toLowerCase();
    // comunicationsPerso.insert(0, com);
    // isLoading.value = false;
  }

  Future<void> fetchComunicationsRepre({
    bool isFirst = false,
    bool search = false,
  }) async {
    try {
      // if (isFirst) {
      final conecction = ConnectionSubscriptionController.to.status.value;
      if (conecction == ConnecctionStatus.offline) {
        showSnackBar('¡No tienes conexión a internet!',
            type: TypeSnackBar.warning);
        return;
      }
      // }

      isLoading.value = true;
      if (isFirst) {
        page = 1;
        noMoreData = false;
        comunicationsRepre.clear();
      } else {
        page++;
        // poner el scroll un poquito mas abajo
        // esperar 0.5 segundos
        await 0.1.delay();
        scrollController1.animateTo(scrollController1.position.pixels + 200,
            duration: const Duration(milliseconds: 500), curve: Curves.ease);
      }
      // await 1.delay();
      var response = await pc.getComunications(
        idinstitucion: GlobalMemory.to.institution.idinstitucion,
        idperiodo: GlobalMemory.to.periodSelected.idperiodo,
        idpersona: GlobalMemory.to.institution.idpersona,
        isPersonal: 0,
        categoria: categorySelectedRepre.value,
        tipo: typeSelectedRepre.value,
        prioridad: prioritySelectedRepre.value,
        archivo: fileSelectedRepre.value,
        // fecha: dateSelected.value,
        page: page,
        search: searchController.text,
        token: dashboardController.modules.token,
      );
      if (response.ok ?? false) {
        if (response.datos!.isNotEmpty) {
          if (page == 1) {
            comunicationsRepre.clear();
          }
          comunicationsRepre.addAll(response.datos!);
          if (response.datos!.length < 10) {
            noMoreData = true;
            // showSnackBar('No hay más datos', type: TypeSnackBar.info);
            // add comunication vacia
            comunicationsRepre.add(PersonalComunication());
          }
        } else {
          if (isFirst) {
            comunicationsRepre.clear();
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
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      if (!isFirst) {
        page--;
      }
      // if (!isFirst) {
      showSnackBar(unexpectedError, type: TypeSnackBar.error);
      // }
    }
    isLoading.value = false;
    // page++;
  }

  Future<void> fetchComunicationsPerso({
    bool isFirst = false,
    bool search = false,
  }) async {
    try {
      // if (isFirst) {
      final conecction = ConnectionSubscriptionController.to.status.value;
      if (conecction == ConnecctionStatus.offline) {
        showSnackBar('¡No tienes conexión a internet!',
            type: TypeSnackBar.warning);
        return;
      }
      // }

      if (isFirst) {
        pagePerso = 1;
        noMoreDataPerso = false;
        comunicationsPerso.clear();
      } else {
        pagePerso++;
        await 0.1.delay();
        scrollController2.animateTo(scrollController2.position.pixels + 200,
            duration: const Duration(milliseconds: 500), curve: Curves.ease);
      }
      isLoadingPerso.value = true;
      var response = await pc.getComunications(
        idinstitucion: GlobalMemory.to.institution.idinstitucion,
        idperiodo: GlobalMemory.to.periodSelected.idperiodo,
        idpersona: GlobalMemory.to.institution.idpersona,
        isPersonal: 1,
        categoria: categorySelectedPerso.value,
        tipo: typeSelectedPerso.value,
        prioridad: prioritySelectedPerso.value,
        archivo: fileSelectedPerso.value,
        // fecha: dateSelected.value,
        page: pagePerso,
        search: searchControllerPerso.text,
        token: dashboardController.modules.token,
      );
      if (response.ok ?? false) {
        if (response.datos!.isNotEmpty) {
          if (pagePerso == 1) {
            comunicationsPerso.clear();
          }
          comunicationsPerso.addAll(response.datos!);
          if (response.datos!.length < 10) {
            noMoreDataPerso = true;
            // showSnackBar('No hay más datos', type: TypeSnackBar.info);
            // add comunication vacia
            comunicationsPerso.add(PersonalComunication());
          }
        } else {
          if (isFirst) {
            comunicationsPerso.clear();
          }

          noMoreDataPerso = true;
        }
      } else {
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
      if (!isFirst) {
        pagePerso--;
      }
      // if (!isFirst) {
      showSnackBar(unexpectedError, type: TypeSnackBar.error);
      // }
    }
    isLoadingPerso.value = false;
    // pagePerso++;
  }

  // void onPageChanged(int index) {
  //   page = index + 1;
  //   fetchComunicationsRepre(isFirst: true);
  // }
  void onSearchChanged() {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 800), () {
      // Hacer la petición de búsqueda aquí
      fetchComunicationsRepre(isFirst: true, search: true);
    });
  }

  void clearSearch() {
    searchController.clear();

    // clear focus and close keyboard
    Get.focusScope!.unfocus();
    fetchComunicationsRepre(isFirst: true);
  }

  // void onPageChangedPerso(int index) {
  //   pagePerso = index + 1;
  //   fetchComunicationsPerso(isFirst: true);
  // }
  void onSearchChangedPerso() {
    if (_debouncePerso?.isActive ?? false) _debouncePerso!.cancel();
    _debouncePerso = Timer(const Duration(milliseconds: 800), () {
      // Hacer la petición de búsqueda aquí
      fetchComunicationsPerso(isFirst: true, search: true);
    });
  }

  void clearSearchPerso() {
    searchControllerPerso.clear();

    // clear focus and close keyboard
    Get.focusScope!.unfocus();
    fetchComunicationsPerso(isFirst: true);
  }

  @override
  void onClose() {}

  void deleteComunication({required int id}) {}

  final List<Map> fcategories = [
    {"id": "1", "name": "Notificaciones", "selected": false.obs},
    {"id": "2", "name": "Comunicados", "selected": true.obs},
    {"id": "3", "name": "Tareas", "selected": false.obs},
    {"id": "4", "name": "Evaluaciones", "selected": false.obs},
    {"id": "5", "name": "Recursos", "selected": false.obs},
  ];

  final List<Map> ftypes = [
    {"id": "1", "name": "Todos", "selected": false.obs},
  ];

  final List<Map> fpriorities = [
    {"id": "2", "name": "Normal", "selected": false.obs},
    {"id": "3", "name": "Preocupante", "selected": false.obs},
    {"id": "4", "name": "Urgente", "selected": false.obs},
  ];

  final List<Map> ffiles = [
    {"id": "1", "name": "Comunicaciones con archivos", "selected": false.obs},
    {"id": "2", "name": "Comunicaciones sin archivos", "selected": false.obs},
  ];
}
