import 'package:get/get.dart';

import '../controllers/chat_list_controller.dart';

/// Binding para la lista de chats activos
class ChatListBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ChatListController>(
      () => ChatListController(),
    );
  }
}
