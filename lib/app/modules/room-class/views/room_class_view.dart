import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/refresh_widget.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/room-class/widgets/subject_card_widget.dart';
import 'package:elize/app/modules/widgets/container_section_widget.dart';
import 'package:elize/app/modules/widgets/my_title_bar_widget.dart';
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
          Obx(
            ()=> ContainerSectionWidget(
              children: [
                const MyTitleBarWidget(
                  title: "Aula de clases",
                  // height: 30,
                ),
                const SizedBox(
                  height: 15,
                ),
                if (controller.isLoading.value && controller.list.isEmpty)
                  const Center(
                    child: CircularProgressIndicator(),
                  )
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
                Get.toNamed(Routes.classActivities, arguments: e);
            },
            child: SubjectCardWidget(
              subject: e.asignatura,
              teacher: e.docente,
              countActivities: e.actividades,
              conutActivitiesActive: e.actividadesPendientes,
              countActivitiesPending: e.correcionesPendientes,
            ),
          ),
        )
        .toList();
  }
}
