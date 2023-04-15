import 'package:elize/app/data/models/activitie_response_model.dart';
import 'package:elize/app/modules/widgets/container_section_widget.dart';
import 'package:elize/app/modules/widgets/my_title_bar_widget.dart';
import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class CardActivityWidget extends StatelessWidget {
  const CardActivityWidget(
      {super.key, required this.activitie, required this.onTap});
  final Activitie activitie;

  final Function onTap;

  @override
  Widget build(BuildContext context) {
    String tipoTiempo = "dias";
    String strTime = "finaliza en";
    var timeActivitie = activitie.fechaEntrega.fechaEntrega
        .difference(activitie.fechaEntrega.fechaActual)
        .inDays;
    if (timeActivitie >= 1) {
    } else if (timeActivitie < 1 && timeActivitie > 0) {
      timeActivitie = activitie.fechaEntrega.fechaEntrega
          .difference(activitie.fechaEntrega.fechaActual)
          .inHours;
      tipoTiempo = "horas";
    } else if (timeActivitie < 1 && timeActivitie > 0) {
      timeActivitie = activitie.fechaEntrega.fechaEntrega
          .difference(activitie.fechaEntrega.fechaActual)
          .inMinutes;
      tipoTiempo = "minutos";
    } else {
      strTime = "finalizo hace";
      timeActivitie = activitie.fechaEntrega.fechaActual
          .difference(activitie.fechaEntrega.fechaEntrega)
          .inDays;
      if (timeActivitie < 1 && timeActivitie > 0) {
        timeActivitie = activitie.fechaEntrega.fechaActual
            .difference(activitie.fechaEntrega.fechaEntrega)
            .inHours;
        tipoTiempo = "horas";
      }
      if (timeActivitie < 1 && timeActivitie > 0) {
        timeActivitie = activitie.fechaEntrega.fechaActual
            .difference(activitie.fechaEntrega.fechaEntrega)
            .inMinutes;
        tipoTiempo = "minutos";
      }
    }

    return GestureDetector(
      onTap: () => onTap(),
      child: ContainerSectionWidget(
          margin: const EdgeInsets.only(bottom: 15),
          children: [
            MyTitleBarWidget(
              title: activitie.detalle.parametroCalificacion,
              sizeTitle: 14,
              iconTitle: Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                    color:
                        // CONVERT '#696554' TO COLOR
                        Color(
                      int.parse(
                            activitie.detalle.color.replaceAll('#', ''),
                            radix: 16,
                          ) +
                          0xFF000000,
                    ),
                    borderRadius: BorderRadius.circular(10)),
              ),
            ),
            const SizedBox(height: 6),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  activitie.detalle.nombre,
                  style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Colors.black),
                ),
                if (activitie.calificacion.mostrarCalificacion)
                  activitie.calificacion.modoCalificacion == "CUMPLIMIENTO"
                      ? Container(
                          decoration: BoxDecoration(
                            borderRadius:
                                const BorderRadius.all(Radius.circular(5)),
                            color: Get.theme.colorScheme.onBackground,
                          ),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 5),
                        child: Icon(
                            activitie.calificacion.calificacion
                                ? Icons.check
                                : Icons.close,
                            color: activitie.calificacion.calificacion
                                ? Colors.green
                                : Colors.red,
                          ),
                      )
                      : Container(
                          decoration: BoxDecoration(
                            borderRadius:
                                const BorderRadius.all(Radius.circular(5)),
                            color: Get.theme.colorScheme.onBackground,
                          ),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 5),
                        child: Text(
                            activitie.calificacion.calificacion ?? "",
                            style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: ColorsApp.titleDrawer),
                          ),
                      ),
              ],
            ),
            const SizedBox(
              height: 1,
            ),
            Text(
              activitie.detalle.parcial.toUpperCase(),
              style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: ColorsApp.titleDrawer),
            ),
            const SizedBox(
              height: 2,
            ),
            activitie.aulaVirtual.correccion == 1 ||
                    activitie.aulaVirtual.entregado
                ? Row(
                    children: [
                      if (activitie.aulaVirtual.entregado)
                        Container(
                          decoration: const BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(5)),
                            color: ColorsApp.green,
                          ),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 5),
                          child: const Text(
                            "ENTREGADO",
                            style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: Colors.white),
                          ),
                        ),
                      const SizedBox(width: 15),
                      if (activitie.aulaVirtual.correccion == 1)
                        Container(
                          decoration: const BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(5)),
                            color: ColorsApp.orange,
                          ),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 5),
                          child: const Text(
                            "CORRECCION PENDIENTE",
                            style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: Colors.white),
                          ),
                        )
                    ],
                  )
                : Container(
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.all(Radius.circular(5)),
                      color: Get.theme.colorScheme.onBackground,
                    ),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    child: Text(
                      DateFormat('dd/MM/yyyy')
                          .format(activitie.fechaEntrega.fechaEntrega),
                      style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Colors.black),
                    ),
                  ),
            const SizedBox(
              height: 5,
            ),
            Row(
              children: [
                Expanded(
                  child: Text(
                    "$strTime ${timeActivitie}  $tipoTiempo",
                    style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w900,
                        // italics
                        fontStyle: FontStyle.italic,
                        color: Get.theme.colorScheme.primary),
                  ),
                ),
                Row(
                  children: [
                    if (activitie.detalle.archivos)
                      const Icon(
                        Icons.attach_file,
                        color: ColorsApp.black,
                        size: 15,
                      )
                  ],
                )
              ],
            ),
          ]),
    );
  }
}
