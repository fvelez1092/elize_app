import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/dont_data_widget.dart';
import 'package:elize/app/modules/widgets/refresh_widget.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

import 'package:elize/app/modules/room-class/widgets/subject_card_widget.dart';
import 'package:elize/app/routes/app_pages.dart';
import '../controllers/room_class_controller.dart';

class RoomClassView extends GetView<RoomClassController> {
  const RoomClassView({super.key});
  @override
  Widget build(BuildContext context) {
    return RefreshWidget(
      controller: controller.refreshController,
      onRefresh: controller.fetchRoomClass,
      child: Obx(() =>
      //  controller.isLoading.value && !controller.list.isEmpty
          // ? const Center(
          //     child: CircularProgressIndicator(),
          //   )
          // :
           controller.list.isEmpty
              ? Padding(
                padding: GlobalMemory.to.padding,
                child: const DontDataWidget(
                    svgDir: 'assets/svgs/file-folder.svg',
                    textTitle: "Sin aulas configuradas",
                    textSubtitle: "Aún no tienes aulas dde clase configuradas",
                    // height: GlobalMemory.to.height < 750 ? 70 : 80,
                    // width: GlobalMemory.to.height < 750 ? 70 : 80,
                  ),
              )
              // :Text("data")
              // else
              : BodyWidget(
                  children: [
                    ..._list(),
                  ],
                )),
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
              description: e.descripcionClase??'sin descripcion',
              countActivities: e.actividades.toString(),
              conutActivitiesActive: e.actividadesPendientes,
              countActivitiesPending: e.correcionesPendientes,
            ),
          ),
        )
        .toList();
  }
}
