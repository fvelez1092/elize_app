import 'package:elize_app/app/data/global_memory.dart';
import 'package:elize_app/app/modules/class-activity-detail/bindings/class_activity_detail_binding.dart';
import 'package:elize_app/app/modules/class-activity-detail/views/class_activity_detail_view.dart';
import 'package:elize_app/app/modules/class-activities/bindings/class_activities_binding.dart';
import 'package:elize_app/app/modules/class-activities/views/class_activities_view.dart';
import 'package:elize_app/app/modules/room-class/bindings/room_class_binding.dart';
import 'package:elize_app/app/modules/room-class/widgets/subject_card_widget.dart';
import 'package:elize_app/app/modules/widgets/container_section_widget.dart';
import 'package:elize_app/app/modules/widgets/my_title_bar_widget.dart';
import 'package:elize_app/app/routes/app_pages.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/room_class_controller.dart';

class RoomClassView extends GetView<RoomClassController> {
  const RoomClassView({super.key});

  @override
  Widget build(BuildContext context) {
    // subnavegacion entre esta page y page2
    return WillPopScope(
      onWillPop: () async {
        if (controller.navigatorKey.currentState!.canPop()) {
          controller.navigatorKey.currentState!.pop();
          return false;
        }
        return true;
      },
      child: Navigator(
        key: controller.navigatorKey,
        onGenerateRoute: (settings) {
          GetPage builder;
          switch (settings.name) {
            case '/':
              builder = GetPage(
                name: Routes.roomClass,
                page: () => page(),
                binding: RoomClassBinding(),
              );
              break;
            case Routes.classActivities:
              builder = GetPage(
                name: Routes.classActivities,
                page: () => ClassActivitiesView(),
                binding: ClassActivitiesBinding(),
              );
              break;
            case Routes.classActivityDetail:
              builder = GetPage(
                name: Routes.classActivityDetail,
                page: () => ClassActivityDetailView(),
                binding: ClassActivityDetailBinding(),
              );
              break;
            default:
              throw Exception('Invalid route: ${settings.name}');
          }
          return GetPageRoute(
            settings: settings,
            page: () => builder.page(),
            binding: builder.binding,
            // transition: Transition.zoom,
            transitionDuration: const Duration(milliseconds: 100),
          );
        },
      ),
    );
  }

  Widget page() => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(
                height: 10,
              ),
              Text(GlobalMemory.to.institution.institucion,
                  style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: Get.theme.colorScheme.onPrimary),
                  textAlign: TextAlign.end),
              const SizedBox(
                height: 10,
              ),
              ContainerSectionWidget(
                children: [
                  const MyTitleBarWidget(
                    title: "Aula de clases",
                    // height: 30,
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  GestureDetector(
                    onTap: () {
                      controller.navigatorKey.currentState!
                          .pushNamed(Routes.classActivities);
                    },
                    child: const SubjectCardWidget(
                      subject: "ANÁLISIS MATEMÁTICO I ",
                      teacher: "MARTIN LUTHER KING",
                      countActivities: "10",
                      conutActivitiesActive: 5,
                      countActivitiesPending: 1,
                    ),
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  const SubjectCardWidget(
                    subject: "Matemáticas",
                    teacher: "Juan Pérez",
                    countActivities: "10",
                    conutActivitiesActive: 5,
                    countActivitiesPending: 0,
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  const SubjectCardWidget(
                    subject: "Matemáticas",
                    teacher: "Juan Pérez",
                    countActivities: "10",
                    conutActivitiesActive: 5,
                    countActivitiesPending: 0,
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  const SubjectCardWidget(
                    subject: "Matemáticas",
                    teacher: "Juan Pérez",
                    countActivities: "10",
                    conutActivitiesActive: 5,
                    countActivitiesPending: 0,
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  const SubjectCardWidget(
                    subject: "Matemáticas",
                    teacher: "Juan Pérez",
                    countActivities: "10",
                    conutActivitiesActive: 5,
                    countActivitiesPending: 0,
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  const SubjectCardWidget(
                    subject: "Matemáticas",
                    teacher: "Juan Pérez",
                    countActivities: "10",
                    conutActivitiesActive: 5,
                    countActivitiesPending: 0,
                  ),
                ],
              ),
            ],
          ),
        ),
      );
  Widget page2() => Container(
        color: Colors.red,
        child: const Center(
          child: Text("Hola"),
        ),
      );
}
