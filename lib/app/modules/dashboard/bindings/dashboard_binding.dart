import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/providers/activitie_pending_provider.dart';
import 'package:elize/app/data/providers/activitie_provider.dart';
import 'package:elize/app/data/providers/calendar_provider.dart';
import 'package:elize/app/data/providers/class_room_provider.dart';
import 'package:elize/app/data/providers/comunication_provider.dart';
import 'package:elize/app/data/providers/note_provider.dart';
import 'package:elize/app/data/providers/partial_provider.dart';
import 'package:elize/app/data/providers/personal/home_personal_provider.dart';
import 'package:elize/app/data/providers/personal/partiales_curse_provider.dart';
import 'package:elize/app/data/providers/task_provider.dart';
import 'package:elize/app/data/providers/total_home_provider.dart';
import 'package:elize/app/modules/calendar/controllers/calendar_controller.dart';
import 'package:elize/app/modules/comunications/controllers/comunications_controller.dart';
import 'package:elize/app/modules/home/controllers/home_controller.dart';
import 'package:elize/app/modules/personal/home-personal/controllers/home_personal_controller.dart';
import 'package:elize/app/modules/personal/personal-classroom/controllers/personal_classroom_controller.dart';
import 'package:elize/app/modules/personal/personal-comunication/controllers/personal_comunication_controller.dart';
import 'package:elize/app/modules/qualification/controllers/qualification_controller.dart';
import 'package:elize/app/modules/room-class/controllers/room_class_controller.dart';
import 'package:elize/app/modules/task/controllers/task_controller.dart';
import 'package:get/get.dart';

import '../controllers/dashboard_controller.dart';

class DashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DashboardController>(
      () => DashboardController(),
    );
    if (GlobalMemory.to.isPersonal) {
      Get.put<HomePersonalController>(
        HomePersonalController(
          hpp: Get.put(HomePersonalProvider()),
          pcp: Get.put(PartialCurseProvider()),
        ),
      );
      Get.put<PersonalComunicationController>(
        PersonalComunicationController(
            // cp: Get.put(ComunicationProvider()),
            ),
      );
      Get.put<PersonalClassRoomController>(
        PersonalClassRoomController(),
      );
    } else {
      Get.put<HomeController>(HomeController(
        app: Get.put(ActivitiePendingProvider()),
        cp: Get.put(ComunicationProvider()),
        totalHomeProvider: Get.put(TotalHomeProvider()),
      ));
      Get.lazyPut<RoomClassController>(
        () => RoomClassController(cp: Get.put(ClassRoomProvider())),
      );

      Get.lazyPut<QualificationController>(
          () => QualificationController(pp: Get.put(PartialProvider()), np: Get.put(NoteProvider())));

      Get.lazyPut<ComunicationsController>(
        () => ComunicationsController(cp: Get.find()),
      );

      Get.lazyPut<CalendarController>(() => CalendarController(cp: Get.put(CalendarProvider())));

      // Get.lazyPut<CollectingController>(() => CollectingController(
      //       cp: Get.put(CollectingProvider()),
      //       ewp: Get.put(ExpiredWalletProvider()),
      //       mpp: Get.put(MadePaymentsProvider()),
      //     ));

      Get.lazyPut<TaskController>(
        () => TaskController(
          ap: Get.put(TaskProvider()),
        ),
      );
      Get.lazyPut<ActivitieProvider>(
        () => ActivitieProvider(),
        fenix: true,
      );
    }
  }
}
