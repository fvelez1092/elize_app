import 'dart:async';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/helper.dart';
import 'package:elize/app/data/models/representative/comunication/representative_comunication_response_model.dart';
import 'package:elize/app/data/models/representative/comunication/representative_filter_comunication_response_model.dart';
import 'package:elize/app/data/providers/representative/comunication/representative_filter_comunication_provider.dart';
import 'package:elize/app/data/providers/representative/comunication/comunication_provider.dart';
import 'package:elize/app/modules/representative/comunications-chat/controllers/comunication_chat_controller.dart';
import 'package:elize/app/modules/representative/comunications-detail/controllers/comunication_detail_controller.dart';
import 'package:flutter/scheduler.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';

final _logger = Logger();

class ComunicationsController extends GetxController {
  late ScrollController scrollController;

  ComunicationProvider comunicationProvider;
  RepresentativeFilterComunicationProvider filterComunicationProvider;
  FilterComunication? filterComunication;
  ComunicationsController(
      {required this.comunicationProvider,
      required this.filterComunicationProvider});

  final searchController = TextEditingController();

  /// Indica si se está realizando una búsqueda actualmente
  final isSearching = false.obs;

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

  // ═══════════════════════════════════════════════════════════════════════════════
  // MÉTODOS ESTÁTICOS PARA CLASIFICACIÓN DINÁMICA
  // ═══════════════════════════════════════════════════════════════════════════════

  static String _getFallbackCategoryName(int categoriaId) {
    return "  ";
  }

  /// Obtiene el ID de la categoría "Enviados" desde los filtros del backend
  /// Modificado para evitar referencias a controladores eliminados
  ///
  /// Returns el ID de la categoría "Enviados" o null si no se encuentra
  static int? getIdCategoriaEnviados() {
    try {
      // Verificar que el controlador esté registrado antes de acceder
      if (!Get.isRegistered<ComunicationsController>()) {
        return null; // Retornar null si el controlador no está disponible
      }
      
      final controller = Get.find<ComunicationsController>();
      final categoriasDisponibles = controller.categoriasData;

      final categoriaEnviados = categoriasDisponibles.firstWhereOrNull(
          (item) => item.nombre?.toLowerCase().contains('enviado') == true);
          
      return categoriaEnviados?.id;
    } catch (e) {
      return null;
    }
  }

  /// Obtiene el ID de la categoría "Recibidos" desde los filtros del backend
  /// Modificado para evitar referencias a controladores eliminados
  ///
  /// Returns el ID de la categoría "Recibidos" o null si no se encuentra
  static int? getIdCategoriaRecibidos() {
    try {
      // Verificar que el controlador esté registrado antes de acceder
      if (!Get.isRegistered<ComunicationsController>()) {
        return null; // Retornar null si el controlador no está disponible
      }
      
      final controller = Get.find<ComunicationsController>();
      final categoriasDisponibles = controller.categoriasData;

      final categoriaRecibidos = categoriasDisponibles.firstWhereOrNull(
          (item) => item.nombre?.toLowerCase().contains('recibido') == true);

      return categoriaRecibidos?.id;
    } catch (e) {
      return null;
    }
  }

  /// Determina si una categoría ID corresponde a "Enviados" de forma dinámica
  ///
  /// [categoriaId] ID de la categoría a verificar
  /// Returns true si corresponde a "Enviados", false en caso contrario
  static bool isCategoriaDinamicaEnviados(int? categoriaId) {
    if (categoriaId == null) return false;

    final idEnviados = getIdCategoriaEnviados();
    if (idEnviados != null) {
      return categoriaId == idEnviados;
    }

    // Fallback: usar patrón conocido del backend como último recurso
    // categoria: 3 = Enviados (según análisis de datos del usuario)
    return categoriaId == 3;
  }

  /// Determina si una categoría ID corresponde a "Recibidos" de forma dinámica
  ///
  /// [categoriaId] ID de la categoría a verificar
  /// Returns true si corresponde a "Recibidos", false en caso contrario
  static bool isCategoriaDinamicaRecibidos(int? categoriaId) {
    if (categoriaId == null) return false;

    final idRecibidos = getIdCategoriaRecibidos();
    if (idRecibidos != null) {
      return categoriaId == idRecibidos;
    }

    // Fallback: usar patrón conocido del backend como último recurso
    // categoria: 1 = Recibidos (según análisis de datos del usuario)
    return categoriaId == 1;
  }

