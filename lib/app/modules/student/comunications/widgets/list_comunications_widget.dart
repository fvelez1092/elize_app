import 'package:elize/app/helper.dart';
import 'package:elize/app/data/models/student/comunications/student_comunications_response_model.dart';
import 'package:elize/app/modules/student/comunications/controllers/student_comunications_controller.dart';

import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/dont_data_widget.dart';
import 'package:elize/app/modules/widgets/search_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../widgets/comunication_widget.dart';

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
            child: list.isEmpty
                ? SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    child: DontDataWidget(
                      svgDir: urlSvgDontData,
                      textTitle: titledontData,
                      textSubtitle: subtitleDontData,
                      // height: Get.height < 750 ? 100 : 80,
                      // width: Get.height < 750 ? 70 : 80,
                    ),
                  )
                : Obx(
                    () => ListView.builder(
                      padding: const EdgeInsets.all(0),
                      controller: scrollController,
                      // shrinkWrap: true,
                      physics: const AlwaysScrollableScrollPhysics(),
                      itemCount: isLoading.value && list.isNotEmpty
                          ? list.length + 1
                          : list.length,
                      itemBuilder: (context, index) {
                        if (isLoading.value &&
                            index == list.length &&
                            list.isNotEmpty) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }
                        var now = DateTime.now();
                        bool paint = true;
                        var tiempo = getTiempo(
                          list[index].fechaComunicacion ?? now,
                          now,
                        );
                        // datePaint = list[index].fechaComunicacion;
                        if (isSameDay(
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
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Text(
                                        datePaint!.day == DateTime.now().day &&
                                                datePaint!.month ==
                                                    DateTime.now().month
                                            ? "Hoy"
                                            // : '${item.comunicado2!.day}'
                                            : "${tiempo["strTime"].split(" ")[1].toString().capitalize} ${tiempo["time"]} ${timeValues[tiempo["type"]]!.substring(0, timeValues[tiempo["type"]]!.length - ((tiempo["time"]) == 1
                                                      ? tiempo["type"] == MyTime.months
                                                            ? 2
                                                            : 1
                                                      : 0))}",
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
                                    child: ComunicationWidget(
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
                                child: ComunicationWidget(
                                  comunication: list[index],
                                ),
                              );
                      },
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
