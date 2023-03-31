import 'package:elize_app/app/data/providers/activitie_provider.dart';
import 'package:elize_app/app/data/providers/class_room_provider.dart';
import 'package:elize_app/app/data/providers/comunication_provider.dart';
import 'package:elize_app/app/data/providers/note_provider.dart';
import 'package:elize_app/app/data/providers/partial_provider.dart';
import 'package:elize_app/app/modules/comunications/controllers/comunications_controller.dart';
import 'package:elize_app/app/modules/home/controllers/home_controller.dart';
import 'package:elize_app/app/modules/qualification/controllers/qualification_controller.dart';
import 'package:elize_app/app/modules/room-class/controllers/room_class_controller.dart';
import 'package:get/get.dart';

import '../controllers/dashboard_controller.dart';
import 'package:elize_app/app/data/providers/modules_provider.dart';

class DashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DashboardController>(
      () => DashboardController(),
    );
    Get.put<HomeController>(HomeController(
      modulesProvider: Get.find<ModulesProvider>(),
    ));
    Get.lazyPut<RoomClassController>(
      () => RoomClassController(cp: Get.put(ClassRoomProvider())),
    );

    Get.lazyPut<QualificationController>(() => QualificationController(
        pp: Get.put(PartialProvider()), np: Get.put(NoteProvider())));

    Get.lazyPut<ComunicationsController>(
      () => ComunicationsController(cp: Get.put(ComunicationProvider())),
    );

    Get.lazyPut<ActivitieProvider>(
      () => ActivitieProvider(),
      fenix: true,
    );
  }
}
