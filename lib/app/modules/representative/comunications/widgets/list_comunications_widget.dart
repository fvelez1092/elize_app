import 'package:elize/app/data/models/representative/comunication/representative_comunication_response_model.dart';
import 'package:elize/app/helpers/format_helper.dart';
import 'package:elize/app/modules/representative/comunications/controllers/comunications_controller.dart';
import 'package:elize/app/modules/representative/comunications/widgets/comunication_widget.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/dont_data_widget.dart';
import 'package:elize/app/modules/widgets/search_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ListComunicationsWidget extends StatelessWidget {
  final RxList<Comunication> list;
  final ScrollController? scrollController;
  final RxBool isLoading;
  final Function({bool isFirst}) onRefresh;
  final VoidCallback onSearchChanged;
  final VoidCallback clearSearch;
  final TextEditingController searchcontroller;
  final String urlSvgDontData;
  final String titledontData;
  final String subtitleDontData;

  const ListComunicationsWidget({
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

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    final controller = Get.find<ComunicationsController>();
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
            isSearching: Get.find<ComunicationsController>().isSearching,
          ),
          SizedBox(
            height: Get.height < 750 ? 7 : 10,
          ), // Espacio para elementos superiores

          Expanded(
            child: Obx(
              () => list.isEmpty && !isLoading.value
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
                  : ListView.builder(
                      padding: const EdgeInsets.all(0),
                      controller: scrollController,
                      // shrinkWrap: true,
                      physics: const AlwaysScrollableScrollPhysics(),
                      itemCount: list.isEmpty && isLoading.value
                          ? 5 // Mostrar 5 elementos skeleton cuando está cargando inicial
                          : isLoading.value && list.isNotEmpty
                              ? list.length +
                                  3 // Mostrar 3 elementos skeleton adicionales cuando carga más
                              : list.length,
                      itemBuilder: (context, index) {
                        // Determinar si este elemento es un skeleton
                        bool isSkeletonItem = list.isEmpty
                            ? true // Todos los elementos son skeleton si no hay datos
                            : index >=
                                list.length; // Solo los elementos adicionales son skeleton

                        // Si es skeleton, crear un elemento mock para el Skeletonizer
                        Comunication displayItem = isSkeletonItem
                            ? Comunication(
                                id: 0,
                                asunto: "Título de comunicación de prueba",
                                detalle:
                                    "Este es un contenido de prueba para mostrar el efecto skeleton loading.",
                                fechaComunicacion: DateTime.now(),
                                tipo: "Comunicado",
                                emisor: "Emisor de prueba",
                                visto: false,
                              )
                            : list[index];

                        var now = DateTime.now();
                        bool paint = true;
                        var tiempo = FormatHelper.calculateTimeDistance(
                            displayItem.fechaComunicacion ?? now, now);

                        // Solo calcular datePaint para elementos reales
                        if (!isSkeletonItem) {
                          if (FormatHelper.isSameDay(
                              datePaint, displayItem.fechaComunicacion!)) {
                            paint = false;
                          } else {
                            datePaint = displayItem.fechaComunicacion;
                          }
                        }

                        Widget comunicationWidget = GestureDetector(
                          onTap: isSkeletonItem
                              ? null
                              : () {
                                  controller.onTapComunication(
                                    comunication: displayItem,
                                  );
                                },
                          child: Skeletonizer(
                            enabled: isSkeletonItem,
                            child: ComunicationWidget(
                              comunication: displayItem,
                            ),
                          ),
                        );

                        return paint && !isSkeletonItem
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
                                            : "${tiempo["timeText"].split(" ")[1].toString().capitalize} ${tiempo["amount"]} ${FormatHelper.timeUnitLabels[tiempo["unit"]]!.substring(0, FormatHelper.timeUnitLabels[tiempo["unit"]]!.length - ((tiempo["amount"]) == 1 ? tiempo["unit"] == TimeUnit.months ? 2 : 1 : 0))}", 
                                        style: TextStyle(
                                            color:
                                                Get.theme.colorScheme.primary,
                                            fontSize: Get.height < 700
                                                ? 13
                                                : Get.height < 750
                                                    ? 14
                                                    : 16,
                                            fontWeight: FontWeight.w700),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 5),
                                        child: Text(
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
                                  SizedBox(
                                    height: Get.height < 750 ? 7 : 10,
                                  ),
                                  comunicationWidget,
                                ],
                              )
                            : comunicationWidget;
                      },
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
