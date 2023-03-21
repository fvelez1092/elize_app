import 'package:elize_app/app/modules/widgets/body_widget.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

import 'package:elize_app/app/data/global_memory.dart';
import 'package:elize_app/app/modules/room-class/widgets/subject_card_widget.dart';
import 'package:elize_app/app/modules/widgets/container_section_widget.dart';
import 'package:elize_app/app/modules/widgets/my_title_bar_widget.dart';
import 'package:elize_app/app/routes/app_pages.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import '../controllers/room_class_controller.dart';

class RoomClassView extends GetView<RoomClassController> {
  const RoomClassView({super.key});
  @override
  Widget build(BuildContext context) {
    return SmartRefresher(
      controller: controller.refreshController,
      enablePullDown: true,
      enablePullUp: false,
      header: WaterDropHeader(
        complete: const Icon(Icons.check, color: Colors.green),
        waterDropColor: Get.theme.colorScheme.primary,
      ),
      // footer: const ClassicFooter(
      //   loadStyle: LoadStyle.ShowWhenLoading,
      //   completeDuration: Duration(milliseconds: 500),
      // ),
      onRefresh: controller.fetchRoomClass,
      onLoading: controller.fetchRoomClass,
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
            () => controller.isLoading.value
                ? const Center(
                    child: CircularProgressIndicator(),
                  )
                : ContainerSectionWidget(
                    children: [
                      const MyTitleBarWidget(
                        title: "Aula de clases",
                        // height: 30,
                      ),
                      const SizedBox(
                        height: 15,
                      ),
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
              Get.toNamed(Routes.classActivities, arguments: e);
            },
            child: SubjectCardWidget(
              subject: e.aliasAsignatura,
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
