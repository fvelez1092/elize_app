import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/representative/collecting/widgets/select_tab_widget.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:elize/app/modules/widgets/search_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/chat_recipient_selection_controller.dart';

/// Vista para seleccionar destinatarios en chats P2P.
///
/// Presenta una interfaz similar a StudentPickView pero adaptada
/// para el contexto de chats P2P con:
/// - Filtros por tipo de destinatario
/// - Búsqueda avanzada
/// - Información contextual (curso, cargo, etc.)
/// - Selección múltiple con validaciones
/// - Botón de confirmación para proceder
class ChatRecipientSelectionView
    extends GetView<ChatRecipientSelectionController> {
  const ChatRecipientSelectionView({super.key});

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Column(
          children: [
            // AppBar con contador de seleccionados
            Obx(() => MyAppBarWidget(
                  text: controller.title != null
                      ? "${controller.title} (${controller.getSelectedUsers().length})"
                      : "Seleccionar destinatarios (${controller.getSelectedUsers().length})",
                  onPressedBack: () => Get.back(),
                  showChangeRepresentative: false,
                  actions: [
                    // Botón de confirmación
                    if (controller.getSelectedUsers().isNotEmpty)
                      TextButton(
                        onPressed: controller.confirmSelection,
                        child: Text(
                          'Continuar',
                          style: TextStyle(
                            color: Get.theme.colorScheme.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                  ],
                )),

            // Área de filtros y búsqueda
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: GlobalMemory.to.padding.left,
                vertical: GlobalMemory.to.padding.left / 1.5,
              ),
              child: Column(
                children: [
                  // Filtros por tipo de destinatario
                  if (controller.availableRecipientTypes.length > 1)
                    _buildRecipientTypeFilter(),

                  // Campo de búsqueda
                  if (controller.searchMultiple == true)
                    SearchWidget(
                      controller: controller.searchController,
                      onSearchChanged: controller.onSearchChanged,
                      clearSearch: controller.clearSearch,
                      isSearching: controller.isLoading,
                      isOffline: true,
                    ),
                ],
              ),
            ),

            // Lista de usuarios
            Expanded(
              child: Obx(() => controller.isLoading.value
                  ? _buildLoadingList()
                  : controller.usersView.isEmpty
                      ? _buildEmptyState()
                      : _buildUsersList()),
            ),
          ],
        ),
      ),
    );
  }

  /// Construye el filtro para tipos de destinatarios usando SelectTabWidget
  Widget _buildRecipientTypeFilter() {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: SelectTabWidget(
        isFirstActivate: controller.selectedRecipientTypeIndex,
        items: controller.availableRecipientTypes
            .map((type) => type.capitalize ?? type)
            .toList(),
        icons: _getRecipientTypeIcons(),
        isExpand: true,
      ),
    );
  }

  /// Obtiene los iconos para cada tipo de destinatario
  List<IconData> _getRecipientTypeIcons() {
    return controller.availableRecipientTypes.map((type) {
      switch (type.toLowerCase()) {
        case 'estudiantes':
          return Icons.school_outlined;
        case 'representantes':
          return Icons.family_restroom_outlined;
        case 'personal':
          return Icons.person_outline;
        default:
          return Icons.group_outlined;
      }
    }).toList();
  }

  /// Construye la lista de usuarios con skeleton loading
  Widget _buildLoadingList() {
    return ListView.builder(
      padding: EdgeInsets.symmetric(horizontal: GlobalMemory.to.padding.left),
      itemCount: 6,
      itemBuilder: (context, index) => Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: Container(
          height: 60,
          decoration: BoxDecoration(
            color: Get.theme.colorScheme.surface. withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  /// Construye el estado vacío cuando no hay usuarios
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.people_outline,
            size: 64,
            color: Get.theme.colorScheme.outline,
          ),
          const SizedBox(height: 16),
          Text(
            'No se encontraron destinatarios',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Get.theme.colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Intenta cambiar los filtros o el término de búsqueda',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: Get.theme.colorScheme.outline,
            ),
          ),
        ],
      ),
    );
  }

  /// Construye la lista principal de usuarios
  Widget _buildUsersList() {
    return Column(
      children: [
        // Opción "Seleccionar todos" si hay múltiples usuarios
        if (controller.usersView.length > 1)
          Padding(
            padding:
                EdgeInsets.symmetric(horizontal: GlobalMemory.to.padding.left),
            child: Obx(() => Container(
                  padding: const EdgeInsets.all(12),
                  margin: const EdgeInsets.only(bottom: 8),
                  decoration: BoxDecoration(
                    color: Get.theme.colorScheme.surface,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Checkbox(
                        value: controller.allUsersSelected.value,
                        onChanged: (value) =>
                            controller.onSelectAllUsers(value ?? false),
                        activeColor: Get.theme.colorScheme.primary,
                      ),
                      const SizedBox(width: 8), // Estándar: 8-12px
                      Text(
                        'Seleccionar todos',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Get.theme.colorScheme.onSurface,
                        ),
                      ),
                    ],
                  ),
                )),
          ),

        // Lista de usuarios
        Expanded(
          child: ListView.builder(
            padding:
                EdgeInsets.symmetric(horizontal: GlobalMemory.to.padding.left),
            itemCount: controller.usersView.length,
            itemBuilder: (context, index) {
              final user = controller.usersView[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Obx(() => _buildUserItem(user)),
              );
            },
          ),
        ),
      ],
    );
  }

  /// Construye un elemento individual de usuario
  Widget _buildUserItem(user) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Get.theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: user.selected.value
              ? Get.theme.colorScheme.primary
              : Get.theme.colorScheme.outline. withValues(alpha: 0.2),
          width: user.selected.value ? 2 : 1,
        ),
      ),
      child: InkWell(
        onTap: () => user.selected.value = !user.selected.value,
        borderRadius: BorderRadius.circular(12),
        child: Row(
          children: [
            // Checkbox
            Checkbox(
              value: user.selected.value,
              onChanged: (value) => user.selected.value = value ?? false,
              activeColor: Get.theme.colorScheme.primary,
            ),

            const SizedBox(width: 8), // Estándar: 8-12px

            // Avatar (si está disponible)
            if (user.foto?.thumbnail != null)
              CircleAvatar(
                radius: 20,
                backgroundImage: NetworkImage(user.foto!.thumbnail!),
              )
            else
              CircleAvatar(
                radius: 20,
                backgroundColor: Get.theme.colorScheme.primary. withValues(alpha: 0.1),
                child: Icon(
                  Icons.person,
                  color: Get.theme.colorScheme.primary,
                ),
              ),

            const SizedBox(width: 12),

            // Información del usuario
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Nombre principal
                  Text(
                    user.nombre ?? 'Usuario desconocido',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Get.theme.colorScheme.onSurface,
                    ),
                  ),

                  // Información secundaria
                  if (user.cursoParalelo != null || user.cargo != null)
                    const SizedBox(height: 4),

                  if (user.cursoParalelo != null)
                    Text(
                      user.cursoParalelo!,
                      style: TextStyle(
                        fontSize: 14,
                        color: Get.theme.colorScheme.outline,
                      ),
                    ),

                  if (user.cargo != null)
                    Text(
                      user.cargo!,
                      style: TextStyle(
                        fontSize: 14,
                        color: Get.theme.colorScheme.outline,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
