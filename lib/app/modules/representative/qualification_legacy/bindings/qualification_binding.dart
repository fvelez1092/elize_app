import 'package:elize/app/data/providers/representative/note_provider.dart';
import 'package:elize/app/data/providers/representative/partial_provider.dart';
import 'package:get/get.dart';

import '../controllers/qualification_controller.dart';

class QualificationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<QualificationController>(
      () => QualificationController(
          pp: Get.put(PartialProvider()), np: Get.put(NoteProvider())),
    );
  }
}
