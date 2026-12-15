import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/global/chat-list/controllers/chat_list_controller.dart';
import 'package:elize/app/modules/widgets/chat_widgets/chat_item_widget.dart';
import 'package:elize/app/modules/widgets/dont_data_widget.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Vista de lista de chats activos P2P
class ChatListView extends GetView<ChatListController> {
  const ChatListView({super.key});

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return Scaffold(
      backgroundColor: Colors.transparent,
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
      child: ListView.builder(
        physics: const AlwaysScrollableScrollPhysics(
          parent: BouncingScrollPhysics(),
        ),
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: controller.activeChats.length,
        itemBuilder: (context, index) {
          final chat = controller.activeChats[index];
          return ChatItemWidget(
            chat: chat,
            onTap: () => controller.openChat(chat),
          );
        },
      ),
    );
  }
}
