import 'package:elize/app/data/models/student/comunication/student_comunications_response_model.dart';
import 'package:elize/app/helpers/format_helper.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/dont_data_widget.dart';
import 'package:elize/app/modules/widgets/search_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';

import 'student_comunication_widget.dart';
import '../controllers/student_comunications_controller.dart';

class ListComunicationsWidget extends StatelessWidget {
  ListComunicationsWidget({
    super.key,
    required this.list,
    required this.isLoading,
    required this.onRefresh,
    required this.onSearchChanged,
    required this.clearSearch,
    required this.searchcontroller,
    this.scrollController,
    required this.urlSvgDontData,
    required this.titledontData,
    required this.subtitleDontData,
  });

  final List<StudentComunication> list;
  final RxBool isLoading;
  final Function({bool isFirst}) onRefresh;
  final VoidCallback onSearchChanged;
  final VoidCallback clearSearch;
  final TextEditingController searchcontroller;
  final ScrollController? scrollController;
  final String urlSvgDontData;
  final String titledontData;
  final String subtitleDontData;
  final controller = Get.find<StudentComunicationsController>();

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    DateTime? datePaint;
    return RefreshIndicator(
      onRefresh: () async {
        await onRefresh(isFirst: true);
      },
      child: Column(
        children: [
          // Otros elementos arriba
          SearchWidget(
            controller: searchcontroller,
            onSearchChanged: onSearchChanged,
            clearSearch: clearSearch,
            isSearching: isLoading,
          ),
          SizedBox(
            height: Get.height < 750 ? 7 : 10,
          ), // Espacio para elementos superiores

          Expanded(
            child: Obx(() {
              // Si está cargando, mostrar skeletons
              if (isLoading.value) {
                return ListView.builder(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: EdgeInsets.zero,
                  itemCount: list.isEmpty ? 6 : list.length,
                  itemBuilder: (context, index) {
                    // Si hay elementos en la lista, mostrar skeleton de cada uno
                    if (index < list.length) {
                      return _SkeletonComunicationItem(
                        showDateHeader: index == 0,
                      );
                    }
                    // Items extra cuando lista vacía
                    return _SkeletonComunicationItem(
                      showDateHeader: index == 0,
                    );
                  },
                );
              }

              // Si no está cargando y lista vacía, mostrar mensaje sin datos
              if (list.isEmpty) {
                return SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: DontDataWidget(
                    svgDir: urlSvgDontData,
                    textTitle: titledontData,
                    textSubtitle: subtitleDontData,
                  ),
                );
              }

              // Lista con datos y no cargando
              return ListView.builder(
                padding: const EdgeInsets.all(0),
                controller: scrollController,
                physics: const AlwaysScrollableScrollPhysics(),
                itemCount: list.length,
                itemBuilder: (context, index) {
                  var now = DateTime.now();
                  bool paint = true;
                  var tiempo = FormatHelper.calculateTimeDistance(
                    list[index].fechaComunicacion ?? now,
                    now,
                  );
                  // datePaint = list[index].fechaComunicacion;
                  if (FormatHelper.isSameDay(
                    datePaint,
                    list[index].fechaComunicacion!,
                  )) {
                    paint = false;
                  } else {
                    datePaint = list[index].fechaComunicacion;
                  }
                  // else {
                  //   datePaint = null;
                  // }
                  return paint
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  datePaint!.day == DateTime.now().day &&
                                          datePaint!.month ==
                                              DateTime.now().month
                                      ? "Hoy"
                                      // : '${item.comunicado2!.day}'
                                      : "${tiempo["timeText"].split(" ")[1].toString().capitalize} ${tiempo["amount"]} ${FormatHelper.timeUnitLabels[tiempo["unit"]]!.substring(0, FormatHelper.timeUnitLabels[tiempo["unit"]]!.length - ((tiempo["amount"]) == 1 ? tiempo["unit"] == TimeUnit.months ? 2 : 1 : 0))}", 
                                  style: TextStyle(
                                    color: Get.theme.colorScheme.primary,
                                    fontSize: Get.height < 700
                                        ? 13
                                        : Get.height < 750
                                            ? 14
                                            : 16,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 5,
                                  ),
                                  child: Text(
                                    // month to string
                                    // "${mapMonths[item.fechaComunicacion?.month ?? item.comunicado2!.month]!.toUpperCase()} ${item.fechaComunicacion?.year ?? item.comunicado2!.year}",
                                    "${datePaint!.day} ${mapMonths[datePaint!.month]!.substring(0, 3)} ${datePaint!.year}",
                                    style: TextStyle(
                                      color: const Color(0xff969696),
                                      fontSize: Get.height < 700
                                          ? 13
                                          : Get.height < 750
                                              ? 14
                                              : 16,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: Get.height < 750 ? 7 : 10),
                            GestureDetector(
                              onTap: () {
                                controller.onTapComunication(
                                  comunication: list[index],
                                );
                              },
                              child: StudentComunicationWidget(
                                comunication: list[index],
                              ),
                            ),
                          ],
                        )
                      : GestureDetector(
                          onTap: () {
                            controller.onTapComunication(
                              comunication: list[index],
                            );
                          },
                          child: StudentComunicationWidget(
                            comunication: list[index],
                          ),
                        );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}

/// Skeleton para item de comunicación de estudiante
class _SkeletonComunicationItem extends StatelessWidget {
  final bool showDateHeader;

  const _SkeletonComunicationItem({
    required this.showDateHeader,
  });

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header de fecha si corresponde
        if (showDateHeader) ...[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Skeletonizer(
                enabled: true,
                child: Container(
                  height: Get.height < 700
                      ? 13
                      : Get.height < 750
                          ? 14
                          : 16,
                  width: 80,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
              Skeletonizer(
                enabled: true,
                child: Container(
                  height: Get.height < 700
                      ? 13
                      : Get.height < 750
                          ? 14
                          : 16,
                  width: 90,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: Get.height < 750 ? 7 : 10),
        ],

        // Item skeleton con estructura de StudentComunicationWidget
        Container(
          padding: const EdgeInsets.all(15),
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Get.theme.colorScheme.surface,
          ),
          child: Skeletonizer(
            enabled: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Tipo comunicación
                Container(
                  height: Get.height < 700
                      ? 11
                      : Get.height < 750
                          ? 12
                          : 14,
                  width: 120,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                SizedBox(
                    height: Get.height < 700
                        ? 4
                        : Get.height < 750
                            ? 5
                            : 7),

                // Asunto (2 líneas)
                Container(
                  height: Get.height < 700
                      ? 9
                      : Get.height < 750
                          ? 10
                          : 12,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                const SizedBox(height: 4),
                Container(
                  height: Get.height < 700
                      ? 9
                      : Get.height < 750
                          ? 10
                          : 12,
                  width: Get.width * 0.6,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                SizedBox(
                    height: Get.height < 700
                        ? 4
                        : Get.height < 750
                            ? 5
                            : 7),

                // Fecha e iconos
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: Get.height < 700
                            ? 9
                            : Get.height < 750
                                ? 10
                                : 12,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      height: Get.height < 700
                          ? 13
                          : Get.height < 750
                              ? 15
                              : 18,
                      width: Get.height < 700
                          ? 13
                          : Get.height < 750
                              ? 15
                              : 18,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
