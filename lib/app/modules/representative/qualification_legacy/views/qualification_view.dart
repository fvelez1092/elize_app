import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/representative/collecting/widgets/select_tab_widget.dart';
import 'package:elize/app/modules/representative/qualification/widgets/dont_cant_see_notes_widget.dart';
import 'package:elize/app/modules/representative/qualification/widgets/drop_down_button_widget.dart';
import 'package:elize/app/modules/representative/qualification/widgets/graphic_widget2.dart';
import 'package:elize/app/modules/representative/qualification/widgets/table_stiky_widget.dart';
import 'package:elize/app/modules/representative/qualification/widgets/total_widget.dart';
import 'package:elize/app/modules/widgets/container_section_widget.dart';
import 'package:elize/app/modules/widgets/dont_data_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';
// import 'package:skeletons/skeletons.dart';

import '../controllers/qualification_controller.dart';

class QualificationView extends GetView<QualificationController> {
  const QualificationView({super.key});

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return Column(
      children: [
        Padding(
          padding: GlobalMemory.to.padding,
          child: SelectTabWidget(
            isFirstActivate: controller.isDetail,
            items: const [
              "Detallado",
              "Gráfico",
            ],
            icons: const [
              Icons.list_alt_outlined,
              Icons.bar_chart,
            ],
          ),
        ),
        SizedBox(
          height: Get.height < 750 ? 7 : 10,
        ),

        // Obx(
        //   () =>
        Expanded(
          child: RefreshIndicator(
            onRefresh: controller.fetchPartials,
            child: SizedBox(
              height: double.infinity,
              child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: Obx(
                    () => !controller.verNotas.value
                        ? const DontCantSeeNotesWidget()
                        : ContainerSectionWidget(
                            margin: GlobalMemory.to.padding,
                            padding: EdgeInsets.zero,
                            children: widgets(),
                          ),
                  )),
            ),
          ),
        ),
        // ),
        Obx(
          () => !controller.verNotas.value
              ? const SizedBox.shrink()
              : DropDownButtonWidget(
                  list: controller.partials,
                  itemSelected: controller.idPartialSelected.value,
                  onChanged: (value) => controller.onchangePartial(value)),
        )
      ],
    );
  }

  List<Widget> widgets() => [
        Padding(
          padding: EdgeInsets.only(
              right: 20, left: 20, top: Get.height < 750 ? 17 : 20),
          child: Column(
            children: [
              Obx(
                () => TotalWidget(
                  textMessage1: "Promedio general",
                  textTotal: controller.notes?.promedioGeneral.description,
                  total: controller.notes?.promedioGeneral.promedio,
                  isLoading:
                      controller.isLoading.value || controller.isLoadingN.value,
                ),
              ),
              SizedBox(
                height: Get.height < 750 ? 7 : 10,
              ),
              if (controller.notes?.comportamiento.promedio != null) ...[
                Obx(
                  () => TotalWidget(
                    textMessage1: "Comportamiento",
                    textTotal: controller.notes?.comportamiento.description,
                    // total: controller.comportamiento.value,
                    total: controller.notes?.comportamiento.promedio,
                    isLoading: controller.isLoading.value ||
                        controller.isLoadingN.value,
                  ),
                ),
              ],

              SizedBox(
                // color: Colors.red,
                height: Get.height < 750 ? 17 : 20,
              ),

              // Container(
              //   color: Colors.red,
              //   height: 10,
              // ),
            ],
          ),
        ),
        Divider(
          height: 2,
          thickness: 2,
          color: Get.theme.colorScheme.inverseSurface,
        ),
        SizedBox(
          // color: Colors.red,
          height: Get.height < 750 ? 7 : 10,
        ),
        Obx(
          () => controller.isLoading.value ||
                  controller.isLoadingN.value &&
                      controller.idPartialSelected.value != "-1"
              ?
              // SkeletonParagraph(
              //     style: const SkeletonParagraphStyle(lines: 4),
              //   )
              Column(
                  children: List.generate(
                      4,
                      (index) => Skeletonizer(
                            enabled: true,
                            child: Container(
                              width: double.infinity,
                              height: 16, // Ajusta según el tamaño del texto
                              margin: const EdgeInsets.symmetric(vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors
                                    .grey[300], // Simula el efecto de carga
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                          )),
                )
              : controller.notes == null ||
                      controller.notes!.clases.detallado.notas.isEmpty ||
                      controller.notes!.clases.grafico.alias.isEmpty
                  ? const Center(
                      child: DontDataWidget(
                      svgDir: 'assets/svgs/check 1.svg',
                      textTitle: "Sin Calificaciones",
                      textSubtitle: "¡Aún no hay calificaciones asentadas!",
                      // height: Get.height < 750 ? 70 : 80,
                      // width: Get.height < 750 ? 70 : 80,
                    ))
                  : Obx(
                      () => controller.isDetail.value != 1
                          ? Container(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 20),
                              // color: Colors.red,
                              height: controller.notes!.clases.detallado.notas
                                          .length ==
                                      1
                                  ? 75
                                  : (controller.notes!.clases.detallado.notas
                                              .length *
                                          40.toDouble()) +
                                      40,
                              child: TableStikyWidget(
                                mydata: controller.notes!.clases.detallado,
                                // filas: const [],
                              ),
                            )
                          : graphic(),
                    ),
        ),
        const SizedBox(
          height: 20,
        ),
      ];

  SizedBox graphic() {
    return SizedBox(
      // width: double.infinity,
      height: controller.notes!.clases.grafico.alias.length * 75.toDouble(),
      // color: Colors.red.shade100,
      // child: GraphicWidget(
      //     data: controller.notes!.clases.grafico),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 18.5, right: 18.5),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [0, 2, 4, 6, 8, 10]
                  .map((e) => VerticalDivider(
                        width: 0.2,
                        thickness: 0.2,
                        endIndent: 25,
                        indent: 5,
                        color: Get.theme.colorScheme.primaryContainer,
                      ))
                  .toList(),
            ),
          ),
          GraphicWidget2(data: controller.notes!.clases.grafico)
        ],
      ),
    );
  }
}
