import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/dont_data_widget.dart';
// import 'package:elize/app/modules/widgets/refresh_widget.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

import 'package:elize/app/modules/room-class/widgets/subject_card_widget.dart';
import 'package:elize/app/routes/app_pages.dart';
import '../controllers/room_class_controller.dart';

class RoomClassView extends GetView<RoomClassController> {
  const RoomClassView({super.key});
  @override
  Widget build(BuildContext context) {
    return
        //  controller.isLoading.value && !controller.list.isEmpty
        // ? const Center(
        //     child: CircularProgressIndicator(),
        //   )
        // :
        RefreshIndicator(
      onRefresh: controller.fetchRoomClass,
      child: Obx(
        () => BodyWidget(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: controller.list.isEmpty
              ? const [
                  DontDataWidget(
                    svgDir: 'assets/svgs/work-note 1.svg',
                    textTitle: "Sin asignaturas configuradas",
                    textSubtitle:
                        "¡Al parecer aún no tienes asignaturas registradas!",
                    // height: GlobalMemory.to.height < 750 ? 70 : 80,
                    // width: GlobalMemory.to.height < 750 ? 70 : 80,
                  )
                ]
              : _list(),
        ),
      ),
    );
  }

  List<Widget> _list() {
    return controller.list
        .map(
          (e) => GestureDetector(
            onTap: () {
              if (controller.isLoading.value) return;
              Get.toNamed(Routes.dashboardRoomClass, arguments: e);
            },
            child: SubjectCardWidget(
              subject: e.asignatura,
              teacher: e.docente,
              description: e.descripcionClase,
              countActivities: e.actividades.toString(),
              conutActivitiesActive: e.actividadesPendientes,
              countActivitiesPending: e.correcionesPendientes,
            ),
          ),
        )
        .toList();
  }
}
