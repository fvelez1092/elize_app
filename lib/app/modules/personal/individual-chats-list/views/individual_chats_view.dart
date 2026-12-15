import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/personal/comunication/individual_chat_response_model.dart';
import 'package:elize/app/helpers/api_constants.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:elize/app/modules/widgets/dont_data_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/individual_chats_controller.dart';

/// Vista para mostrar la lista de chats individuales de una comunicación específica
///
/// Esta vista maneja tres flujos principales:
/// 1. Desde notificación: Muestra el chat individual específico
/// 2. Desde detalle de comunicación: Lista de estudiantes de esa comunicación
/// 3. Desde comunicaciones activas: Lista de estudiantes de comunicación seleccionada
///
/// Cada tarjeta representa un chat individual con un estudiante/representante específico.
class IndividualChatsView extends GetView<IndividualChatsController> {
  const IndividualChatsView({super.key});

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Column(
          children: [
            // AppBar personalizado
            Obx(() {
              final stats = controller.chats.length;
              return MyAppBarWidget(
                text: 'Chats Individuales ($stats)',
                onPressedBack: Get.back,
                showChangeRepresentative: false,
              );
            }),

            // Información de la comunicación base
            Container(
              width: Get.width,
              margin: EdgeInsets.all(GlobalMemory.to.padding.left),
              padding: EdgeInsets.all(GlobalMemory.to.padding.left),
              decoration: BoxDecoration(
                color: Get.theme.colorScheme.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: Get.theme.colorScheme.primary. withValues(alpha: 0.2),
                  width: 1,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),
                  Text(
                    "Asunto: ${controller.comunicacionBase.value?.asunto ?? "Sin asunto"}",
                    style: TextStyle(
                      color: Get.theme.colorScheme.onSurface,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Obx(() {
                    return Text(
                      controller.isLoading.value == true
                          ? "Cargando..."
                          : controller.mensajeAdicional.value,
                      style: TextStyle(
                        color: Get.theme.colorScheme.onSurface
                            .withAlpha((0.7 * 255).round()),
                        fontSize: 12,
                      ),
                    );
                  }),
                ],
              ),
            ),

            // Lista de chats individuales
            Expanded(
              child: Obx(() {
                if (controller.isLoading.value) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                if (controller.chatsIndividuales.isEmpty) {
                  return DontDataWidget(
                    svgDir: "assets/svgs/no-comunication.svg",
                    textTitle: "Sin chats activos",
                    textSubtitle:
                        "Aún no hay representantes que hayan respondido a esta comunicación",
                  );
                }

                return RefreshIndicator(
                  onRefresh: controller.refreshChats,
                  child: ListView.builder(
                    padding: EdgeInsets.symmetric(
                      horizontal: GlobalMemory.to.padding.left,
                      vertical: GlobalMemory.to.padding.left / 2,
                    ),
                    itemCount: controller.chatsIndividuales.length,
                    itemBuilder: (context, index) {
                      final chat = controller.chatsIndividuales[index];
                      return _buildChatIndividualCard(chat);
                    },
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  /// Widget para construir cada tarjeta de chat individual
  Widget _buildChatIndividualCard(IndividualChatItem chat) {
    String pathFoto = chat.estudiante?.foto?.path ?? "";
    //DateTime? fechaCreacion = chat.ultimoMensaje?.fechaCreacion;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Get.theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Get.theme.colorScheme.shadow. withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () => controller.navigateToIndividualChat(chat),
          child: Padding(
            padding: EdgeInsets.all(GlobalMemory.to.padding.left),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Avatar del representante
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: Get.theme.colorScheme.primary. withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: pathFoto != ""
                      ? Image.network(
                          "${ApiConfig.filesUrl}/$pathFoto",
                          fit: BoxFit.contain,
                        )
                      : Icon(
                          Icons.person,
                          color: Get.theme.colorScheme.primary,
                          size: 24,
                        ),
                ),

                const SizedBox(width: 12),

                // Información del chat
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Nombre del representante
                      Text(
                        chat.estudiante?.nombres ?? "Sin nombre",
                        style: TextStyle(
                          color: Get.theme.colorScheme.onSurface,
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),

                      const SizedBox(height: 2),

                      // Nombre del estudiante (representado)
                      Text(
                        chat.representante?.nombres ?? "Sin nombre",
                        style: TextStyle(
                          color:
                              Get.theme.colorScheme.onSurface. withValues(alpha: 0.6),
                          fontSize: 12,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),

                      const SizedBox(height: 2),

                      // Nombre del estudiante (representado)
                      Text(
                        chat.estudiante?.curso ?? "Sin curso",
                        style: TextStyle(
                          color:
                              Get.theme.colorScheme.onSurface. withValues(alpha: 0.6),
                          fontSize: 12,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),

                      const SizedBox(height: 8),

                      // Último mensaje
                      //Text(
                      //  chat.ultimoMensaje?.comentario == ""
                      //      ? "Aún no hay mensajes"
                      //      : chat.ultimoMensaje?.comentario ?? "",
                      //  style: TextStyle(
                      //    color:
                      //        Get.theme.colorScheme.onSurface. withValues(alpha: 0.8),
                      //    fontSize: 13,
                      //  ),
                      //  maxLines: 2,
                      //  overflow: TextOverflow.ellipsis,
                      //),
                      const SizedBox(height: 4),
                      // Text(
                      //   fechaCreacion != null
                      //       ? _formatFecha(fechaCreacion)
                      //       : "Sin fecha",
                      //   style: TextStyle(
                      //     color:
                      //         Get.theme.colorScheme.onSurface. withValues(alpha: 0.5),
                      //     fontSize: 11,
                      //   ),
                      // ),
                    ],
                  ),
                ),

                const SizedBox(width: 8),

                // Información adicional (fecha, estado)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    // Fecha del último mensaje

                    const SizedBox(height: 4),

                    // Indicador de mensajes sin leer (placeholder)
                    // TODO: Implementar lógica real para mensajes sin leer
                    // if (chat.tieneRespuestasSinLeer)
                    //   Container(
                    //     width: 8,
                    //     height: 8,
                    //     decoration: BoxDecoration(
                    //       color: Get.theme.colorScheme.primary,
                    //       shape: BoxShape.circle,
                    //     ),
                    //   ),

                    // Icono de chat
                    Icon(
                      Icons.chat_bubble_outline,
                      color: Get.theme.colorScheme.primary. withValues(alpha: 0.6),
                      size: 18,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Formatea la fecha para mostrar en la tarjeta
  //String _formatFecha(DateTime? fecha) {
  //  if (fecha == null) return "";

  //  final now = DateTime.now();
  //  final difference = now.difference(fecha);

  //  if (difference.inMinutes < 1) {
  //    return "Ahora";
  //  } else if (difference.inHours < 1) {
  //    return "${difference.inMinutes}m";
  //  } else if (difference.inDays < 1) {
  //    return DateFormat('HH:mm').format(fecha);
  //  } else if (difference.inDays < 7) {
  //    return "${difference.inDays}d";
  //  } else {
  //    return DateFormat('dd/MM').format(fecha);
  //  }
  //}
}