  /// Obtiene el nombre de la categoría desde el backend basado en su ID
  /// Modificado para evitar referencias a controladores eliminados
  ///
  /// [categoriaId] ID de la categoría
  /// Returns el nombre de la categoría o "Categoría no reconocida" si no se encuentra
  static String getNombreCategoriaDinamica(int? categoriaId) {
    if (categoriaId == null) return "Sin categoría";

    try {
      // Verificar que el controlador esté registrado antes de acceder
      if (!Get.isRegistered<ComunicationsController>()) {
        // Si el controlador no está disponible, usar fallback inmediatamente
        return _getFallbackCategoryName(categoriaId);
      }
      
      final controller = Get.find<ComunicationsController>();
      final categoriasDisponibles = controller.categoriasData;

      final categoria = categoriasDisponibles.firstWhereOrNull(
          (item) => item.id == categoriaId);

      if (categoria != null && categoria.nombre != null) {
        return categoria.nombre!;
      }

      // Fallback: usar nombres conocidos como último recurso
      return _getFallbackCategoryName(categoriaId);
    } catch (e) {
      // Si no podemos acceder al controlador, usar fallback
      return _getFallbackCategoryName(categoriaId);
    }
  }

  @override
  void onInit() {
    
    scrollController = ScrollController();

    scrollController.addListener(() async {
      try {
        // Verificar que el controlador aún esté registrado
        if (!Get.isRegistered<ComunicationsController>()) {
          return;
        }
        
        if (scrollController.hasClients && 
            scrollController.position.pixels == scrollController.position.maxScrollExtent) {
          if (isLoading.value || noMoreData) {
            return;
          }
          await fetchComunications();
        }
      } catch (e) {
        // ScrollController destruido o error en listener, ignorar
        _logger.w('Error en listener de ScrollController: $e');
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
    // Temporalmente comentar dispose para prevenir referencias obsoletas
    // durante recreación de controladores en cambio de representado
    // scrollController.dispose();
    super.onClose();
  }

  /// Reemplaza el anti-pattern de polling con delays por un enfoque
  /// sincronizado con el ciclo de frames del widget.
  Future<void> _esperarNotificaciones() async {
    final completer = Completer<void>();
    
    void _checkController() {
      SchedulerBinding.instance.addPostFrameCallback((_) {
        try {
          // Verificar si el controller está registrado
          if (!Get.isRegistered<ComunicationDetailController>()) {
            // Si no está registrado, esperar al siguiente frame
            _checkController();
            return;
          }

          // Controller está registrado, verificar si está cargando
          final controller = Get.find<ComunicationDetailController>();
          if (controller.isLoading.value) {
            // Si está cargando, esperar al siguiente frame
            _checkController();
            return;
          }

          // Controller listo
          if (!completer.isCompleted) {
            completer.complete();
          }
          
        } catch (e) {
          if (!completer.isCompleted) {
            completer.completeError(e);
          }
        }
      });
    }
    
    // Iniciar la verificación
    _checkController();
    
    // Retornar el future que se completará cuando el controller esté listo
    return completer.future;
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

      var response = await getComunications();

      if (response.ok) {

        if (response.datos!.isNotEmpty) {

          if (page == 1) {
            allComunications.clear();
          }
          if (response.datos!.length < 10) {
            noMoreData = true;
          }

          allComunications.addAll(response.datos!);

        } else {
          // Si no hay datos y es la primera página, limpiar la lista
          if (page == 1) {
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
        _logger.e(e);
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

  /// Aplica filtros activos y refresca la lista de comunicaciones
  ///
  /// Este método se ejecuta automáticamente cuando cambian los filtros:
  /// - Reinicia la paginación a la página 1
  /// - Limpia la lista actual de comunicaciones
  /// - Hace scroll al inicio
  /// - Ejecuta nueva búsqueda con filtros aplicados
  ///
  /// Es el método central para aplicar cambios de filtrado en tiempo real.
  Future<void> fetchOnchangeFilters() async {
    try {
      // FIX: Verificar que el controlador no esté destruido
      if (!Get.isRegistered<ComunicationsController>()) {
        return;
      }
      
      // Reiniciar paginación y datos
      page = 1;
      noMoreData = false;

      // Limpiar la lista y hacer scroll al inicio - con verificación adicional
      allComunications.clear();
      try {
        if (scrollController.hasClients) {
          scrollController.jumpTo(0);
        }
      } catch (e) {
        // ScrollController ya fue destruido, ignorar el error
        _logger.w('ScrollController ya destruido durante fetchOnchangeFilters: $e');
      }

      // Hacer fetch con los filtros aplicados
      await fetchComunications(isFirst: true);
    } catch (e) {
      if (kDebugMode) {
        _logger.e(e);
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
        _logger.e(e);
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
        idPersonaValidacion: GlobalMemory.to.institution.idpersona, // ✅ NUEVO: Enviar idPersonaValidacion
        token: dashboardController.modules.token);
  }

  /// Maneja los cambios en el campo de búsqueda de comunicaciones
  /// Incluye debounce y indicador de carga para mejorar UX
  void onSearchChanged() {
    // Mostrar indicador de carga inmediatamente
    isSearching.value = true;

    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 1000), () async {
      try {
        // Hacer la petición de búsqueda aquí
        await fetchComunications(isFirst: true, search: true);
      } finally {
        // Ocultar indicador de carga
        isSearching.value = false;
      }
    });
  }

  /// Limpia la búsqueda y restaura la vista
  void clearSearch() {
    searchController.clear();
    isSearching.value = false;

    // clear focus and close keyboard
    Get.focusScope!.unfocus();
    fetchComunications(isFirst: true);
  }

  /// Añade una nueva comunicación al inicio de la lista
  ///
  /// [comunication] La comunicación a añadir
  ///
  /// Típicamente usado para agregar comunicaciones recibidas en tiempo real
  /// mediante notificaciones push. La comunicación se inserta al inicio
  /// para mantener el orden cronológico.
  void addComunication(Comunication comunication) {
    // only push home because is rigth now
    allComunications.insert(0, comunication);
  }

  void onTapComunication(
      {required Comunication comunication, bool goTochat = false}) async {

    if (Get.focusScope != null) {
      Get.focusScope!.unfocus();
    }

    if (isLoading.value) return;

    // Crear una nueva instancia marcada como vista usando copyWith
    var updatedComunication = comunication.copyWith(visto: true);

    // Encontrar el índice del elemento original en la lista
    int index = allComunications.indexWhere((element) => element.id == comunication.id);

    if (index != -1) {

      if (!goTochat) {

        // Reemplazar el elemento original con el nuevo
        allComunications[index] = updatedComunication;

      } else {
        // Reemplazar el elemento nuevo con el original
        updatedComunication = allComunications[index];
      }

      // Refrescar la lista para actualizar la UI
      allComunications.refresh();

      // Usar la instancia actualizada para el resto del método
      comunication = updatedComunication;
    } 

    // dontReadComunications.refresh();
    // si ya existe la pagina de comunication detail borrala y crea una nueva

    if (goTochat) {
      // FIX: No reusar controllers que pueden estar destruidos
      // Siempre crear una nueva instancia del chat
      SchedulerBinding.instance.addPostFrameCallback((_) {

        if (Get.isRegistered<ComunicationChatController>()) {
          // Eliminar el controlador anterior si existe para evitar conflictos
          Get.delete<ComunicationChatController>();
        }

        // Navegar siempre creando un nuevo controlador
        Get.toNamed(Routes.comunicationChat, arguments: comunication);
      });

    } else {

      SchedulerBinding.instance.addPostFrameCallback((_) {

      // FIX: Aplicar la misma lógica para evitar controllers destruidos
      if (Get.isRegistered<ComunicationDetailController>()) {
        Get.delete<ComunicationDetailController>();
      }
      
        Get.toNamed(Routes.comunicationDetail, arguments: comunication);
      });

    }

    GlobalMemory.to.dataNotification = null;
  }

  // Métodos para cambiar filtros individuales
  void onCategoryChanged(int categoryId) {
    // Si ya está seleccionado el mismo filtro, cambiar a "Todos" (0)
    if (categorySelected.value == categoryId && categoryId != 0) {
      categorySelected.value = 0;
    } else {
      categorySelected.value = categoryId;
    }
    fetchOnchangeFilters();
  }

  void onTypeChanged(int typeId) {
    // Si ya está seleccionado el mismo filtro, cambiar a "Todos" (0)
    if (typeSelected.value == typeId && typeId != 0) {
      typeSelected.value = 0;
    } else {
      typeSelected.value = typeId;
    }
    fetchOnchangeFilters();
  }

  void onPriorityChanged(int priorityId) {
    // Si ya está seleccionado el mismo filtro, cambiar a "Todos" (0)
    if (prioritySelected.value == priorityId && priorityId != 0) {
      prioritySelected.value = 0;
    } else {
      prioritySelected.value = priorityId;
    }
    fetchOnchangeFilters();
  }

  void onFileChanged(int fileId) {
    // Si ya está seleccionado el mismo filtro, cambiar a "Todos" (0)
    if (fileSelected.value == fileId && fileId != 0) {
      fileSelected.value = 0;
    } else {
      fileSelected.value = fileId;
    }
    fetchOnchangeFilters();
  }

  void onStateChanged(int stateId) {
    // Si ya está seleccionado el mismo filtro, cambiar a "Todos" (0)
    if (stateSelected.value == stateId && stateId != 0) {
      stateSelected.value = 0;
    } else {
      stateSelected.value = stateId;
    }
    fetchOnchangeFilters();
  }

  void onDateChanged(String date) {
    // Para fechas, si es la misma fecha, limpiar
    if (dateSelected.value == date && date.isNotEmpty) {
      dateSelected.value = "";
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

    fetchOnchangeFilters();
  }

  /// Obtiene todas las comunicaciones sin aplicar filtros actuales
  /// Específicamente para chats activos que no deben verse afectados por filtros
  Future<List<Comunication>> fetchAllComunicationsForActiveChats() async {
    try {
      _logger.i('🌐 FETCHING COMUNICACIONES PARA ACTIVE CHATS...');
      
      final conecction = ConnectionSubscriptionController.to.status.value;
      if (conecction == ConnecctionStatus.offline) {
        _logger.i('❌ Sin conexión a internet');
        return [];
      }

      var response = await comunicationProvider.getComunications(
        idPersonaEstudiante:
            dashboardController.representativeSelected!.idpersonaEstudiante,
        idPersonaRepresentante: GlobalMemory.to.institution.idpersona,
        page: 1,
        search: '', // Sin búsqueda específica
        categoria: null, // Todas las categorías
        tipo: null, // Todos los tipos
        prioridad: null, // Todas las prioridades
        archivo: null, // Con y sin archivos
        estado: null, // Todos los estados
        idPeriodo: dashboardController.representativeSelected!.idperiodo,
        token: dashboardController.modules.token,
      );

      _logger.i('''📡 RESPUESTA DEL ENDPOINT:
         • ok: ${response.ok}
         • Total comunicaciones recibidas: ${response.datos?.length ?? 0}''');

      if (response.ok == true) {
        final datos = response.datos;
        
        // 🐛 DEBUG: Mostrar detalles de las primeras 3 comunicaciones
        if (datos != null && datos.isNotEmpty) {
          _logger.i('   📋 MUESTRA DE COMUNICACIONES (primeras 3):');
          for (int i = 0; i < datos.length && i < 3; i++) {
            final comm = datos[i];
            _logger.i('''    📧 Comunicación $i:
                     • ID: ${comm.id}
                     • Asunto: "${comm.asunto}
                     • puedeResponder (calculado): ${comm.puedeResponder}
                     • respuesta (raw): ${comm.respuesta}
                     • enviarRespuesta (raw): ${comm.enviarRespuesta}
                     • estaVencida: ${comm.estaVencida}
                     • fechaCaducidad: ${comm.fechaCaducidad}
                     • tipo: ${comm.tipo}
                     • emisor: ${comm.emisor}
                     🔍 CAMPOS BOOLEAN DIAGNOSIS:
                         respuesta == true: ${comm.respuesta == true}
                         enviarRespuesta == true: ${comm.enviarRespuesta == true}
                         puedeResponder = ${comm.respuesta == true} && ${comm.enviarRespuesta == true} = ${comm.puedeResponder}''');
          }
        }
        
        return response.datos ?? [];
      } else {
        _logger.e('❌ Error en la respuesta: ${response.observacion}');
        return [];
      }
    } catch (e) {
      _logger.i('❌ EXCEPCIÓN obteniendo comunicaciones para chats activos: $e');
      return [];
    }
  }
}
