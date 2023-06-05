import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/activitie_response_model.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/container_section_widget.dart';
import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

// time values

class CardTaskWidget extends StatelessWidget {
  const CardTaskWidget(
      {super.key, required this.activitie, required this.onTap});
  final Activitie activitie;

  final Function onTap;

  @override
  Widget build(BuildContext context) {
    var tiempo = getTiempo(
        activitie.aulaVirtual.habilitarPlazoExtendido
            ? activitie.aulaVirtual.fechaDeberExtendido!
            : activitie.fechaEntrega.fechaEntrega,
        activitie.fechaEntrega.fechaActual);
    var mytime = activitie.aulaVirtual.habilitarPlazoExtendido
        ? activitie.aulaVirtual.fechaDeberExtendido!
        : activitie.fechaEntrega.fechaEntrega;

    return GestureDetector(
      onTap: () => onTap(),
      child: ContainerSectionWidget(
          margin: const EdgeInsets.only(bottom: 15),
          children: [
            Text(
              activitie.detalle.clase,
              // "este es un nombre de tarea demasiado largo para que se pueda ver en la pantalla",
              style: TextStyle(
                  fontSize: GlobalMemory.to.height < 750 ? 12 : 14,
                  fontWeight: FontWeight.w700,
                  color: Get.theme.colorScheme.onPrimary),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            Text(
              activitie.detalle.parcial.toUpperCase(),
              // "este es un nombre de tarea demasiado largo para que se pueda ver en la pantalla",
              style: TextStyle(
                  fontSize: GlobalMemory.to.height < 750 ? 12 : 14,
                  fontWeight: FontWeight.w400,
                  color: Get.theme.colorScheme.onPrimary),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(
              height: GlobalMemory.to.height < 750 ? 5 : 7,
            ),
            Text(
              activitie.detalle.nombre.capitalize ?? "",
              style: TextStyle(
                  fontSize: GlobalMemory.to.height < 750 ? 10 : 12,
                  fontWeight: FontWeight.w600,
                  color: ColorsApp.titleDrawer),
            ),
            SizedBox(
              height: GlobalMemory.to.height < 750 ? 5 : 7,
            ),
            if (activitie.aulaVirtual.habilitarPlazoExtendido ||
                activitie.aulaVirtual.entregado)
              Row(
                children: [
                  if (activitie.aulaVirtual.entregado)
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.all(
                            Radius.circular(borderRadius)),
                        color: Get.theme.colorScheme.background,
                      ),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 5),
                      child: Row(
                        children: [
                          Text(
                            "Entregado",
                            style: TextStyle(
                                fontSize:
                                    GlobalMemory.to.height < 750 ? 10 : 12,
                                fontWeight: FontWeight.w600,
                                color: ColorsApp.success),
                          ),
                          if (activitie.aulaVirtual.entregado)
                            SizedBox(
                              width: GlobalMemory.to.height < 750 ? 5 : 7,
                            ),
                          if (activitie.aulaVirtual.entregado)
                            Row(
                              children: [
                                if (activitie.detalle.archivo?.isNotEmpty ??
                                    false)
                                  const Icon(
                                    Icons.attach_file,
                                    color: ColorsApp.black,
                                    size: 14,
                                  ),
                                if (activitie.detalle.comentario.isNotEmpty)
                                  SizedBox(
                                    width: GlobalMemory.to.height < 750 ? 3 : 5,
                                  ),
                                if (activitie.detalle.comentario.isNotEmpty)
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
                  const SizedBox(width: 15),
                  if (activitie.aulaVirtual.correccion > 0)
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.all(
                            Radius.circular(borderRadius)),
                        color: Get.theme.colorScheme.background,
                      ),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 5),
                      child: Text(
                        "Con Corrección",
                        style: TextStyle(
                            fontSize: GlobalMemory.to.height < 750 ? 10 : 12,
                            fontWeight: FontWeight.w600,
                            color:
                                Get.theme.colorScheme.primary.withOpacity(0.8)),
                      ),
                    )
                ],
              ),
            SizedBox(
              height: GlobalMemory.to.height < 750 ? 5 : 7,
            ),
            Row(
              children: [
                Expanded(
                  child: Text(
                    // "$strTime ${timeActivitie}  $tipoTiempo",
                    "${tiempo["strTime2"]} ${mytime.day} de ${mapMonths[mytime.month]} del ${mytime.year}, ${DateFormat('HH:mm ').format(mytime)} ",

                    style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w900,
                        // italics
                        fontStyle: FontStyle.italic,
                        color: Get.theme.colorScheme.onSecondary),
                  ),
                ),
                if (activitie.calificacion.mostrarCalificacion &&
                    !activitie.aulaVirtual.habilitarPlazoExtendido &&
                    // activitie.aulaVirtual.entregado &&
                    activitie.calificacion.calificacion != null)
                  activitie.calificacion.modoCalificacion == "CUMPLIMIENTO"
                      ? Container(
                          decoration: BoxDecoration(
                            borderRadius:
                                const BorderRadius.all(Radius.circular(5)),
                            color: Get.theme.colorScheme.onBackground,
                          ),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 2),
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
                              horizontal: 10, vertical: 2),
                          child: Text(
                            activitie.calificacion.calificacion ?? "",
                            style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: ColorsApp.titleDrawer),
                          ),
                        )
              ],
            ),
          ]),
    );
  }
}
