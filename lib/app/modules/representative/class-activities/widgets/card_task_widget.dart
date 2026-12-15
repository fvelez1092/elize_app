import 'package:elize/app/data/models/representative/activitie_response_model.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/container_section_widget.dart';
import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:elize/app/helpers/format_helper.dart';
// time values

class CardTaskWidget extends StatelessWidget {
  const CardTaskWidget(
      {super.key,
      required this.activitie,
      required this.onTap,
      this.isActivity = false});
  final Activitie activitie;
  final bool isActivity;

  final Function onTap;

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    var tiempo = FormatHelper.calculateTimeDistance(
        activitie.detalleEntrega.habilitarPlazoExtendido
            ? activitie.detalleEntrega.fechaDeberExtendido!
            : activitie.detalleEntrega.fechaEntrega,
        activitie.detalleEntrega.fechaActual);
    var mytime = activitie.detalleEntrega.habilitarPlazoExtendido
        ? activitie.detalleEntrega.fechaDeberExtendido!
        : activitie.detalleEntrega.fechaEntrega;

    return GestureDetector(
      onTap: () => onTap(),
      child: ContainerSectionWidget(
          margin: const EdgeInsets.only(bottom: 15),
          children: [
            !isActivity
                ? Text(
                    activitie.detalleActividad.clase,
                    // "este es un nombre de tarea demasiado largo para que se pueda ver en la pantalla",
                    style: TextStyle(
                        fontSize: Get.height < 700
                            ? 10
                            : Get.height < 750
                                ? 12
                                : 14,
                        fontWeight: FontWeight.w700,
                        color: Get.theme.colorScheme.onPrimary),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  )
                : Row(
                    children: [
                      Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                            color:
                                // CONVERT '#696554' TO COLOR
                                Color(
                              int.parse(
                                    activitie.detalleActividad.color
                                        .replaceAll('#', ''),
                                    radix: 16,
                                  ) +
                                  0xFF000000,
                            ),
                            borderRadius: BorderRadius.circular(10)),
                      ),
                      SizedBox(
                        width: Get.height < 700
                            ? 3
                            : Get.height < 750
                                ? 5
                                : 7,
                      ),
                      Expanded(
                        child: Text(
                          activitie.detalleActividad.parametroCalificacion,
                          style: TextStyle(
                              fontSize: Get.height < 700
                                  ? 10
                                  : Get.height < 750
                                      ? 12
                                      : 14,
                              fontWeight: FontWeight.w700,
                              color: Get.theme.colorScheme.onPrimary),
                          maxLines: 1,
                          overflow: TextOverflow.fade,
                          softWrap: false,
                        ),
                      ),
                    ],
                  ),
            SizedBox(
              height: Get.height < 700
                  ? 3
                  : Get.height < 750
                      ? 5
                      : 7,
            ),
            Text(
              activitie.detalleActividad.parcial.toUpperCase(),
              // "este es un nombre de tarea demasiado largo para que se pueda ver en la pantalla",
              style: TextStyle(
                  fontSize: Get.height < 700
                      ? 10
                      : Get.height < 750
                          ? 12
                          : 14,
                  fontWeight: FontWeight.w400,
                  color: Get.theme.colorScheme.onPrimary),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(
              height: Get.height < 700
                  ? 3
                  : Get.height < 750
                      ? 5
                      : 7,
            ),
            if (activitie.detalleActividad.fechaCreacion != null)
              Text(
                // "$strTime ${timeActivitie}  $tipoTiempo",
                "Creado el ${mapDays[activitie.detalleActividad.fechaCreacion!.weekday]!.toLowerCase()} ${activitie.detalleActividad.fechaCreacion!.day} de ${mapMonths[activitie.detalleActividad.fechaCreacion!.month]} del ${activitie.detalleActividad.fechaCreacion!.year}, ${DateFormat("HH:mm:ss ").format(activitie.detalleActividad.fechaCreacion!)}",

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
              ),
            if (activitie.detalleActividad.fechaCreacion != null)
              SizedBox(
                height: Get.height < 700
                    ? 3
                    : Get.height < 750
                        ? 5
                        : 7,
              ),
            Text(
              activitie.detalleActividad.nombre,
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
                  ? 3
                  : Get.height < 750
                      ? 5
                      : 7,
            ),
            if (activitie.detalleMesaTrabajo.correccion == 1 ||
                activitie.detalleEntrega.entregado)
              Row(
                children: [
                  if (activitie.detalleEntrega.entregado)
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.all(
                            Radius.circular(borderRadius)),
                        color: Get.theme.colorScheme.inverseSurface,
                      ),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 5),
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
                          if (activitie.detalleEntrega.entregado)
                            SizedBox(
                              width: Get.height < 700
                                  ? 3
                                  : Get.height < 750
                                      ? 5
                                      : 7,
                            ),
                          if (activitie.detalleEntrega.entregado)
                            Row(
                              children: [
                                if (activitie
                                    .detalleMesaTrabajo.archivo.isNotEmpty)
                                  Icon(
                                    Icons.attach_file,
                                    color: Get.theme.colorScheme.onSurface,
                                    size: Get.height < 700 ? 12 : 14,
                                  ),
                                if (activitie.detalleMesaTrabajo.comentario
                                        ?.isNotEmpty ??
                                    false)
                                  SizedBox(
                                    width: Get.height < 750 ? 3 : 5,
                                  ),
                                if (activitie.detalleMesaTrabajo.comentario
                                        ?.isNotEmpty ??
                                    false)
                                  Icon(
                                    Icons.comment_outlined,
                                    color: Get.theme.colorScheme.onSurface,
                                    size: Get.height < 700 ? 12 : 14,
                                  ),
                              ],
                            )
                        ],
                      ),
                    ),
                  if (activitie.detalleEntrega.entregado &&
                      activitie.detalleMesaTrabajo.correccion == 1) ...[
                    const SizedBox(width: 10),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.all(
                            Radius.circular(borderRadius)),
                        color: Get.theme.colorScheme.inverseSurface,
                      ),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 5),
                      child: Text(
                        "con corrección",
                        style: TextStyle(
                            fontSize: Get.height < 700
                                ? 8
                                : Get.height < 750
                                    ? 10
                                    : 12,
                            fontWeight: FontWeight.w600,
                            color:
                                Get.theme.colorScheme.primary. withValues(alpha: 0.8)),
                      ),
                    )
                  ],
                ],
              ),
            if (activitie.finalizado &&
                activitie.detalleEntrega.entregar &&
                !activitie.detalleEntrega.entregado)
              Container(
                decoration: BoxDecoration(
                  borderRadius:
                      const BorderRadius.all(Radius.circular(borderRadius)),
                  color: Get.theme.colorScheme.inverseSurface,
                ),
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "no entregado",
                      style: TextStyle(
                          fontSize: Get.height < 750 ? 10 : 12,
                          fontWeight: FontWeight.w600,
                          color: ColorsApp.red),
                    ),
                  ],
                ),
              ),
            // if (activitie.detalleEntrega.habilitarPlazoExtendido ||
            // activitie.detalleEntrega.entregado)
            SizedBox(
              height: Get.height < 700
                  ? 3
                  : Get.height < 750
                      ? 5
                      : 7,
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Text(
                    // "$strTime ${timeActivitie}  $tipoTiempo",
                    "${tiempo["specificText"]} ${mytime.day} de ${mapMonths[mytime.month]} del ${mytime.year}, ${DateFormat('HH:mm ').format(mytime)} ",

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
                  ),
                ),
                if (activitie.detalleCalificacion.mostrarCalificacion &&
                    !activitie.detalleEntrega.habilitarPlazoExtendido &&
                    // activitie.aulaVirtual.entregado &&
                    activitie.detalleCalificacion.calificacion != null)
                  activitie.detalleCalificacion.modoCalificacion ==
                          "CUMPLIMIENTO"
                      ? Icon(
                          activitie.detalleCalificacion.calificacion
                              ? Icons.task_alt
                              : Icons.unpublished_outlined,
                          color: activitie.detalleCalificacion.calificacion
                              ? Colors.green
                              : Colors.red,
                        )
                      : Text(
                          activitie.detalleCalificacion.calificacion ?? "",
                          style: TextStyle(
                              fontSize: Get.height < 750 ? 18 : 20,
                              fontWeight: FontWeight.w600,
                              color: Get.theme.colorScheme.onPrimary),
                        )
              ],
            ),
          ]),
    );
  }
}
