import 'package:elize_app/app/modules/comunications/controllers/comunications_controller.dart';
import 'package:elize_app/app/modules/dashboard/controllers/dashboard_controller.dart';
import 'package:elize_app/app/routes/app_pages.dart';
import 'package:flutter/material.dart';

import 'package:elize_app/app/modules/widgets/my_title_bar_widget.dart';
import 'package:elize_app/app/modules/home/widgets/comunication_dont_see_widget.dart';
import 'package:elize_app/app/modules/widgets/container_section_widget.dart';
import 'package:get/get.dart';

class ComunicationsWidget extends StatelessWidget {
  ComunicationsWidget({
    super.key,
    required this.title,
  });

  final String title;
  final ComunicationsController cc = Get.find<ComunicationsController>();

  final dc = Get.find<DashboardController>();

  final ccomC = Get.find<ComunicationsController>();

  @override
  Widget build(BuildContext context) {
    return ContainerSectionWidget(children: [
      MyTitleBarWidget(
        title: title,
        // height: 30,
      ),
      const SizedBox(
        height: 10,
      ),
      Obx(() => cc.isLoading.value
          ? const Center(
              child: Text("Cargando..."),
            )
          : Column(children: _buildComunications())),
    ]);
  }

  List<Widget> _buildComunications() => cc.dontReadComunications
      .map((e) => GestureDetector(
            onTap: () {
              if (dc.selectedIndex.value == 0) {
                dc.selectedIndex.value = dc.modules.modulos.indexOf(
                    dc.modules.modulos.firstWhere(
                        (element) => element.icono == "local_post_office"));
              }
              ccomC.pushNamed(
                  routeName: Routes.comunicationDetail, comunication: e);
            },
            child: ComunicationDontSeeWidget(
              comunication: e,
            ),
          ))
      .toList();
}
