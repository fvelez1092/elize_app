import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/activitie_response_model.dart';
import 'package:elize/app/modules/utils/my_const.dart';
// import 'package:elize/app/modules/widgets/tikect_rounded_widget.dart';
import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:skeletons/skeletons.dart';

class ActivityPendingWidget extends StatelessWidget {
  const ActivityPendingWidget({super.key, required this.activity, this.loading = true});
  final Activitie? activity;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    return Skeleton(
      isLoading: loading,
      skeleton: skeleton(),
      child: activity == null
          ? const SizedBox.shrink()
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                titleactivity(),
                SizedBox(
                  height: GlobalMemory.to.height < 750 ? 7 : 10,
                ),
                Text(
                  activity!.detalleActividad.clase,
                  // "esta es una catividad grande y larga para ver como se comporta el texto en el widget",
                  style: TextStyle(
                      fontSize: GlobalMemory.to.height < 750 ? 10 : 12,
                      fontWeight: FontWeight.w700,
                      color: Get.theme.colorScheme.onPrimary),
                ),
                // SizedBox(
                //   height: GlobalMemory.to.height < 750 ? 7 : 10,
                // ),
                Text(
                  activity!.detalleActividad.nombre,
                  // "esta es una catividad grande y larga para ver como se comporta el texto en el widget",
                  style: TextStyle(
                      fontSize: GlobalMemory.to.height < 750 ? 10 : 12,
                      fontWeight: FontWeight.normal,
                      color: Get.theme.colorScheme.onSecondary),
                ),
                SizedBox(
                  height: GlobalMemory.to.height < 750 ? 7 : 10,
                ),
                if (activity!.detalleMesaTrabajo.correccion == 1 || activity!.detalleEntrega.entregado)
                  Row(
                    children: [
                      if (activity!.detalleEntrega.entregado)
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: const BorderRadius.all(Radius.circular(borderRadius)),
                            color: Get.theme.colorScheme.background,
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          child: Row(
                            children: [
                              Text(
                                "entregado",
                                style: TextStyle(
                                    fontSize: GlobalMemory.to.height < 750 ? 10 : 12,
                                    fontWeight: FontWeight.w600,
                                    color: ColorsApp.success),
                              ),
                              if (activity!.detalleEntrega.entregado)
                                SizedBox(
                                  width: GlobalMemory.to.height < 750 ? 5 : 7,
                                ),
                              if (activity!.detalleEntrega.entregado)
                                Row(
                                  children: [
                                    if (activity!.detalleMesaTrabajo.archivo.isNotEmpty)
                                      const Icon(
                                        Icons.attach_file,
                                        color: ColorsApp.black,
                                        size: 14,
                                      ),
                                    if (activity!.detalleMesaTrabajo.comentario?.isNotEmpty ?? false)
                                      SizedBox(
                                        width: GlobalMemory.to.height < 750 ? 3 : 5,
                                      ),
                                    if (activity!.detalleMesaTrabajo.comentario?.isNotEmpty ?? false)
                                      const Icon(
                                        Icons.comment_outlined,
                                        color: ColorsApp.black,
                                        size: 14,
                                      ),
                                  ],
                                )
                            ],
                          ),
                        ),
                      if (activity!.detalleEntrega.entregado && activity!.detalleMesaTrabajo.correccion == 1)
                        const SizedBox(width: 10),
                      if (activity!.detalleEntrega.entregado && activity!.detalleMesaTrabajo.correccion == 1)
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: const BorderRadius.all(Radius.circular(borderRadius)),
                            color: Get.theme.colorScheme.background,
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          child: Text(
                            "con corrección",
                            style: TextStyle(
                                fontSize: GlobalMemory.to.height < 750 ? 10 : 12,
                                fontWeight: FontWeight.w600,
                                color: Get.theme.colorScheme.primary.withOpacity(0.8)),
                          ),
                        )
                    ],
                  ),
                SizedBox(
                  height: GlobalMemory.to.height < 750 ? 7 : 10,
                ),
                Text(
                  'finaliza el ${activity!.detalleEntrega.fechaEntrega.day} de ${mapMonths[activity!.detalleEntrega.fechaEntrega.month]} a las ${DateFormat("HH:mm").format(activity!.detalleEntrega.fechaEntrega)} ',
                  style: TextStyle(
                    fontSize: GlobalMemory.to.height < 750 ? 8 : 10,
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
              width: GlobalMemory.to.height < 750 ? 160 / 2 : 210 / 2,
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
        const SizedBox(
          width: 10,
        ),
        Expanded(
          child: Text(
            activity!.detalleActividad.parametroCalificacion,
            style: TextStyle(
              fontSize: GlobalMemory.to.height < 750 ? 12 : 14,
              fontWeight: FontWeight.w700,
              color: Get.theme.colorScheme.onPrimary,
            ),
            // textAlign: TextAlign.end,
            maxLines: 1,
            softWrap: false,
            overflow: TextOverflow.clip,
          ),
        ),
      ],
    );
  }
}
