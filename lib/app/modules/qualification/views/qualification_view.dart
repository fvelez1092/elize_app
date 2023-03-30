import 'package:elize_app/app/data/global_memory.dart';
import 'package:elize_app/app/modules/qualification/widgets/table_stiky_widget.dart';
import 'package:elize_app/app/modules/widgets/body_widget.dart';
import 'package:elize_app/app/modules/widgets/container_section_widget.dart';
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
      onRefresh: controller.fetchQualities,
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
                                  itemSelected:
                                      controller.parcialeSelected.value),
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            Expanded(
                              // width: 120,
                              child: DropDownButtonWidget(
                                  list: controller.modes,
                                  itemSelected: controller.modeSelected.value),
                            ),
                          ],
                        ),
                      ),

                      // widget(child: _table())
                      SizedBox(
                        width: 400,
                        height: 400,
                        child: TableStikyWidget(data: controller.tableData),
                      )
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  Widget _table() {
    return ListView(
      children: [
        Row(
          children: [
            _buildFixedCell(controller.tableData[0][0]),
            Expanded(
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: controller.tableData[0].length - 1,
                itemBuilder: (BuildContext context, int index) {
                  return _buildHeaderCell(controller.tableData[0][index + 1]);
                },
              ),
            ),
          ],
        ),
        Expanded(
          child: ListView.builder(
            itemCount: controller.tableData.length - 1,
            itemBuilder: (BuildContext context, int rowIndex) {
              return Row(
                children: [
                  _buildFixedCell(controller.tableData[rowIndex + 1][0]),
                  Expanded(
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: controller.tableData[rowIndex + 1].length - 1,
                      itemBuilder: (BuildContext context, int colIndex) {
                        return _buildCell(
                            controller.tableData[rowIndex + 1][colIndex + 1]);
                      },
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildFixedCell(String text) {
    return Container(
      width: 100,
      padding: const EdgeInsets.all(8),
      color: Colors.grey[300],
      child: Text(
        text,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildHeaderCell(String text) {
    return Container(
      width: 100,
      padding: const EdgeInsets.all(8),
      color: Colors.grey[300],
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildCell(String text) {
    return Container(
      width: 100,
      height: 50,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        border: Border.all(
          color: Colors.grey[300]!,
        ),
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
      ),
    );
  }
}
