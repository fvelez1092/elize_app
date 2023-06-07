import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/dont_data_widget.dart';
import 'package:elize/app/modules/widgets/refresh_widget.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

import 'package:elize/app/modules/room-class/widgets/subject_card_widget.dart';
import 'package:elize/app/modules/widgets/container_section_widget.dart';
import 'package:elize/app/routes/app_pages.dart';
import '../controllers/room_class_controller.dart';

class RoomClassView extends GetView<RoomClassController> {
  const RoomClassView({super.key});
  @override
  Widget build(BuildContext context) {
    return RefreshWidget(
      controller: controller.refreshController,
      onRefresh: controller.fetchRoomClass,
      child: BodyWidget(
        children: [
         
        
          Obx(
            () => ContainerSectionWidget(
              children: [
                // const MyTitleBarWidget(
                //   title: "Aula de clases",
                //   // height: 30,
                // ),
                // const SizedBox(
                //   height: 15,
                // ),
                if (controller.isLoading.value && controller.list.isEmpty)
                  const Center(
                    child: CircularProgressIndicator(),
                  )
                else if (controller.list.isEmpty)
                  const Center(child: const DontDataWidget(
                                   
                                    svgDir: 'assets/svgs/check 1.svg',
                                    textTitle: "Sin actividades pendientes",
                                    textSubtitle:
                                        "¡Genial!, no tienes actividades pendientes por hacer",
                                    // height: GlobalMemory.to.height < 750 ? 70 : 80,
                                    // width: GlobalMemory.to.height < 750 ? 70 : 80,
                                  ))
                else
                  ..._list()
              ],
            ),
          ),
        ],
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
              countActivities: e.actividades.toString(),
              conutActivitiesActive: e.actividadesPendientes,
              countActivitiesPending: e.correcionesPendientes,
            ),
          ),
        )
        .toList();
  }
}
