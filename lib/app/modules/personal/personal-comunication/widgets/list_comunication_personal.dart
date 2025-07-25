import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/helper.dart';
import 'package:elize/app/data/models/personal/comunication/personal_comunication_response_model.dart';
import 'package:elize/app/modules/personal/personal-comunication/widgets/personal_comunication_card_widget.dart';
import 'package:elize/app/modules/representative/home/widgets/card_generic_widget.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/dont_data_widget.dart';
import 'package:elize/app/modules/widgets/item_splash_widget.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';
import 'package:skeletonizer/skeletonizer.dart';

Logger _logger = Logger();

class ListComunicationPersonal extends StatelessWidget {
  final RxList<PersonalComunication> comunications;
  final ScrollController sc;
  final RxBool isLoading; // añadida recien
  final bool isPerso;
  final bool loading;
  final Function({bool isFirst}) onRefresh;
  bool get notDatta => !loading && comunications.isEmpty;

  const ListComunicationPersonal({
    super.key,
    required this.sc,
    required this.isPerso,
    required this.loading,
    required this.comunications,
    required this.isLoading,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {

    return Obx(() => ListView.builder(
      controller: sc,
      key: PageStorageKey<String>(isPerso ? 'key1' : 'key2'),
      physics: const AlwaysScrollableScrollPhysics(),
      itemCount: notDatta
          ? 1
          : comunications.isEmpty
              ? 5
              :
              // si estoy en la segunda pagina quiero pintar normal los items y pintar 5 extras cargando
              loading
                  ? comunications.length + 5
                  : comunications.length,
      itemBuilder: (BuildContext context, int index) {
        var imLoading = index < comunications.length ? false : true;
        var haveCom = comunications.isEmpty || index >= comunications.length
            ? null
            : comunications[index];

        return notDatta
            ? const DontDataWidget(
                svgDir: "assets/svgs/si-comunication.svg",
                textTitle: "Sin comunicaciones",
                textSubtitle:
                    "Aún no tienes comunicaciones enviadas o por leer.",
              )
            : Container(
                margin: EdgeInsets.only(bottom: GlobalMemory.to.padding.left),
                child: wratWithDate(
                  date: haveCom?.fechaCreacion,
                  child: Skeletonizer(
                    enabled:
                        // if existe el indice en el array
                        imLoading,
                    child: haveCom != null && haveCom.idEncabezado == null
                        ? Text("No hay más comunicaciones",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                color: Get.theme.colorScheme.onPrimary,
                                fontSize: Get.height < 750 ? 13 : 15,
                                fontWeight: FontWeight.w700))
                        : ItemSplashWidget(
                            onTap: () {
                              // if (!isPerso && !((haveCom!.programado ?? false) || (haveCom.borrador ?? false))) {
                              //   Get.toNamed(Routes.PERSONAL_COMUNICATION_DETAIL, arguments: haveCom);
                              //   return;
                              // }
                              // modalBottomActionsComunication(context, comunication: haveCom!, isPersonal: isPerso);
                              
                              _logger.w("isPerso: $isPerso");
                              Get.toNamed(Routes.personalComunicationDetail,
                                  arguments: {
                                    "comunication": haveCom!,
                                    "isPersonal": isPerso
                                  });
                            },
                            decoration: BoxDecoration(
                              color: Colors.transparent,
                              borderRadius: BorderRadius.circular(borderRadius),
                            ),
                            child: CardGenericWidget(
                              isExpanded: true,
                              child: ComunicationCardWidget(com: haveCom),
                            ),
                          ),
                  ),
                  previewDate: index == 0 || index >= comunications.length
                      ? null
                      : comunications[index - 1].fechaCreacion,
                ),
              );
      },
    ));
  }

  Widget wratWithDate(
      {required DateTime? date, required Widget child, DateTime? previewDate}) {
    var paintNewDate = false;
    if (date != null && !isSameDay(previewDate, date)) {
      paintNewDate = true;
    }
    var now = DateTime.now();
    var tiempo = getTiempo(date ?? now, now);
    if (paintNewDate) {
      previewDate = date;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "${tiempo["strTime"].split(" ")[1].toString().capitalize} ${tiempo["time"]} ${timeValues[tiempo["type"]]!.substring(0, timeValues[tiempo["type"]]!.length - ((tiempo["time"]) == 1 ? tiempo["type"] == MyTime.months ? 2 : 1 : 0))}",
                style: TextStyle(
                    color: Get.theme.colorScheme.primary,
                    fontSize: Get.height < 700
                        ? 12
                        : Get.height < 750
                            ? 14
                            : 16,
                    fontWeight: FontWeight.w700),
              ),
              Text(
                // month to string
                // "${mapMonths[item.fechaComunicacion?.month ?? item.comunicado2!.month]!.toUpperCase()} ${item.fechaComunicacion?.year ?? item.comunicado2!.year}",
                "${date!.day} ${mapMonths[date.month]!.substring(0, 3)} ${date.year}",
                style: TextStyle(
                  color: const Color(0xff969696),
                  fontSize: Get.height < 700
                      ? 12
                      : Get.height < 750
                          ? 14
                          : 16,
                  fontWeight: FontWeight.w700,
                ),
              )
            ],
          ),
          SizedBox(height: GlobalMemory.to.padding.left),
          child,
        ],
      );
    } else {
      return child;
    }
  }
}
