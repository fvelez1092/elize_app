import 'package:get/get.dart';

import '../controllers/suggestions_mailbox_controller.dart';

class SuggestionsMailboxBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SuggestionsMailboxController>(
      () => SuggestionsMailboxController(up: Get.find()),
    );
  }
}
