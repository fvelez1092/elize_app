import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/global/chat-list/controllers/chat_list_controller.dart';
import 'package:elize/app/modules/widgets/dont_data_widget.dart';
import 'package:elize/app/modules/widgets/item_splash_widget.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Vista de lista de chats activos P2P
class ChatListView extends GetView<ChatListController> {
  const ChatListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Get.theme.colorScheme.inverseSurface,
      body: SafeArea(
        child: Column(
          children: [
            MyAppBarWidget(
              text: '💬 Chats Activos',
              onPressedBack: () => Get.back(),
              showChangeRepresentative: false,
            ),
            Expanded(
              child: Container(
                margin: GlobalMemory.to.padding,
                decoration: BoxDecoration(
                  color: Get.theme.colorScheme.surface,
                  borderRadius: BorderRadius.circular(15),
                ),
                padding: EdgeInsets.all(GlobalMemory.to.padding.left),
                child: Obx(() {
                  if (controller.isLoading.value) {
                    return _buildLoadingState();
                  }

                  if (controller.activeChats.isEmpty) {
                    return _buildEmptyState();
                  }

                  return _buildChatList();
                }),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => controller.startNewChat(),
        backgroundColor: Get.theme.colorScheme.primary,
        foregroundColor: Get.theme.colorScheme.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        child: const Icon(Icons.add_comment_outlined),
      ),
    );
  }

  /// Estado de carga
  Widget _buildLoadingState() {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }

  /// Estado vacío - sin chats
  Widget _buildEmptyState() {
    return Center(
      child: DontDataWidget(
        svgDir: 'assets/svgs/no-comunication.svg',
        textTitle: "Sin chats activos",
        textSubtitle: GlobalMemory.to.isPersonal
            ? "Inicia una conversación con representantes o estudiantes"
            : "Inicia una conversación con el personal docente",
      ),
    );
  }

  /// Lista de chats activos
  Widget _buildChatList() {
    return RefreshIndicator(
      onRefresh: controller.refreshChats,
      child: ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(
          parent: BouncingScrollPhysics(),
        ),
        itemCount: controller.activeChats.length,
        separatorBuilder: (context, index) => Divider(
          color: Get.theme.colorScheme.inverseSurface.withOpacity(0.3),
          height: 1,
          thickness: 1,
        ),
        itemBuilder: (context, index) {
          final chat = controller.activeChats[index];
          return _buildChatItem(chat);
        },
      ),
    );
  }

  /// Item individual de chat
  Widget _buildChatItem(ActiveChat chat) {
    return ItemSplashWidget(
      onTap: () => controller.openChat(chat),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Avatar del participante
            _buildAvatar(chat),

            const SizedBox(width: 12),

            // Contenido del chat
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Fila superior: Nombre y hora
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Nombre del participante
                      Expanded(
                        child: Text(
                          chat.participantName,
                          style: TextStyle(
                            fontWeight: chat.isUnread
                                ? FontWeight.bold
                                : FontWeight.w600,
                            fontSize: Get.height < 700 ? 14 : 16,
                            color: Get.theme.colorScheme.onSurface,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),

                      // Hora del último mensaje
                      Text(
                        chat.formattedTime,
                        style: TextStyle(
                          fontSize: Get.height < 700 ? 11 : 12,
                          color: chat.isUnread
                              ? Get.theme.colorScheme.primary
                              : Get.theme.colorScheme.onSecondary,
                          fontWeight: chat.isUnread
                              ? FontWeight.bold
                              : FontWeight.normal,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 2),

                  // Rol del participante (si existe)
                  if (chat.participantRole != null) ...[
                    Text(
                      chat.participantRole!,
                      style: TextStyle(
                        fontSize: Get.height < 700 ? 10 : 11,
                        color: Get.theme.colorScheme.onSecondary,
                        fontStyle: FontStyle.italic,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                  ],

                  // Último mensaje
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          chat.getTruncatedMessage(40), // Máximo 40 caracteres
                          style: TextStyle(
                            fontSize: Get.height < 700 ? 12 : 13,
                            color: chat.isUnread
                                ? Get.theme.colorScheme.onSurface
                                : Get.theme.colorScheme.onSecondary,
                            fontWeight: chat.isUnread
                                ? FontWeight.w500
                                : FontWeight.normal,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),

                      // Indicador de no leído
                      if (chat.isUnread) ...[
                        const SizedBox(width: 8),
                        Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: Get.theme.colorScheme.primary,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Avatar del participante
  Widget _buildAvatar(ActiveChat chat) {
    return Container(
      width: Get.height < 700 ? 45 : 50,
      height: Get.height < 700 ? 45 : 50,
      decoration: BoxDecoration(
        color: Get.theme.colorScheme.primary.withOpacity(0.1),
        shape: BoxShape.circle,
        border: chat.isUnread
            ? Border.all(color: Get.theme.colorScheme.primary, width: 2)
            : null,
      ),
      child: chat.participantAvatar != null
          ? ClipOval(
              child: Image.network(
                chat.participantAvatar!,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    _buildDefaultAvatar(chat),
              ),
            )
          : _buildDefaultAvatar(chat),
    );
  }

  /// Avatar por defecto con iniciales
  Widget _buildDefaultAvatar(ActiveChat chat) {
    final initials = chat.participantName.isNotEmpty
        ? chat.participantName.split(' ').take(2).map((e) => e[0]).join('')
        : '?';

    return Center(
      child: Text(
        initials.toUpperCase(),
        style: TextStyle(
          color: Get.theme.colorScheme.primary,
          fontSize: Get.height < 700 ? 16 : 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
