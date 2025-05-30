import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/representative/justification_response_model.dart';
import 'package:elize/app/modules/representative/class-activity-detail/widgets/shade_container_widget.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/themes/dark_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:skeletonizer/skeletonizer.dart';
// import 'package:skeletons/skeletons.dart';

class CardJustificationWidget extends StatelessWidget {
  const CardJustificationWidget({
    super.key,
    required this.justification,
    this.loafing = true,
  });
  final Justification? justification;
  final bool loafing;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Get.theme.colorScheme.surface,
      ),
      padding: EdgeInsets.symmetric(horizontal: GlobalMemory.to.padding.left, vertical: 10),
      width: Get.width,
      margin: const EdgeInsets.only(bottom: 10),
      child: Skeletonizer(
        enabled: loafing,
        // skeleton: _skeleton(),
        child:

            // justification == null
            //     ? const SizedBox.shrink()
            //     :
            loafing
                ? _skeleton()
                : SizedBox(
                    width: double.infinity,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(justification!.parcial,
                            style: TextStyle(
                                fontSize: Get.height < 700
                                    ? 9
                                    : Get.height < 750
                                        ? 11
                                        : 12,
                                fontWeight: FontWeight.w700,
                                color: Get.theme.colorScheme.onPrimary),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            softWrap: false),
                        SizedBox(
                          height: Get.height < 700
                              ? 5
                              : Get.height < 750
                                  ? 7
                                  : 10,
                        ),
                        Text(justification!.descripcion,
                            style: TextStyle(
                                fontSize: Get.height < 700
                                    ? 9
                                    : Get.height < 750
                                        ? 11
                                        : 12,
                                fontWeight: FontWeight.w400,
                                color: Get.theme.colorScheme.onPrimary),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            softWrap: false),
                        SizedBox(
                          height: Get.height < 700
                              ? 5
                              : Get.height < 750
                                  ? 7
                                  : 10,
                        ),
                        ShadeContainerWidget(
                          text: justification!.estadojustificacion,
                          style: TextStyle(
                            fontSize: Get.height < 700
                                ? 10
                                : Get.height < 750
                                    ? 12
                                    : 14,
                            fontWeight: FontWeight.w600,
                            color: justification!.idestadojustificacion == 2
                                ? ColorsApp.success
                                : justification!.idestadojustificacion == 3
                                    ? ColorsApp.red
                                    : Get.theme.colorScheme.onPrimary,
                          ),
                          borderRadios: BorderRadius.circular(100),
                        ),
                        SizedBox(
                          height: Get.height < 700
                              ? 5
                              : Get.height < 750
                                  ? 7
                                  : 10,
                        ),
                        Text(
                          // "$strTime ${timeActivitie}  $tipoTiempo",
                          "${mapDays[justification!.fechainicio.weekday]!} ${justification!.fechainicio.day} de ${mapMonths[justification!.fechainicio.month]} del ${justification!.fechainicio.year}, ${DateFormat("HH:mm:ss ").format(justification!.fechainicio)} ",

                          style: TextStyle(
                              fontSize: Get.height < 700
                                  ? 8
                                  : Get.height < 750
                                      ? 10
                                      : 12,
                              fontWeight: FontWeight.normal,
                              // italics
                              fontStyle: FontStyle.normal,
                              color: Get.theme.colorScheme.onSecondary),
                          overflow: TextOverflow.fade,
                          softWrap: false,
                          maxLines: 1,
                        ),
                      ],
                    ),
                  ),
      ),
    );
  }

  Column _skeleton() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Container(
          width: double.infinity,
          height: Get.height < 750 ? 22 : 25,
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(Radius.circular(borderRadius)),
            color: Get.theme.colorScheme.inverseSurface,
          ),
        ),
        SizedBox(
          height: Get.height < 750 ? 7 : 10,
        ),
        Container(
          width: 150,
          height: Get.height < 750 ? 10 : 15,
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(Radius.circular(borderRadius)),
            color: Get.theme.colorScheme.inverseSurface,
          ),
        ),
        SizedBox(
          height: Get.height < 750 ? 7 : 10,
        ),
        Container(
          width: 250,
          height: Get.height < 750 ? 10 : 15,
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(Radius.circular(borderRadius)),
            color: Get.theme.colorScheme.inverseSurface,
          ),
        ),
      ],
    );
  }
}
