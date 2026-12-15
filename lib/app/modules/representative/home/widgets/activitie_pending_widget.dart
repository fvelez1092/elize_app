import 'package:elize/app/data/models/representative/activitie_response_model.dart';
import 'package:elize/app/modules/utils/my_const.dart';
// import 'package:elize/app/modules/widgets/tikect_rounded_widget.dart';
import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:skeletonizer/skeletonizer.dart';
// import 'package:skeletons/skeletons.dart';

class ActivitiePendingWidget extends StatelessWidget {
  const ActivitiePendingWidget({super.key, required this.activity, this.loading = true});
  final Activitie? activity;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return Skeletonizer(
      enabled: loading,
      // skeleton: skeleton(),
      child:

          // activity == null
          //     ? const SizedBox.shrink()
          //     :
          // Mostrar skeleton si está cargando O si activity es null
          loading || activity == null
              ? skeleton()
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    titleactivity(),
                    SizedBox(
                        height: Get.height < 700
                            ? 5
                            : Get.height < 750
                                ? 7
                                : 10),
                    Text(
                      activity!.detalleActividad.clase,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      // "esta es una catividad grande y larga para ver como se comporta el texto en el widget",
                      style: TextStyle(
                          fontSize: Get.height < 700
                              ? 9
                              : Get.height < 750
                                  ? 10
                                  : 11,
                          height: 1,
                          fontWeight: FontWeight.w700,
                          color: Get.theme.colorScheme.onPrimary),
                    ),
                    // SizedBox(
                    //   height: Get.height < 700 ? 5 :Get.height < 750 ? 7 : 10,
                    // ),
                    Text(
                      activity!.detalleActividad.nombre,
                      // "esta es una catividad grande y larga para ver como se comporta el texto en el widget",
                      style: TextStyle(
                          fontSize: Get.height < 700
                              ? 8
                              : Get.height < 750
                                  ? 10
                                  : 12,
                          fontWeight: FontWeight.normal,
                          color: Get.theme.colorScheme.onSecondary),
                    ),
                    SizedBox(
                      height: Get.height < 700
                          ? 2
                          : Get.height < 750
                              ? 7
                              : 10,
                    ),
                    if (activity!.detalleMesaTrabajo.correccion == 1 || activity!.detalleEntrega.entregado) ...[
                      Row(
                        // direction: Axis.horizontal,
                        children: [
                          if (activity!.detalleEntrega.entregado)
                            IntrinsicWidth(
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: const BorderRadius.all(Radius.circular(borderRadius)),
                                  color: Get.theme.colorScheme.inverseSurface,
                                ),
                                padding: EdgeInsets.symmetric(
                                    horizontal: Get.height < 700 ? 8 : 10, vertical: Get.height < 700 ? 2 : 4),
                                child: Row(
                                  children: [
                                    Text(
                                      "entregado",
                                      style: TextStyle(
                                          fontSize: Get.height < 700
                                              ? 8
                                              : Get.height < 750
                                                  ? 10
                                                  : 12,
                                          fontWeight: FontWeight.w600,
                                          color: ColorsApp.success),
                                    ),
                                    if (activity!.detalleEntrega.entregado)
                                      SizedBox(
                                        width: Get.height < 750 ? 5 : 7,
                                      ),
                                    // if (activity!.detalleEntrega.entregado)
                                    Row(
                                      children: [
                                        if (activity!.detalleMesaTrabajo.archivo.isNotEmpty)
                                          Icon(
                                            Icons.attach_file,
                                            color: Get.theme.colorScheme.onSurface,
                                            size: Get.height < 700 ? 12 : 14,
                                          ),
                                        if (activity!.detalleMesaTrabajo.comentario?.isNotEmpty ?? false) ...[
                                          SizedBox(
                                            width: Get.height < 750 ? 3 : 5,
                                          ),
                                          Icon(
                                            Icons.comment_outlined,
                                            color: Get.theme.colorScheme.onSurface,
                                            size: Get.height < 700 ? 12 : 14,
                                          ),
                                        ]
                                      ],
                                    )
                                  ],
                                ),
                              ),
                            ),
                          if (activity!.detalleEntrega.entregado && activity!.detalleMesaTrabajo.correccion == 1) ...[
                            SizedBox(width: Get.height < 700 ? 5 : 10),
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: const BorderRadius.all(Radius.circular(borderRadius)),
                                color: Get.theme.colorScheme.inverseSurface,
                              ),
                              padding: EdgeInsets.symmetric(
                                  horizontal: Get.height < 700 ? 8 : 10, vertical: Get.height < 700 ? 2 : 5),
                              child: Text(
                                "con corrección",
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                    fontSize: Get.height < 700
                                        ? 8
                                        : Get.height < 750
                                            ? 10
                                            : 12,
                                    fontWeight: FontWeight.w600,
                                    color: Get.theme.colorScheme.primary. withValues(alpha: 0.8)),
                              ),
                            )
                          ],
                        ],
                      ),
                      SizedBox(
                        height: Get.height < 700
                            ? 4
                            : Get.height < 750
                                ? 7
                                : 10,
                      ),
                    ],

                    Text(
                      'finaliza el ${activity!.detalleEntrega.fechaEntrega.day} de ${mapMonths[activity!.detalleEntrega.fechaEntrega.month]} a las ${DateFormat("HH:mm:ss").format(activity!.detalleEntrega.fechaEntrega)} ',
                      style: TextStyle(
                        fontSize: Get.height < 700
                            ? 7
                            : Get.height < 750
                                ? 8
                                : 10,
                        height: 1.2,
                        fontWeight: FontWeight.w500,
                        color: Get.theme.colorScheme.onSecondary,
                      ),
                    )
                  ],
                ),
    );
  }

  Column skeleton() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Row(
          children: [
            Container(
              width: 15,
              height: 15,
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(500),
              ),
            ),
            const SizedBox(
              width: 10,
            ),
            Expanded(
              child: Container(
                width: double.infinity,
                height: 15,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(500),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(
          height: 5,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              // width: la mitad
              width: Get.height < 750 ? 160 / 2 : 210 / 2,
              height: 12,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(500),
              ),
            ),
            const SizedBox(
              height: 5,
            ),
            Container(
              width: double.infinity,
              height: 10,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(500),
              ),
            ),
          ],
        ),
        const SizedBox(
          height: 10,
        ),
        Container(
          width: double.infinity,
          height: 10,
          decoration: BoxDecoration(
            color: Colors.grey[300],
            borderRadius: BorderRadius.circular(500),
          ),
        ),
      ],
    );
  }

  Row titleactivity() {
    return Row(
      children: [
        Container(
          width: 10,
          height: 10,
          // color: Colors.red,
          decoration: BoxDecoration(
            color:
                // color form string #4576a1,
                Color(int.parse(
                      activity!.detalleActividad.color.substring(
                        1,
                        7,
                      ),
                      radix: 16,
                    ) +
                    0xFF000000),
            borderRadius: BorderRadius.circular(500),
          ),
        ),
        SizedBox(
          width: Get.height < 700 ? 5 : 7,
        ),
        Expanded(
          child: Text(
            activity!.detalleActividad.parametroCalificacion,
            style: TextStyle(
              fontSize: Get.height < 700
                  ? 10
                  : Get.height < 750
                      ? 11
                      : 13,
              fontWeight: FontWeight.w700,
              color: Get.theme.colorScheme.onPrimary,
            ),
            // textAlign: TextAlign.end,
            maxLines: 1,
            softWrap: false,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
