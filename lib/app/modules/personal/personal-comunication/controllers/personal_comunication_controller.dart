import 'dart:async';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/helper.dart';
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
import 'package:logger/logger.dart';

class PersonalComunicationController extends GetxController {
  final searchController = TextEditingController();
  final searchControllerPerso = TextEditingController();

  // Logger para debug de comunicaciones
  final Logger _logger = Logger(
    printer: PrettyPrinter(
      methodCount: 0,
      errorMethodCount: 3,
      lineLength: 80,
      colors: true,
      printEmojis: true,
      printTime: true,
    ),
  );

  int page = 1;
  bool noMoreData = false;
  final isLoading = true.obs;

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

  /// Indica si se está realizando una búsqueda de representante
  final isSearchingRepre = false.obs;

  /// Indica si se está realizando una búsqueda de personal
  final isSearchingPerso = false.obs;

  /// Timer para debounce de búsqueda representante
  Timer? _debounce;

  /// Timer para debounce de búsqueda personal
  Timer? _debouncePerso;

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
        if (tabIndex == 1) {
          // Cambió a pestaña "Personal"
          if (comunicationsPerso.isEmpty && !isLoadingPerso.value) {
            fetchComunicationsPerso(isFirst: true);
          }
        } else {
          // Cambió a pestaña "Representante"
          if (comunicationsRepre.isEmpty && !isLoading.value) {
            fetchComunicationsRepre(isFirst: true);
          }
        }
      });
    }

    super.onInit();
  }

  /// Aplica filtros y refresca la vista correspondiente (personal o representante)
  ///
  /// Este método se ejecuta cuando cambian los filtros y necesita recargar
  /// las comunicaciones con los nuevos criterios aplicados.
  ///
  /// Funcionalidades:
  /// - Hace scroll al inicio de la lista
  /// - Refresca las comunicaciones con filtros aplicados
  /// - Maneja ambos modos: personal y representante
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

  /// Obtiene los filtros disponibles desde el backend
  ///
  /// Carga las opciones de filtrado específicas de la institución:
  /// - Categorías para personal y representante (separadas)
  /// - Tipos de comunicación (personal y representante)
  /// - Prioridades disponibles
  /// - Opciones de archivos adjuntos
  ///
  /// Los filtros se configuran automáticamente con valores por defecto
  /// después de la carga exitosa.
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

  /// Añade una nueva comunicación a la lista (método placeholder)
  ///
  /// [com] La comunicación a añadir
  ///
  /// NOTA: Actualmente comentado. En futuras versiones podría usarse
  /// para agregar comunicaciones en tiempo real.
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

      // 🐛 DEBUG: Parametros enviados al API para REPRESENTANTE
      _logger.w('''
📤 FETCH COMUNICACIONES REPRESENTANTE:
 • isPersonal: 0 (comunicaciones de representantes)
 • categoria: ${categorySelectedRepre.value} (0=todas, 1=recibidas, 2=enviadas)  
 • tipo: ${typeSelectedRepre.value}
 • prioridad: ${prioritySelectedRepre.value}
 • archivo: ${fileSelectedRepre.value}
 • idinstitucion: ${GlobalMemory.to.institution.idinstitucion}
 • idperiodo: ${GlobalMemory.to.periodSelected.idperiodo}
 • idpersona: ${GlobalMemory.to.institution.idpersona}
 • search: "${searchController.text}"
 • page: $page
 • token: ${dashboardController.modules.token.substring(0, 20)}...
      ''');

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
        // 🐛 DEBUG: Respuesta del API para REPRESENTANTE
        _logger.w('''
📥 RESPUESTA COMUNICACIONES REPRESENTANTE:
 • Status: ${(response.ok ?? false) ? "✅ OK" : "❌ ERROR"}
 • Total comunicaciones recibidas: ${response.datos?.length ?? 0}
 • Observación: ${response.observacion ?? "Sin observación"}
 • Página actual: $page
        ''');

        if (response.datos?.isNotEmpty == true) {
          // Debug de las primeras 3 comunicaciones para verificar clasificación
          for (int i = 0; i < response.datos!.length && i < 3; i++) {
            final comm = response.datos![i];
            _logger.d('🔸 Comunicación $i:');
            _logger.d('   • idEncabezado: ${comm.idEncabezado}');
            _logger.d('   • idcategoria: ${comm.idcategoria}');
            _logger.d('   • idemisor: ${comm.idemisor}');
            _logger.d('   • isPersonal: ${comm.isPersonal}');
            _logger.d('   • asunto: "${comm.asunto}"');
            _logger.d('   • tipoComunicacion: "${comm.tipoComunicacion}"');
            _logger.d('   • categoria (backend): "${comm.categoria}"');
            _logger
                .d('   • 🔧 LÓGICA FINAL - BACKEND CORREGIDO (REPRESENTANTE):');
            _logger
                .d('     - categoriaCalculada: "${comm.categoriaCalculada}"');
            _logger.d('     - isEnviado: ${comm.isEnviado}');
            _logger.d('     - isRecibido: ${comm.isRecibido}');
            _logger.d(
                '     - ✅ USA campo categoria backend: ${comm.categoria != null}');
            _logger.d(
                '     - Fallback idemisor: ${comm.idemisor} vs ${GlobalMemory.to.institution.idpersona}');
          }
        }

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
        _logger.w('''
❌ RESPUESTA FALLIDA COMUNICACIONES REPRESENTANTE:
 • Status: ❌ ERROR
 • Exit: ${response.exit}
 • Observación: ${response.observacion ?? "Sin observación específica"}
 • Página intentada: $page
        ''');
        
        if (response.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: response.observacion);
        } else {
          showSnackBar(response.observacion, type: TypeSnackBar.warning);
        }
      }
    } catch (e, s) {
      _logger.e('''
💥 ERROR EXCEPCIÓN COMUNICACIONES REPRESENTANTE:
 • Error: $e
 • Tipo: ${e.runtimeType}
 • Página intentada: $page
 • StackTrace: ${s.toString().substring(0, 200)}...
      ''');
      
      if (kDebugMode) {
        print('❌ Error en fetchComunicationsRepre: $e');
        print('📍 StackTrace: $s');
      }
      if (!isFirst) {
        page--;
      }
      showSnackBar(unexpectedError, type: TypeSnackBar.error);
      saveError(
          action: "get",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "fetchComunicationsRepre personal",
          token: dashboardController.modules.token);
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

      // 🐛 DEBUG: Parametros enviados al API para PERSONAL
      _logger.w('''
📤 FETCH COMUNICACIONES PERSONAL:
 • isPersonal: 1 (comunicaciones del docente)
 • categoria: ${categorySelectedPerso.value} (0=todas, 1=recibidas, 2=enviadas)
 • tipo: ${typeSelectedPerso.value}
 • prioridad: ${prioritySelectedPerso.value}
 • archivo: ${fileSelectedPerso.value}
 • idinstitucion: ${GlobalMemory.to.institution.idinstitucion}
 • idperiodo: ${GlobalMemory.to.periodSelected.idperiodo}
 • idpersona: ${GlobalMemory.to.institution.idpersona}
 • search: "${searchControllerPerso.text}"
 • page: $pagePerso
 • token: ${dashboardController.modules.token.substring(0, 20)}...
      ''');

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
        // 🐛 DEBUG: Respuesta del API para PERSONAL
        _logger.w('''
📥 RESPUESTA COMUNICACIONES PERSONAL:
 • Status: ${(response.ok ?? false) ? "✅ OK" : "❌ ERROR"}
 • Total comunicaciones recibidas: ${response.datos?.length ?? 0}
 • Observación: ${response.observacion ?? "Sin observación"}
 • Página actual: $pagePerso
        ''');

        if (response.datos?.isNotEmpty == true) {
          // Debug de las primeras 3 comunicaciones para verificar clasificación
          for (int i = 0; i < response.datos!.length && i < 3; i++) {
            final comm = response.datos![i];
            _logger.d('🔸 Comunicación $i:');
            _logger.d('   • idEncabezado: ${comm.idEncabezado}');
            _logger.d('   • idcategoria: ${comm.idcategoria}');
            _logger.d('   • idemisor: ${comm.idemisor}');
            _logger.d('   • isPersonal: ${comm.isPersonal}');
            _logger.d('   • asunto: "${comm.asunto}"');
            _logger.d('   • tipoComunicacion: "${comm.tipoComunicacion}"');
            _logger.d('   • categoria (backend): "${comm.categoria}"');
            _logger.d('   • 🔧 LÓGICA FINAL - BACKEND CORREGIDO (PERSONAL):');
            _logger
                .d('     - categoriaCalculada: "${comm.categoriaCalculada}"');
            _logger.d('     - isEnviado: ${comm.isEnviado}');
            _logger.d('     - isRecibido: ${comm.isRecibido}');
            _logger.d(
                '     - ✅ USA campo categoria backend: ${comm.categoria != null}');
            _logger.d(
                '     - Fallback idemisor: ${comm.idemisor} vs ${GlobalMemory.to.institution.idpersona}');
          }
        }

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
        _logger.w('''
❌ RESPUESTA FALLIDA COMUNICACIONES PERSONAL:
 • Status: ❌ ERROR
 • Exit: ${response.exit}
 • Observación: ${response.observacion ?? "Sin observación específica"}
 • Página intentada: $pagePerso
        ''');
        
        if (response.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: response.observacion);
        } else {
          showSnackBar(response.observacion, type: TypeSnackBar.warning);
        }
      }
    } catch (e, s) {
      _logger.e('''
💥 ERROR EXCEPCIÓN COMUNICACIONES PERSONAL:
 • Error: $e
 • Tipo: ${e.runtimeType}
 • Página intentada: $pagePerso
 • StackTrace: ${s.toString().substring(0, 200)}...
      ''');
      
      if (kDebugMode) {
        print('❌ Error en fetchComunicationsPerso: $e');
        print('📍 StackTrace: $s');
      }
      if (!isFirst) {
        pagePerso--;
      }
      showSnackBar(unexpectedError, type: TypeSnackBar.error);
      saveError(
          action: "get",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "fetchComunicationsPerso personal",
          token: dashboardController.modules.token);
    }
    isLoadingPerso.value = false;
    // pagePerso++;
  }

  // void onPageChanged(int index) {
  //   page = index + 1;
  //   fetchComunicationsRepre(isFirst: true);
  // }
  /// Maneja los cambios en el campo de búsqueda de representante
  /// Incluye debounce y indicador de carga para mejorar UX
  void onSearchChanged() {
    // Mostrar indicador de carga inmediatamente
    isSearchingRepre.value = true;

    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 800), () async {
      try {
        // Hacer la petición de búsqueda aquí
        await fetchComunicationsRepre(isFirst: true, search: true);
      } finally {
        // Ocultar indicador de carga
        isSearchingRepre.value = false;
      }
    });
  }

  /// Limpia la búsqueda de representante y restaura la vista
  void clearSearch() {
    searchController.clear();
    isSearchingRepre.value = false;

    // clear focus and close keyboard
    Get.focusScope!.unfocus();
    fetchComunicationsRepre(isFirst: true);
  }

  /// Maneja los cambios en el campo de búsqueda de personal
  /// Incluye debounce y indicador de carga para mejorar UX
  void onSearchChangedPerso() {
    // Mostrar indicador de carga inmediatamente
    isSearchingPerso.value = true;

    if (_debouncePerso?.isActive ?? false) _debouncePerso!.cancel();
    _debouncePerso = Timer(const Duration(milliseconds: 800), () async {
      try {
        // Hacer la petición de búsqueda aquí
        await fetchComunicationsPerso(isFirst: true, search: true);
      } finally {
        // Ocultar indicador de carga
        isSearchingPerso.value = false;
      }
    });
  }

  /// Limpia la búsqueda de personal y restaura la vista
  void clearSearchPerso() {
    searchControllerPerso.clear();
    isSearchingPerso.value = false;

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

  /// Obtiene todas las comunicaciones sin aplicar filtros actuales
  /// Específicamente para chats activos que no deben verse afectados por filtros
  Future<List<PersonalComunication>> fetchAllComunicationsForActiveChats({
    bool isPersonal = false,
  }) async {
    try {
      final conecction = ConnectionSubscriptionController.to.status.value;
      if (conecction == ConnecctionStatus.offline) {
        return [];
      }

      var response = await pc.getComunications(
        idinstitucion: GlobalMemory.to.institution.idinstitucion,
        idperiodo: GlobalMemory.to.periodSelected.idperiodo,
        idpersona: GlobalMemory.to.institution.idpersona,
        isPersonal: isPersonal ? 1 : 0,
        // No aplicar filtros - usar valores por defecto para obtener todas las comunicaciones
        categoria: 0, // Todas las categorías
        tipo: 0, // Todos los tipos
        prioridad: 0, // Todas las prioridades
        archivo: 0, // Con y sin archivos
        page: 1,
        search: '', // Sin búsqueda específica
        token: dashboardController.modules.token,
      );

      if (response.ok ?? false) {
        return response.datos ?? [];
      } else {
        return [];
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error obteniendo comunicaciones para chats activos: $e');
      }
      return [];
    }
  }
}
