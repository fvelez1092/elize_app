import 'dart:async';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/representative/comunication/representative_comunication_response_model.dart';
import 'package:elize/app/data/models/representative/comunication/representative_filter_comunication_response_model.dart';
import 'package:elize/app/data/providers/representative/comunication/representative_filter_comunication_provider.dart';
import 'package:elize/app/data/providers/representative/comunication/comunication_provider.dart';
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
  late ScrollController scrollController;

  ComunicationProvider comunicationProvider;
  RepresentativeFilterComunicationProvider filterComunicationProvider;
  FilterComunication? filterComunication;
  ComunicationsController(
      {required this.comunicationProvider,
      required this.filterComunicationProvider});

  final searchController = TextEditingController();

  Timer? _debounce;

  final isLoading = false.obs;

  bool noMoreData = false;

  int page = 1;

  RxList<Comunication> allComunications = <Comunication>[].obs;

  // Getter para obtener solo las comunicaciones no leídas
  List<Comunication> get comunicationsDontRead =>
      allComunications.where((element) => element.visto != true).toList();

  final stateSelected = 0.obs;
  final categorySelected = 0.obs;
  final typeSelected = 0.obs;
  final prioritySelected = 0.obs;
  final fileSelected = 0.obs;
  final dateSelected = "".obs;

  // Variables reactivas para los datos de filtros
  final RxList<Item> estadosData = <Item>[].obs;
  final RxList<Item> categoriasData = <Item>[].obs;
  final RxList<Item> tiposData = <Item>[].obs;
  final RxList<Item> prioridadData = <Item>[].obs;
  final RxList<Item> archivosData = <Item>[].obs;

  @override
  void onInit() {
    scrollController = ScrollController();

    scrollController.addListener(() async {
      if (scrollController.position.pixels ==
          scrollController.position.maxScrollExtent) {
        if (isLoading.value || noMoreData) {
          return;
        }
        await fetchComunications();
      }
    });

    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();

    fetchFilters().then((_) {
      fetchComunications(isFirst: true);
    }).catchError((error, stackTrace) {
      // Continuar con el resto aunque falle fetchFilters
      fetchComunications(isFirst: true);
    });
  }

  @override
  void onClose() {
    scrollController.dispose();
    super.onClose();
  }

  /// Espera a que se registre el controlador de detalle de comunicación
  /// y que no esté cargando.
  Future _esperarNotificaciones() async {
    while (!Get.isRegistered<ComunicationDetailController>()) {
      // Si estoy cargando, aguantarme hasta que termine de cargar
      await Future.delayed(const Duration(milliseconds: 200));
    }

    // Verificar si el controlador está cargando
    while (Get.find<ComunicationDetailController>().isLoading.value) {
      await Future.delayed(const Duration(milliseconds: 200));
    }
  }

  Future<void> fetchComunications({
    bool isFirst = false,
    bool search = false,
  }) async {
    try {
      final conecction = ConnectionSubscriptionController.to.status.value;
      if (conecction == ConnecctionStatus.offline) {
        showSnackBar('¡No tienes conexión a internet!',
            type: TypeSnackBar.warning);
        return;
      }
      _esperarNotificaciones();

      if (isFirst) {
        page = 1;
        noMoreData = false;
      }
      isLoading.value = true;

      print("🚀 fetchComunications - Iniciando con parámetros:");
      print("  - Página: $page");
      print("  - Búsqueda: '${searchController.text}'");
      print(
          "  - Categoría: ${categorySelected.value != 0 ? categorySelected.value : 'null'}");
      print(
          "  - Tipo: ${typeSelected.value != 0 ? typeSelected.value : 'null'}");
      print(
          "  - Prioridad: ${prioritySelected.value != 0 ? prioritySelected.value : 'null'}");
      print(
          "  - Archivo: ${fileSelected.value != 0 ? fileSelected.value : 'null'}");
      print(
          "  - Estado: ${stateSelected.value != 0 ? stateSelected.value : 'null'}");

      var response = await getComunications();

      if (response.ok) {
        print(
            "✅ fetchComunications - Respuesta OK. Datos recibidos: ${response.datos?.length ?? 0}");
        if (response.datos!.isNotEmpty) {
          if (page == 1) {
            print("🧹 fetchComunications - Limpiando lista en página 1");
            allComunications.clear();
          }
          if (response.datos!.length < 10) {
            noMoreData = true;
          }
          print(
              "➕ fetchComunications - Agregando ${response.datos!.length} elementos");
          allComunications.addAll(response.datos!);
          print(
              "📊 fetchComunications - Total elementos en lista: ${allComunications.length}");
        } else {
          // Si no hay datos y es la primera página, limpiar la lista
          if (page == 1) {
            print("🧹 fetchComunications - Sin datos, limpiando lista");
            allComunications.clear();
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
          proceso: "fetchComunications",
          token: dashboardController.modules.token);
    }
    isLoading.value = false;
    page++;
  }

  Future<void> fetchOnchangeFilters() async {
    try {
      print("🔍 EJECUTANDO fetchOnchangeFilters - Aplicando filtros");

      // Reiniciar paginación y datos
      page = 1;
      noMoreData = false;

      // Limpiar la lista y hacer scroll al inicio
      allComunications.clear();
      if (scrollController.hasClients) {
        scrollController.jumpTo(0);
      }

      // Hacer fetch con los filtros aplicados
      await fetchComunications(isFirst: true);

      print("✅ fetchOnchangeFilters - Proceso completado");
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      showSnackBar('Error aplicando filtros', type: TypeSnackBar.error);
    }
  }

  Future<void> fetchFilters() async {
    try {
      final conecction = ConnectionSubscriptionController.to.status.value;

      if (conecction == ConnecctionStatus.offline) {
        showSnackBar('¡No tienes conexión a internet!',
            type: TypeSnackBar.warning);
        return;
      }

      var response = await filterComunicationProvider.getFiltros(
          token: dashboardController.modules.token,
          idPersonaEstudiante:
              dashboardController.representativeSelected!.idpersonaEstudiante,
          idPersonaRepresentante: GlobalMemory.to.institution.idpersona);

      if (response.ok == true) {
        filterComunication = response.datos;

        // Asignar datos a las variables reactivas
        if (filterComunication?.estado?.isNotEmpty == true) {
          estadosData.assignAll(filterComunication!.estado!);
          stateSelected.value = filterComunication!.estado![0].id!;
        }

        if (filterComunication?.categorias?.isNotEmpty == true) {
          categoriasData.assignAll(filterComunication!.categorias!);
          categorySelected.value = filterComunication!.categorias![0].id!;
        }

        if (filterComunication?.tipos?.isNotEmpty == true) {
          tiposData.assignAll(filterComunication!.tipos!);
          typeSelected.value = filterComunication!.tipos![0].id!;
        }

        if (filterComunication?.prioridad?.isNotEmpty == true) {
          prioridadData.assignAll(filterComunication!.prioridad!);
          prioritySelected.value = filterComunication!.prioridad![0].id!;
        }

        if (filterComunication?.archivos?.isNotEmpty == true) {
          archivosData.assignAll(filterComunication!.archivos!);
          fileSelected.value = filterComunication!.archivos![0].id!;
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
      showSnackBar(unexpectedError, type: TypeSnackBar.error);
      saveError(
          action: "get",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "getFilters comunication personal",
          token: dashboardController.modules.token);
      rethrow;
    }
  }

  Future<ComunicationResponse> getComunications() async {
    return await comunicationProvider.getComunications(
        idPersonaEstudiante:
            dashboardController.representativeSelected!.idpersonaEstudiante,
        idPersonaRepresentante: GlobalMemory.to.institution.idpersona,
        page: page,
        search: searchController.text,
        categoria: categorySelected.value != 0 ? categorySelected.value : null,
        tipo: typeSelected.value != 0 ? typeSelected.value : null,
        prioridad: prioritySelected.value != 0 ? prioritySelected.value : null,
        archivo: fileSelected.value != 0 ? fileSelected.value : null,
        estado: stateSelected.value != 0 ? stateSelected.value : null,
        idPeriodo: dashboardController.representativeSelected!.idperiodo,
        token: dashboardController.modules.token);
  }

  void onSearchChanged() {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 1000), () {
      // Hacer la petición de búsqueda aquí
      fetchComunications(isFirst: true, search: true);
    });
  }

  void clearSearch() {
    searchController.clear();

    // clear focus and close keyboard
    Get.focusScope!.unfocus();
    fetchComunications(isFirst: true);
  }

  void addComunication(Comunication comunication) {
    // only push home becose is rigth now
    allComunications.insert(0, comunication);
    // delete last element
// para analizar
    // allComunications.removeLast();
  }

  void onTapComunication(
      {required Comunication comunication, bool goTochat = false}) async {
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
        Get.toNamed(Routes.comunicationChat, arguments: comunication);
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

  // Métodos para cambiar filtros individuales
  void onCategoryChanged(int categoryId) {
    print("🔄 FILTRO CATEGORÍA CAMBIADO: $categoryId");
    // Si ya está seleccionado el mismo filtro, cambiar a "Todos" (0)
    if (categorySelected.value == categoryId && categoryId != 0) {
      categorySelected.value = 0;
      print("🔄 FILTRO CATEGORÍA TOGGLE: Cambiado a 'Todos'");
    } else {
      categorySelected.value = categoryId;
    }
    fetchOnchangeFilters();
  }

  void onTypeChanged(int typeId) {
    print("🔄 FILTRO TIPO CAMBIADO: $typeId");
    // Si ya está seleccionado el mismo filtro, cambiar a "Todos" (0)
    if (typeSelected.value == typeId && typeId != 0) {
      typeSelected.value = 0;
      print("🔄 FILTRO TIPO TOGGLE: Cambiado a 'Todos'");
    } else {
      typeSelected.value = typeId;
    }
    fetchOnchangeFilters();
  }

  void onPriorityChanged(int priorityId) {
    print("🔄 FILTRO PRIORIDAD CAMBIADO: $priorityId");
    // Si ya está seleccionado el mismo filtro, cambiar a "Todos" (0)
    if (prioritySelected.value == priorityId && priorityId != 0) {
      prioritySelected.value = 0;
      print("🔄 FILTRO PRIORIDAD TOGGLE: Cambiado a 'Todos'");
    } else {
      prioritySelected.value = priorityId;
    }
    fetchOnchangeFilters();
  }

  void onFileChanged(int fileId) {
    print("🔄 FILTRO ARCHIVO CAMBIADO: $fileId");
    // Si ya está seleccionado el mismo filtro, cambiar a "Todos" (0)
    if (fileSelected.value == fileId && fileId != 0) {
      fileSelected.value = 0;
      print("🔄 FILTRO ARCHIVO TOGGLE: Cambiado a 'Todos'");
    } else {
      fileSelected.value = fileId;
    }
    fetchOnchangeFilters();
  }

  void onStateChanged(int stateId) {
    print("🔄 FILTRO ESTADO CAMBIADO: $stateId");
    // Si ya está seleccionado el mismo filtro, cambiar a "Todos" (0)
    if (stateSelected.value == stateId && stateId != 0) {
      stateSelected.value = 0;
      print("🔄 FILTRO ESTADO TOGGLE: Cambiado a 'Todos'");
    } else {
      stateSelected.value = stateId;
    }
    fetchOnchangeFilters();
  }

  void onDateChanged(String date) {
    print("🔄 FILTRO FECHA CAMBIADO: $date");
    // Para fechas, si es la misma fecha, limpiar
    if (dateSelected.value == date && date.isNotEmpty) {
      dateSelected.value = "";
      print("🔄 FILTRO FECHA TOGGLE: Limpiado");
    } else {
      dateSelected.value = date;
    }
    fetchOnchangeFilters();
  }

  void clearAllFilters() {
    categorySelected.value = 0; // 0 = "Todos"
    typeSelected.value = 0; // 0 = "Todos"
    prioritySelected.value = 0; // 0 = "Todos"
    fileSelected.value = 0; // 0 = "Todos"
    stateSelected.value = 0; // 0 = "Todos"

    searchController.clear();
    dateSelected.value = "";

    print("✅ FILTROS LIMPIADOS - TODOS EN 0 (TODOS)");

    fetchOnchangeFilters();
  }
}
