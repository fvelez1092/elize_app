import 'package:elize/app/modules/active-chats/controllers/active_chats_controller.dart';
import 'package:get/get.dart';

class ActiveChatsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ActiveChatsController>(
      () => ActiveChatsController(),
    );
  }
}
