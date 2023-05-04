import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/comunication_response_model.dart';
import 'package:elize/app/modules/comunications/controllers/comunications_controller.dart';
import 'package:elize/app/modules/dashboard/controllers/dashboard_controller.dart';
import 'package:elize/app/modules/home/controllers/home_controller.dart';
import 'package:elize/app/modules/widgets/dont_data_widget.dart';
import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/material.dart';

import 'package:elize/app/modules/widgets/my_title_bar_widget.dart';
import 'package:elize/app/modules/home/widgets/comunication_widget.dart';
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
  final HomeController hc = Get.find<HomeController>();

  final dc = Get.find<DashboardController>();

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
      Obx(() => (all &&
                  cc.isLoading.value &&
                  cc.comunications.isEmpty &&
                  !cc.refreshController.isRefresh) ||
              (!all &&
                  hc.loadingADrComunications.value &&
                  hc.dontReadComunications.isEmpty &&
                  hc.loadingADrComunications.value)
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : Column(
              children: _buildComunications2(
                  all ? cc.comunications : hc.dontReadComunications))),
    ]);
  }

  List<Widget> _buildComunications2(List<Comunication> mysComunications) {
    List<Widget> items = [];
    String fecha = "";

    if (mysComunications.isEmpty) {
      items.add(
        Center(
          child: !all
              ? Container(
                  margin: const EdgeInsets.symmetric(vertical: 10),
                  child: Column(
                    children: const [
                      SizedBox(
                        height: 10,
                      ),
                      Text(
                        "Nada en comunicaciones no leídas",
                        style: TextStyle(
                          fontSize: 15,
                          color: ColorsApp.titleDrawer,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Text(
                        "Parece vacío por aquí",
                        style: TextStyle(
                          fontSize: 15,
                          color: ColorsApp.titleDrawer,
                          // fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                    ],
                  ),
                )
              : Column(
                  children: const [
                    DontDataWidget(),
                    SizedBox(
                      height: 10,
                    ),
                  ],
                ),
        ),
      );
      if (!all) {
        items.add(GestureDetector(
          onTap: () {
            Get.find<DashboardController>().selectedIndex.value = 3;
          },
          child: Container(
            width: double.infinity,
            alignment: Alignment.center,
            padding: const EdgeInsets.all(10),
            margin: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              color: Get.theme.colorScheme.primary,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              "Ver todas las comunicaciones",
              style: TextStyle(
                color: Get.theme.colorScheme.surface,
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ));
      }
      return items;
    }

    if (!all) {
      // sub list limit 5
      mysComunications = mysComunications.sublist(
          0, mysComunications.length > 5 ? 5 : mysComunications.length);
    }

    var now = DateTime.now();
    for (var item in mysComunications) {
      var thisDate = item.comunicado.split(".")[0].toLowerCase();
      var tiempo = getTiempo(
          item.fechaComunicacion != null
              ? item.fechaComunicacion!
              : item.comunicado2!,
          now);
      if (fecha != thisDate) {
        items.add(Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              item.fechaComunicacion != null
                  ? item.fechaComunicacion!.day == DateTime.now().day &&
                          item.fechaComunicacion!.month == DateTime.now().month
                      ? "Hoy"
                      // : '${item.fechaComunicacion!.day} '
                      : "${tiempo["strTime"].split(" ")[1]} ${tiempo["time"]} ${timeValues[tiempo["type"]]!.substring(0, timeValues[tiempo["type"]]!.length - ((tiempo["time"]) == 1 ?  tiempo["type"]==time.months?2: 1 : 0))}"
                  : item.comunicado2!.day == DateTime.now().day &&
                          item.comunicado2!.month == DateTime.now().month
                      ? "Hoy"
                      // : '${item.comunicado2!.day}'
                      : "${tiempo["strTime"].split(" ")[1]} ${tiempo["time"]} ${timeValues[tiempo["type"]]!.substring(0, timeValues[tiempo["type"]]!.length - ((tiempo["time"]) == 1 ?  tiempo["type"]==time.months?2: 1 : 0))}",
              style: TextStyle(
                  color: Get.theme.colorScheme.primary,
                  fontSize: Get.size.width > 360 ? 16 : 14,
                  fontWeight: FontWeight.w700),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: Text(
                // month to string
                // "${mapMonths[item.fechaComunicacion?.month ?? item.comunicado2!.month]!.toUpperCase()} ${item.fechaComunicacion?.year ?? item.comunicado2!.year}",
                item.comunicado.split(",")[0],
                style: TextStyle(
                  color: Color(0xff969696),
                  fontSize: Get.size.width > 360 ? 16 : 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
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
        child: ComunicationWidget(
          comunication: item,
        ),
      ));
    }

    if (!all && hc.dontReadComunications.length > 5) {
      items.add(GestureDetector(
        onTap: () {
          Get.find<DashboardController>().selectedIndex.value = 3;
        },
        child: Container(
          width: double.infinity,
          alignment: Alignment.center,
          padding: const EdgeInsets.all(10),
          margin: const EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(
            color: Get.theme.colorScheme.primary,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            "Ver todas las comunicaciones",
            style: TextStyle(
              color: Get.theme.colorScheme.onPrimary,
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ));
    }

    return items;
  }
}
