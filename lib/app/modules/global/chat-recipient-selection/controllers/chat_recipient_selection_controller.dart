import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/global/receptors_comunication_response_model.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Controller para la selección de destinatarios en chats P2P.
///
/// Maneja la lógica de filtrado, búsqueda y selección de usuarios
/// disponibles para iniciar conversaciones directas.
///
/// Funcionalidades:
/// - Filtrado por tipo de usuario (estudiantes, representantes, docentes)
/// - Búsqueda por nombre, curso o cargo
/// - Selección múltiple con validaciones
/// - Información contextual según el tipo de usuario
class ChatRecipientSelectionController extends GetxController {
  // Estados reactivos
  /// Indica si está cargando datos del servidor
  final isLoading = false.obs;

  /// Lista filtrada de usuarios para mostrar en la UI
  final usersView = <Repector>[].obs;

  /// Indica si todos los usuarios están seleccionados
  final allUsersSelected = false.obs;

  /// Índice del tipo de destinatario seleccionado (0: estudiantes, 1: representantes, etc.)
  final selectedRecipientTypeIndex = 0.obs;

  // Controllers de UI
  /// Controller para el campo de búsqueda
  late TextEditingController searchController;

  // Datos
  /// Lista completa de usuarios disponibles
  late RxList<Repector> allUsers;

  /// Título personalizado para la vista
  late String? title;

  /// Indica si permite búsqueda múltiple
  bool? searchMultiple;

  /// Tipos de destinatarios disponibles según el usuario actual
  List<String> get availableRecipientTypes {
    if (GlobalMemory.to.isPersonal) {
      // Personal puede chatear con estudiantes y representantes
      return ['estudiantes', 'representantes'];
    } else {
      // Representantes pueden chatear con personal (docentes/administrativos)
      return ['personal'];
    }
  }

  @override
  void onInit() {
    if (kDebugMode) {
      print('🎯 ChatRecipientSelectionController iniciado');
    }

    // Obtener argumentos de navegación
    final arguments = Get.arguments ?? {};
    allUsers = arguments['users'] ?? <Repector>[].obs;
    title = arguments['title'];
    searchMultiple = arguments['searchMultiple'] ?? true;

    if (kDebugMode) {
      print('📋 Argumentos recibidos: $arguments');
      print('👥 Usuarios recibidos: ${allUsers.length}');
    }

    // Inicializar vista con todos los usuarios
    usersView.value = allUsers.toList();

    // Configurar búsqueda si está habilitada
    if (searchMultiple == true) {
      searchController = TextEditingController();
    }

    // Escuchar cambios en el índice del tipo de destinatario
    selectedRecipientTypeIndex.listen((index) {
      _applyFilters();
    });

    super.onInit();
  }

  /// Selecciona o deselecciona todos los usuarios visibles
  void onSelectAllUsers(bool value) {
    allUsersSelected.value = value;

    for (var user in usersView) {
      user.selected.value = value;
    }
  }

  /// Filtra usuarios según el tipo seleccionado por índice
  void onRecipientTypeChanged(int index) {
    selectedRecipientTypeIndex.value = index;
    _applyFilters();
  }

  /// Maneja cambios en el campo de búsqueda
  void onSearchChanged() {
    _applyFilters();
  }

  /// Limpia el campo de búsqueda y restaura la vista
  void clearSearch() {
    if (searchMultiple == true) {
      searchController.clear();
      Get.focusScope!.unfocus();
    }
    _applyFilters();
  }

  /// Aplica filtros de tipo y búsqueda a la lista de usuarios
  void _applyFilters() {
    isLoading.value = true;

    List<Repector> filteredUsers = allUsers.toList();

    // Filtrar por tipo de destinatario
    // TODO: Implementar lógica específica según el tipo
    // Por ahora mostramos todos los usuarios

    // Filtrar por texto de búsqueda
    if (searchMultiple == true && searchController.text.isNotEmpty) {
      final searchText = searchController.text.toLowerCase();
      filteredUsers = filteredUsers.where((user) {
        return (user.nombre?.toLowerCase().contains(searchText) ?? false) ||
            (user.cursoParalelo?.toLowerCase().contains(searchText) ?? false) ||
            (user.cargo?.toLowerCase().contains(searchText) ?? false);
      }).toList();
    }

    usersView.value = filteredUsers;
    isLoading.value = false;
  }

  /// Obtiene los usuarios seleccionados para iniciar chat
  List<Repector> getSelectedUsers() {
    return usersView.where((user) => user.selected.value == true).toList();
  }

  /// Valida si se pueden iniciar chats con los usuarios seleccionados
  bool validateSelection() {
    final selected = getSelectedUsers();

    if (selected.isEmpty) {
      Get.snackbar(
        'Selección requerida',
        'Debes seleccionar al menos un destinatario para iniciar el chat.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return false;
    }

    // TODO: Agregar más validaciones según reglas de negocio
    // - Límite máximo de destinatarios
    // - Restricciones por tipo de usuario
    // - Horarios permitidos, etc.

    return true;
  }

  /// Confirma la selección e inicia el proceso de creación de chat
  void confirmSelection() {
    if (!validateSelection()) return;

    final selectedUsers = getSelectedUsers();

    // Retornar usuarios seleccionados al screen anterior
    Get.back(result: selectedUsers);
  }

  @override
  void onClose() {
    if (searchMultiple == true) {
      searchController.dispose();
    }
    super.onClose();
  }
}
