import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/personal/comunication/personal_comunication_response_model.dart';
import 'package:elize/app/data/models/representative/comunication/representative_comunication_response_model.dart';
import 'package:elize/app/modules/active-chats/controllers/active_chats_controller.dart';
import 'package:elize/app/modules/active-chats/widgets/active_chat_item_widget.dart';
import 'package:elize/app/modules/widgets/dont_data_widget.dart';
import 'package:elize/app/modules/widgets/item_splash_widget.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ActiveChatsView extends GetView<ActiveChatsController> {
  const ActiveChatsView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Get.theme.colorScheme.surface,
        body: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: GlobalMemory.to.padding.left,
          ),
          child: Column(
            children: [
              // AppBar personalizada
              MyAppBarWidget(
                onPressedBack: () => Get.back(),
                text: "Conversaciones Activas",
                showChangeRepresentative: false,
                withPadding: false,
                color: Get.theme.colorScheme.surface,
                actions: [
                  // Botón de actualizar
                  ItemSplashWidget(
                    decoration: BoxDecoration(
                      color: Get.theme.colorScheme.surface,
                      borderRadius: BorderRadius.circular(50),
                    ),
                    onTap: () => controller.refreshActiveChats(),
                    child: Obx(() => SizedBox(
                          width: Get.height < 750 ? 40 : 50,
                          height: Get.height < 750 ? 40 : 50,
                          child: controller.isRefreshing.value
                              ? Padding(
                                  padding: const EdgeInsets.all(12),
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Get.theme.colorScheme.primary,
                                  ),
                                )
                              : Icon(
                                  Icons.refresh_outlined,
                                  size: Get.height < 750 ? 20 : 24,
                                ),
                        )),
                  ),
                ],
              ),

              // Estadísticas rápidas
              _buildStatsBar(),

              const SizedBox(height: 16),

              // Lista de chats activos
              Expanded(
                child: Obx(() {
                  if (controller.isLoading.value) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }

                  if (controller.activeChats.isEmpty) {
                    return const Center(
                      child: DontDataWidget(
                        svgDir: "assets/svgs/si-comunication.svg",
                        height: 200,
                        textTitle: "No hay conversaciones activas",
                        textSubtitle:
                            "No tienes comunicaciones con conversaciones habilitadas o todas han expirado.",
                      ),
                    );
                  }

                  return RefreshIndicator(
                    onRefresh: controller.refreshActiveChats,
                    child: ListView.builder(
                      physics: const AlwaysScrollableScrollPhysics(),
                      itemCount: controller.activeChats.length,
                      padding: const EdgeInsets.only(bottom: 20),
                      itemBuilder: (context, index) {
                        final comunicacion = controller.activeChats[index];
                        return ActiveChatItemWidget(
                          comunicacion: comunicacion,
                          onTap: () => controller.openChat(comunicacion),
                        );
                      },
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
        // ✅ BOTÓN FLOTANTE HABILITADO: Solo para usuarios que NO son estudiantes
        // floatingActionButton: Obx(() => !GlobalMemory.to.isStudent
        //   ? _buildFloatingActionButton()
        //   : const SizedBox.shrink()),
      ),
    );
  }

  Widget _buildStatsBar() {
    return Obx(() {
      final stats = controller.estadisticas;

      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Get.theme.colorScheme.primaryContainer.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: Get.theme.colorScheme.outline.withOpacity(0.1),
          ),
        ),
        child: Row(
          children: [
            // Total de chats
            Expanded(
              child: _buildStatItem(
                icon: Icons.chat_bubble_outline,
                label: "Total",
                value: "${stats['total']}",
                color: Get.theme.colorScheme.primary,
              ),
            ),

            // Chats sin leer
            Expanded(
              child: _buildStatItem(
                icon: Icons.mark_chat_unread,
                label: "Sin leer",
                value: "${stats['sinLeer']}",
                color: ColorsApp.warning,
              ),
            ),

            // Chats con mensajes
            Expanded(
              child: _buildStatItem(
                icon: Icons.forum,
                label: "Con mensajes",
                value: "${stats['conMensajes']}",
                color: ColorsApp.success,
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget _buildStatItem({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          color: color,
          size: 20,
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            color: Get.theme.colorScheme.onSurface.withOpacity(0.6),
          ),
        ),
      ],
    );
  }

  /// Construye el FloatingActionButton condicional
  /// Solo se muestra cuando hay comunicaciones que permiten respuesta y envío
  Widget _buildFloatingActionButton() {
    // Verificar si hay al menos una comunicación que cumple las condiciones del botón flotante
    bool shouldShowButton = controller.activeChats.any((comunicacion) {
      if (comunicacion is PersonalComunication) {
        // Para comunicaciones de personal: respuesta AND enviarRespuesta deben ser true
        return (comunicacion.respuesta ?? false) &&
            (comunicacion.enviarRespuesta ?? false);
      } else if (comunicacion is Comunication) {
        // Para comunicaciones de representantes: respuesta AND enviarRespuesta deben ser true
        return (comunicacion.respuesta ?? false) &&
            (comunicacion.enviarRespuesta ?? false);
      }
      return false;
    });

    if (!shouldShowButton) {
      return const SizedBox
          .shrink(); // No mostrar botón si no hay comunicaciones válidas
    }

    return FloatingActionButton.extended(
      onPressed: () {
        // Encontrar la primera comunicación que cumple las condiciones
        final validComunication = controller.activeChats.firstWhere(
          (comunicacion) {
            if (comunicacion is PersonalComunication) {
              return (comunicacion.respuesta ?? false) &&
                  (comunicacion.enviarRespuesta ?? false);
            } else if (comunicacion is Comunication) {
              return (comunicacion.respuesta ?? false) &&
                  (comunicacion.enviarRespuesta ?? false);
            }
            return false;
          },
          orElse: () => null,
        );

        if (validComunication != null) {
          controller.openChat(validComunication);
        }
      },
      icon: const Icon(Icons.chat_bubble_outline),
      label: const Text('Nueva Respuesta'),
      backgroundColor: Get.theme.colorScheme.primary,
      foregroundColor: Get.theme.colorScheme.onPrimary,
    );
  }
}
