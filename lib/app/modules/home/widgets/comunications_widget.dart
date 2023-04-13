import 'package:elize/app/data/models/comunication_dont_read_response_model.dart';
import 'package:elize/app/modules/comunications/controllers/comunications_controller.dart';
import 'package:elize/app/modules/dashboard/controllers/dashboard_controller.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:flutter/material.dart';

import 'package:elize/app/modules/widgets/my_title_bar_widget.dart';
import 'package:elize/app/modules/home/widgets/comunication_dont_see_widget.dart';
import 'package:elize/app/modules/widgets/container_section_widget.dart';
import 'package:get/get.dart';

class ComunicationsWidget extends StatelessWidget {
  ComunicationsWidget({
    super.key,
    required this.title,
    required this.all,
  });

  final String title;
  final bool all;
  final ComunicationsController cc = Get.find<ComunicationsController>();

  final dc = Get.find<DashboardController>();

  @override
  Widget build(BuildContext context) {
    final RxList<Comunication> mysComunications =
        all ? cc.comunications : cc.dontReadComunications;
    return ContainerSectionWidget(children: [
      MyTitleBarWidget(
        title: title,
        // height: 30,
      ),
      const SizedBox(
        height: 10,
      ),
      all
          ? Obx(() => cc.isLoading.value
              ? const Center(
                  child: Text("Cargando..."),
                )
              : Column(children: _buildComunications2(mysComunications)))
          : Obx(() => cc.isLoadingDR.value
              ? const Center(
                  child: Text("Cargando..."),
                )
              : Column(children: _buildComunications2(mysComunications))),
    ]);
  }

  List<Widget> _buildComunications2(RxList<Comunication> mysComunications) {
    List<Widget> items = [];
    String fecha = "";
    if (mysComunications.isEmpty) {
      items.add(Center(
        child: Text(
          "No hay comunicados",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: Get.theme.colorScheme.onSurface,
          ),
        ),
      ));
    }
    for (var item in mysComunications) {
      var thisDate = item.comunicado.split(".")[0].toLowerCase();
      if (fecha != thisDate) {
        items.add(MyTitleBarWidget(
          title: item.fechaComunicacion != null
              ? 
              item.fechaComunicacion!.day == DateTime.now().day &&
                      item.fechaComunicacion!.month == DateTime.now().month

                  ? "Hoy"
                  : '${item.fechaComunicacion!.day} de ${mapMonths[item.fechaComunicacion!.month]!.toLowerCase()}'
              : '${item.comunicado2!.day} de ${mapMonths[item.comunicado2!.month]!.toLowerCase()}',
          textColor: const Color(0xff656464),
          // sizeTitle: 18,

          // paddingbottom: 10,
        ));
        items.add(const SizedBox(
          height: 12,
        ));
      }
      fecha = thisDate;

      items.add(GestureDetector(
        onTap: () {
          // if (dc.selectedIndex.value == 0) {
          //   dc.selectedIndex.value = dc.modules.modulos.indexOf(
          //     dc.modules.modulos.firstWhere(
          //         (element) => element.icono == "local_post_office"),
          //   );
          // }
          cc.onTapComunication(item, fromHome: !all);
        },
        child: ComunicationDontSeeWidget(
          comunication: item,
        ),
      ));
    }
    return items;
  }
}
