import 'package:elize/app/data/models/personal/personal_resource_response_model.dart';
import 'package:elize/app/modules/widgets/card_generic_widget.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:skeletonizer/skeletonizer.dart';
// import 'package:skeletons/skeletons.dart';

class ResourceCardWidget extends StatelessWidget {
  const ResourceCardWidget(
      {super.key,
      required this.resoure,
      required this.isLoading,
      this.selected = false});
  final PersonalResource? resoure;
  final RxBool isLoading;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: selected ? Get.theme.colorScheme.primary : Colors.transparent,
          width: selected ? 2 : 0,
        ),
        borderRadius: BorderRadius.circular(15),

        // selected ? Get.theme.colorScheme.primary : null,
      ),
      // color: selected ? Get.theme.colorScheme.primary : null,
      child: CardGenericWidget(
          isExpanded: true,
          margin: EdgeInsets.only(bottom: Get.height < 750 ? 7 : 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Skeletonizer(
                enabled: isLoading.value,
                // skeleton: Container(
                //   height: Get.height < 750 ? 12 : 14,
                //   decoration:
                //       BoxDecoration(color: Get.theme.colorScheme.inverseSurface, borderRadius: BorderRadius.circular(10)),
                // ),
                child: Text(
                  resoure?.nombre ?? "sin nombre",
                  style: TextStyle(
                      fontSize: Get.height < 750 ? 12 : 14,
                      fontWeight: FontWeight.w700,
                      color: Get.theme.colorScheme.onPrimary),
                  maxLines: 1,
                  overflow: TextOverflow.fade,
                  softWrap: false,
                  textAlign: TextAlign.start,
                ),
              ),
              SizedBox(
                height: Get.height < 750 ? 7 : 10,
              ),
              Skeletonizer(
                enabled: isLoading.value,
                // skeleton: Container(
                //   width: Get.width * 0.6,
                //   height: Get.height < 750 ? 12 : 14,
                //   decoration:
                //       BoxDecoration(color: Get.theme.colorScheme.inverseSurface, borderRadius: BorderRadius.circular(10)),
                // ),
                child: Text(
                  "${resoure?.archivos?.length.toString() ?? "sin"} ${resoure?.archivos?.length == 1 ? "archivo" : "archivos"} ",
                  // "este es un nombre de tarea demasiado largo para que se pueda ver en la pantalla",
                  style: TextStyle(
                      fontSize: Get.height < 750 ? 12 : 14,
                      fontWeight: FontWeight.w400,
                      color: Get.theme.colorScheme.primaryContainer),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              SizedBox(
                height: Get.height < 750 ? 7 : 10,
              ),
              if (isLoading.value) ...[
                Skeletonizer(
                    enabled: isLoading.value,
                    // skeleton: Container(
                    //   width: Get.width,
                    //   height: Get.height < 750 ? 12 : 14,
                    //   decoration: BoxDecoration(
                    //       color: Get.theme.colorScheme.inverseSurface, borderRadius: BorderRadius.circular(10)),
                    // ),
                    child: Container(
                      width: Get.width,
                      height: Get.height < 750 ? 12 : 14,
                      decoration: BoxDecoration(
                          color: Get.theme.colorScheme.inverseSurface,
                          borderRadius: BorderRadius.circular(10)),
                    )),
              ],
              if (resoure?.fechaCreacion != null) ...[
                Text(
                  // "$strTime ${timeActivitie}  $tipoTiempo",
                  "Creado el ${mapDays[resoure?.fechaCreacion!.weekday]!.toLowerCase()} ${resoure?.fechaCreacion!.day} de ${mapMonths[resoure?.fechaCreacion!.month]} del ${resoure?.fechaCreacion!.year}, ${resoure != null ? DateFormat("HH:mm:ss ").format(resoure!.fechaCreacion!) : ""}",

                  style: TextStyle(
                      fontSize: Get.height < 750 ? 10 : 12,
                      fontWeight: FontWeight.normal,
                      // italics
                      fontStyle: FontStyle.normal,
                      color: Get.theme.colorScheme.onSecondary),
                ),
              ],
            ],
          )),
    );
  }
}
