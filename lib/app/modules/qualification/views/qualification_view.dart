import 'package:elize_app/app/data/global_memory.dart';
import 'package:elize_app/app/modules/qualification/widgets/graphic_widget.dart';
import 'package:elize_app/app/modules/qualification/widgets/table_stiky_widget.dart';
import 'package:elize_app/app/modules/widgets/body_widget.dart';
import 'package:elize_app/app/modules/widgets/container_section_widget.dart';
import 'package:elize_app/app/modules/widgets/dont_data_widget.dart';
import 'package:elize_app/app/modules/widgets/drop_down_button_widget.dart';
import 'package:elize_app/app/modules/widgets/my_title_bar_widget.dart';
import 'package:elize_app/app/modules/widgets/refresh_widget.dart';
import 'package:elize_app/app/themes/light_theme.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/qualification_controller.dart';

class QualificationView extends GetView<QualificationController> {
  const QualificationView({super.key});

  @override
  Widget build(BuildContext context) {
    return RefreshWidget(
      controller: controller.refreshController,
      onRefresh: controller.fetchPartials,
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
                    children: widgets(),
                  ),
          ),
        ],
      ),
    );
  }

  List<Widget> widgets() => [
        const MyTitleBarWidget(
          title: "Calificaciones",
          // height: 30,
        ),
        const SizedBox(
          height: 15,
        ),
        const Text(
          "Seleccionar filtro:",
          style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w800,
              color: ColorsApp.textAppBarSection),
        ),
        const SizedBox(
          height: 15,
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                // width: 120,
                child: DropDownButtonWidget(
                    list: controller.partials,
                    itemSelected: controller.idPartialSelected.value,
                    onChanged: (value) => controller.onchangePartial(value)),
              ),
              const SizedBox(
                width: 10,
              ),
              Expanded(
                // width: 120,
                child: DropDownButtonWidget(
                    list: controller.modes,
                    itemSelected: controller.modeSelected.value,
                    onChanged: (value) => controller.onchangeMode(value)),
              ),
            ],
          ),
        ),
        SizedBox(
          // color: Colors.red.shade100,
          height: 320,
          width: double.infinity,
          child: controller.isLoadingN.value &&
                  controller.idPartialSelected.value != "-1"
              ? const Center(child: CircularProgressIndicator())
              : controller.notes == null &&
                      controller.notes!.clases.detallado.cabecera.isEmpty
                  ? const Center(
                      child: DontDataWidget(),
                    )
                  : Obx(
                      () => controller.modeSelected.value == "1"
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
