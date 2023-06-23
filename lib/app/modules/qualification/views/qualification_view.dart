import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/collecting/widgets/select_tab_widget.dart';
import 'package:elize/app/modules/qualification/widgets/graphic_widget.dart';
import 'package:elize/app/modules/qualification/widgets/table_stiky_widget.dart';
import 'package:elize/app/modules/qualification/widgets/total_widget.dart';
import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/container_section_widget.dart';
import 'package:elize/app/modules/widgets/dont_data_widget.dart';
import 'package:elize/app/modules/widgets/drop_down_button_widget.dart';
// import 'package:elize/app/modules/widgets/refresh_widget.dart';
import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/qualification_controller.dart';

class QualificationView extends GetView<QualificationController> {
  const QualificationView({super.key});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      // controller: controller.refreshController,
      onRefresh: controller.fetchPartials,
      child: SizedBox(
        // color: Colors.red,
        height: double.infinity,
        child: BodyWidget(
          children: [
            SelectTabWidget(
              isFirstActivate: controller.isDetail,
              items: const [
                "Detallado",
                "Gráfico",
              ],
            ),
            SizedBox(
              height: GlobalMemory.to.height < 750 ? 7 : 10,
            ),
            Obx(
              () => ContainerSectionWidget(
                children: widgets(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> widgets() => [
        // const MyTitleBarWidget(
        //   title: "Calificaciones",
        //   // height: 30,
        // ),
        // const SizedBox(
        //   height: 15,
        // ),
        // const Text(
        //   "Seleccionar filtro:",
        //   style: TextStyle(
        //       fontSize: 14,
        //       fontWeight: FontWeight.w800,
        //       color: ColorsApp.textAppBarSection),
        // ),
        // const SizedBox(
        //   height: 15,
        // ),
        // Container(
        //   padding: const EdgeInsets.symmetric(horizontal: 20),
        //   child: Row(
        //     // mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //     children: [
        //       Expanded(
        //         // width: 120,
        //         child: DropDownButtonWidget(
        //             list: controller.partials,
        //             itemSelected: controller.idPartialSelected.value,
        //             onChanged: (value) => controller.onchangePartial(value)),
        //       ),
        //       const SizedBox(
        //         width: 10,
        //       ),
        //       Expanded(
        //         // width: 120,
        //         child: DropDownButtonWidget(
        //             list: controller.modes,
        //             itemSelected: controller.modeSelected.value,
        //             onChanged: (value) => controller.onchangeMode(value)),
        //       ),
        //     ],
        //   ),
        // ),
        const TotalWidget(
            textMessage1: "Promedio general",
            textMessage2: "Alcanza los aprendizajes requeridos",
            total: 8.5),
        const SizedBox(
          height: 10,
        ),
        const TotalWidget(
            textMessage1: "Promedio general",
            textMessage2: "Alcanza los aprendizajes requeridos",
            total: 6.5),
        const SizedBox(
          height: 10,
        ),

        Container(
          // color: Colors.red.shade100,
          height: (controller.notes?.clases.detallado.notas.length ?? 5) * 62,
          width: double.infinity,
          child: controller.isLoadingN.value &&
                  controller.idPartialSelected.value != "-1"
              ? const Center(child: CircularProgressIndicator())
              : controller.notes == null ||
                      controller.notes!.clases.detallado.cabecera.isEmpty
                  ? const Center(
                      child: DontDataWidget(
                      svgDir: 'assets/svgs/check 1.svg',
                      textTitle: "Sin actividades pendientes",
                      textSubtitle:
                          "¡Genial!, no tienes actividades pendientes por hacer",
                      // height: GlobalMemory.to.height < 750 ? 70 : 80,
                      // width: GlobalMemory.to.height < 750 ? 70 : 80,
                    ))
                  : Obx(
                      () => controller.isDetail.value != 1
                          ? TableStikyWidget(
                              mydata: controller.notes!.clases.detallado,
                              // filas: const [],
                            )
                          : Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: GraphicWidget(
                                  data: controller.notes!.clases.grafico),
                            ),
                    ),
        ),
      ];
}
