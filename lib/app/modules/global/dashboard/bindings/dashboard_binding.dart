import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/providers/personal/comunication/filter_comunication_provider.dart';
import 'package:elize/app/data/providers/personal/comunication/personal_comunication_provider.dart';
import 'package:elize/app/data/providers/personal/home_personal_provider.dart';
import 'package:elize/app/data/providers/personal/partiales_curse_provider.dart';
import 'package:elize/app/data/providers/representative/activitie_pending_provider.dart';
import 'package:elize/app/data/providers/representative/activitie_provider.dart';
import 'package:elize/app/data/providers/representative/calendar_provider.dart';
import 'package:elize/app/data/providers/representative/class_room_provider.dart';
import 'package:elize/app/data/providers/representative/class_schedule_provider.dart';
import 'package:elize/app/data/providers/representative/comunication/representative_filter_comunication_provider.dart';
import 'package:elize/app/data/providers/representative/comunication/comunication_provider.dart';
import 'package:elize/app/data/providers/representative/note_provider.dart';
import 'package:elize/app/data/providers/representative/partial_provider.dart';
import 'package:elize/app/data/providers/representative/task_provider.dart';
import 'package:elize/app/data/providers/representative/total_home_provider.dart';
import 'package:elize/app/data/providers/student/comunications/student_comunication_provider.dart';
import 'package:elize/app/modules/personal/home-personal/controllers/home_personal_controller.dart';
import 'package:elize/app/modules/global/elize-assistant/controllers/elize_assistant_controller.dart';
import 'package:elize/app/services/elize_assistant_service.dart';
import 'package:elize/app/modules/personal/personal-classroom/controllers/personal_classroom_controller.dart';
import 'package:elize/app/modules/personal/personal-comunication/controllers/personal_comunication_controller.dart';
import 'package:elize/app/modules/representative/calendar/controllers/calendar_controller.dart';
import 'package:elize/app/modules/representative/class-schedule/controllers/class_schedule_controller.dart';
import 'package:elize/app/modules/representative/comunications/controllers/comunications_controller.dart';
import 'package:elize/app/modules/representative/home/controllers/home_controller.dart';
import 'package:elize/app/modules/representative/qualification/controllers/qualification_controller.dart';
import 'package:elize/app/modules/representative/room-class/controllers/room_class_controller.dart';
import 'package:elize/app/modules/representative/task/controllers/task_controller.dart';
import 'package:elize/app/modules/student/comunications/controllers/student_comunications_controller.dart';
import 'package:elize/app/modules/student/home-student/controllers/student_home_controller.dart';
import 'package:get/get.dart';

import 'package:elize/app/helpers/logger_profile.dart';

import '../controllers/dashboard_controller.dart';

final logger = getLogger('DashboardBinding');

class DashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ElizeAssistantService>(
      () => ElizeAssistantService(),
      fenix: true,
    );
    Get.lazyPut<ElizeAssistantController>(
      () =>
          ElizeAssistantController(service: Get.find<ElizeAssistantService>()),
      fenix: true,
    );
    Get.lazyPut<DashboardController>(
      () => DashboardController(),
    );
    if (GlobalMemory.to.isPersonal) {
      // ✅ FIX: Crear una sola instancia del PersonalComunicationProvider
      final personalComunicationProvider =
          Get.put(PersonalComunicationProvider());

      Get.put<HomePersonalController>(
        HomePersonalController(
          hpp: Get.put(HomePersonalProvider()),
          pcp: Get.put(PartialCurseProvider()),
          // personalComunicationProvider: personalComunicationProvider,
        ),
      );
      Get.lazyPut<PersonalComunicationController>(
        () => PersonalComunicationController(
          fp: Get.put(FilterComunicationProvider()),
          pc: personalComunicationProvider, // Reusar la misma instancia
        ),
      );
      Get.put<PersonalClassRoomController>(
        PersonalClassRoomController(),
      );
    } else {
      try {
        // binding de comunicaciones
        if (GlobalMemory.to.isStudent) {
          Get.put<StudentComunicationProvider>(StudentComunicationProvider());

          Get.lazyPut<StudentComunicationsController>(
            () => StudentComunicationsController(
              scp: Get.find<StudentComunicationProvider>(),
            ),
          );

          Get.put<StudentHomeController>(
            StudentHomeController(
              app: Get.put(ActivitiePendingProvider()),
              scp: Get.find<StudentComunicationProvider>(),
              totalHomeProvider: Get.put(TotalHomeProvider()),
            ),
          );
        } else {
          Get.put<ComunicationProvider>(ComunicationProvider());

          Get.put<RepresentativeFilterComunicationProvider>(
              RepresentativeFilterComunicationProvider());

          Get.lazyPut<ComunicationsController>(
            () => ComunicationsController(
                comunicationProvider: Get.find(),
                filterComunicationProvider: Get.find()),
          );

          Get.put<HomeController>(HomeController(
            app: Get.put(ActivitiePendingProvider()),
            cp: Get.find<ComunicationProvider>(),
            totalHomeProvider: Get.put(TotalHomeProvider()),
          ));
        }

        Get.lazyPut<RoomClassController>(
          () => RoomClassController(cp: Get.put(ClassRoomProvider())),
        );

        Get.put<QualificationController>(QualificationController(
            pp: Get.put(PartialProvider()), np: Get.put(NoteProvider())));

        Get.lazyPut<CalendarController>(
            () => CalendarController(cp: Get.put(CalendarProvider())));

        Get.lazyPut<TaskController>(
          () => TaskController(
            ap: Get.put(TaskProvider()),
          ),
        );

        Get.put<ClassScheduleController>(
          ClassScheduleController(csp: Get.put(ClassScheduleProvider())),
        );

        Get.lazyPut<ActivitieProvider>(
          () => ActivitieProvider(),
          fenix: true,
        );
      } catch (e) {
        logger.e('Error al registrar providers: $e');
      }
    }
  }
}
