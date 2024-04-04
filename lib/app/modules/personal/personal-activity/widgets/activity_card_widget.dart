import 'package:elize/app/data/models/personal/activity_response_model.dart';
import 'package:elize/app/modules/representative/home/widgets/card_generic_widget.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/container_tag_widget.dart';
import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:skeletons/skeletons.dart';

class ActivityCardWidget extends StatelessWidget {
  const ActivityCardWidget({super.key, required this.activity, required this.isLoading, this.selected = false});
  final Activity? activity;
  final RxBool isLoading;
  final bool selected;

  @override
  Widget build(BuildContext context) {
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
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Skeleton(
                    isLoading: isLoading.value,
                    skeleton: Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                          color:
                              // CONVERT '#696554' TO COLOR
                              Color(
                            int.parse(
                                  '696554',
                                  radix: 16,
                                ) +
                                0xFF000000,
                          ),
                          borderRadius: BorderRadius.circular(10)),
                    ),
                    child: Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                          color:
                              // CONVERT '#696554' TO COLOR
                              Color(
                            int.parse(
                                  activity?.color?.replaceAll('#', '') ?? '696554',
                                  radix: 16,
                                ) +
                                0xFF000000,
                          ),
                          borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                  SizedBox(
                    width: Get.height < 750 ? 7 : 10,
                  ),
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Skeleton(
                        isLoading: isLoading.value,
                        skeleton: Container(
                          height: Get.height < 750 ? 12 : 14,
                          decoration: BoxDecoration(
                              color: Get.theme.colorScheme.background, borderRadius: BorderRadius.circular(10)),
                        ),
                        child: Text(
                          activity?.parametroCalificacion ?? "sin parametro",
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
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: Get.height < 750 ? 7 : 10,
              ),
              Skeleton(
                isLoading: isLoading.value,
                skeleton: Container(
                  width: Get.width * 0.6,
                  height: Get.height < 750 ? 12 : 14,
                  decoration:
                      BoxDecoration(color: Get.theme.colorScheme.background, borderRadius: BorderRadius.circular(10)),
                ),
                child: Text(
                  activity?.nombre ?? "sin nombre",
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
              if (isLoading.value)
                Skeleton(
                    isLoading: isLoading.value,
                    skeleton: Container(
                      width: Get.width,
                      height: Get.height < 750 ? 12 : 14,
                      decoration: BoxDecoration(
                          color: Get.theme.colorScheme.background, borderRadius: BorderRadius.circular(10)),
                    ),
                    child: const SizedBox.shrink()),
              if (isLoading.value)
                SizedBox(
                  height: Get.height < 750 ? 7 : 10,
                ),

              if (activity?.fechaCreacion != null)
                Text(
                  // "$strTime ${timeActivitie}  $tipoTiempo",
                  "Creado el ${mapDays[activity?.fechaCreacion!.weekday]!.toLowerCase()} ${activity?.fechaCreacion!.day} de ${mapMonths[activity?.fechaCreacion!.month]} del ${activity?.fechaCreacion!.year}, ${activity != null ? DateFormat("HH:mm ").format(activity!.fechaCreacion!) : ""}",

                  style: TextStyle(
                      fontSize: Get.height < 750 ? 10 : 12,
                      fontWeight: FontWeight.normal,
                      // italics
                      fontStyle: FontStyle.normal,
                      color: Get.theme.colorScheme.onSecondary),
                ),
              if (activity?.fechaCreacion != null)
                SizedBox(
                  height: Get.height < 750 ? 7 : 10,
                ),
              if (activity?.comunicado ?? false)
                Text(
                  "(Comunicado)",
                  style: TextStyle(
                      fontSize: Get.height < 750 ? 10 : 12,
                      fontWeight: FontWeight.w500,
                      // italics
                      fontStyle: FontStyle.normal,
                      color: Get.theme.colorScheme.onPrimaryContainer),
                ),

              if (isLoading.value)
                Skeleton(
                    isLoading: isLoading.value,
                    skeleton: Container(
                      width: Get.width / 4,
                      height: Get.height < 750 ? 12 : 14,
                      decoration: BoxDecoration(
                          color: Get.theme.colorScheme.background, borderRadius: BorderRadius.circular(10)),
                    ),
                    child: const SizedBox.shrink()),

              if (isLoading.value)
                SizedBox(
                  height: Get.height < 750 ? 7 : 10,
                ),
              if (activity?.comunicado ?? false)
                SizedBox(
                  height: Get.height < 750 ? 5 : 7,
                ),
              if (activity?.estudiantes != null)
                Row(
                  children: [
                    Text(
                      activity!.estudiantes!.isEmpty
                          ? "Todos los estudiantes"
                          : "${activity?.estudiantes?.length ?? 0} estudiante${activity?.estudiantes?.length == 1 ? "" : "s"}",
                      style: TextStyle(
                          fontSize: Get.height < 750 ? 10 : 12,
                          fontWeight: FontWeight.w500,
                          // italics
                          fontStyle: FontStyle.normal,
                          color: Get.theme.colorScheme.onPrimaryContainer),
                    ),
                    if (activity!.isActive)
                      const SizedBox(
                        width: 10,
                      ),
                    // if (activity!.isActive)
                    // ContainerTag(
                    //   color: Get.theme.colorScheme.background,
                    //   padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    //   child: Text(
                    //     "activa",
                    //     style: TextStyle(
                    //         fontWeight: FontWeight.bold,
                    //         color: ColorsApp.success,
                    //         fontSize: Get.height < 750 ? 10 : 12),
                    //   ),
                    // ),
                  ],
                ),
              if (activity != null && activity!.programar != null && activity!.programar!)
                Padding(
                  padding: EdgeInsets.only(top: Get.height < 750 ? 5 : 7),
                  child: Row(
                    children: [
                      Icon(Icons.timer_outlined,
                          color: activity!.programado ?? false ? Get.theme.colorScheme.onSecondary : ColorsApp.success,
                          size: Get.height < 750 ? 12 : 14),
                      SizedBox(
                        width: Get.height < 750 ? 3 : 5,
                      ),
                      Expanded(
                        child: Text(
                          "${activity!.programado ?? false ? "Se mostró el " : "Programado para el"} ${mapDays[activity!.fechaProgramacion!.weekday]!.toLowerCase()} ${activity!.fechaProgramacion!.day} de ${mapMonths[activity!.fechaProgramacion!.month]} del ${activity!.fechaProgramacion!.year}, ${activity != null ? DateFormat("HH:mm ").format(activity!.fechaProgramacion!) : ""}",
                          style: TextStyle(
                              fontSize: Get.height < 750 ? 10 : 12,
                              fontWeight: FontWeight.w500,
                              // italics
                              fontStyle: FontStyle.normal,
                              color: activity!.programado ?? false
                                  ? Get.theme.colorScheme.onSecondary
                                  : ColorsApp.success),
                        ),
                      ),
                    ],
                  ),
                ),
              if (activity?.estudiantes != null)
                if ((activity!.totalArchivos != null && int.parse(activity!.totalArchivos!) > 0) ||
                    (activity!.totalEntregas != null && int.parse(activity!.totalEntregas!) > 0) ||
                    (activity!.totalComentarios != null && int.parse(activity!.totalComentarios!) > 0) ||
                    (activity!.totalCorrecciones != null && int.parse(activity!.totalCorrecciones!) > 0))
                  SizedBox(
                    height: Get.height < 750 ? 7 : 10,
                  ),
              if (!isLoading.value)
                Row(
                  children: [
                    // icon de doble check
                    if (activity?.totalEntregas != null && int.parse(activity!.totalEntregas!) > 0) ...[
                      Icon(
                        Icons.check,
                        color: Get.theme.colorScheme.onPrimary,
                        size: Get.height < 750 ? 12 : 14,
                      ),
                      SizedBox(
                        width: Get.height < 750 ? 3 : 5,
                      ),
                      Text(activity?.totalEntregas ?? "0",
                          style: TextStyle(
                              fontSize: Get.height < 750 ? 10 : 12,
                              fontWeight: FontWeight.normal,
                              // italics
                              fontStyle: FontStyle.normal,
                              color: Get.theme.colorScheme.onPrimary)),
                      // icon and text tortal archivos
                      SizedBox(
                        width: Get.height < 750 ? 10 : 15,
                      ),
                    ],
                    if (activity?.totalArchivos != null && int.parse(activity!.totalArchivos!) > 0) ...[
                      Icon(
                        Icons.attach_file,
                        color: Get.theme.colorScheme.onPrimary,
                        size: Get.height < 750 ? 12 : 14,
                      ),
                      SizedBox(
                        width: Get.height < 750 ? 3 : 5,
                      ),
                      Text(activity?.totalArchivos ?? "0",
                          style: TextStyle(
                              fontSize: Get.height < 750 ? 10 : 12,
                              fontWeight: FontWeight.normal,
                              // italics
                              fontStyle: FontStyle.normal,
                              color: Get.theme.colorScheme.onPrimary)),
                      // icon and text tortal comentarios
                      SizedBox(
                        width: Get.height < 750 ? 10 : 15,
                      ),
                    ],
                    if (activity?.totalComentarios != null && int.parse(activity!.totalComentarios!) > 0) ...[
                      Icon(
                        Icons.comment_outlined,
                        color: Get.theme.colorScheme.onPrimary,
                        size: Get.height < 750 ? 12 : 14,
                      ),
                      SizedBox(
                        width: Get.height < 750 ? 3 : 5,
                      ),
                      Text(activity?.totalComentarios ?? "0",
                          style: TextStyle(
                              fontSize: Get.height < 750 ? 10 : 12,
                              fontWeight: FontWeight.normal,
                              // italics
                              fontStyle: FontStyle.normal,
                              color: Get.theme.colorScheme.onPrimary)),
                      SizedBox(
                        width: Get.height < 750 ? 10 : 15,
                      ),
                    ],
                    if (activity?.totalCorrecciones != null && int.parse(activity!.totalCorrecciones!) > 0)
                      ContainerTag(
                        color: Get.theme.colorScheme.background,
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        child: Text(
                          "${activity?.totalCorrecciones ?? 0} ${activity?.totalCorrecciones == "1" ? "corrección" : "correcciones"}",
                          style: TextStyle(color: ColorsApp.warning, fontSize: Get.height < 750 ? 10 : 12),
                        ),
                      ),
                  ],
                ),
              SizedBox(
                height: Get.height < 750 ? 7 : 10,
              ),

              if (isLoading.value)
                Skeleton(
                    isLoading: isLoading.value,
                    skeleton: Container(
                      width: Get.width,
                      height: Get.height < 750 ? 12 : 14,
                      decoration: BoxDecoration(
                          color: Get.theme.colorScheme.background, borderRadius: BorderRadius.circular(10)),
                    ),
                    child: const SizedBox.shrink()),

              // fecha de entrega
              if (activity?.fechaEntrega != null)
                Text(
                  activity!.entregar
                      ? "${activity!.isActive ? "Entregan" : "Entregaron"} hasta el ${mapDays[activity?.fechaEntrega!.weekday]!.toLowerCase()} ${activity?.fechaEntrega!.day} de ${mapMonths[activity?.fechaEntrega!.month]} del ${activity?.fechaEntrega!.year}, ${activity != null ? DateFormat("HH:mm ").format(activity!.fechaEntrega!) : ""}"
                      : "Sin fecha de entrega",
                  style: TextStyle(
                    fontSize: Get.height < 750 ? 10 : 12,
                    fontWeight: FontWeight.normal,
                    // italics
                    fontStyle: FontStyle.normal,
                    color: activity!.isActive ? ColorsApp.success : Get.theme.colorScheme.onSecondary,
                  ),
                ),
              if (!(activity?.estado ?? true)) ...[
                SizedBox(
                  height: Get.height < 750 ? 7 : 10,
                ),
                ContainerTag(
                  color: Get.theme.colorScheme.background,
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  child: Text(
                    "Inactiva",
                    style:
                        TextStyle(color: Get.theme.colorScheme.primaryContainer, fontSize: Get.height < 750 ? 10 : 12),
                  ),
                ),
              ]
            ],
          )),
    );
  }
}
