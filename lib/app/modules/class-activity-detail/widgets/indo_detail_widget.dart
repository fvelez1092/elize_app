import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/modules/class-activity-detail/controllers/class_activity_detail_controller.dart';
import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/container_section_widget.dart';
import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class InfoDetailWidget extends StatelessWidget {
  const InfoDetailWidget({super.key, required this.controller});
  final ClassActivityDetailController controller;

  @override
  Widget build(BuildContext context) {
    return BodyWidget(children: [
      SizedBox(height: GlobalMemory.to.height < 750 ? 10 : 15),
      ContainerSectionWidget(children: [
        Text(
          controller.activitie.detalleActividad.clase,
          style: TextStyle(
              fontSize: GlobalMemory.to.height < 750 ? 12 : 14,
              fontWeight: FontWeight.w800,
              color: ColorsApp.textAppBarSection),
        ),
        SizedBox(height: GlobalMemory.to.height < 750 ? 5 : 8),
        Text(
          controller.activitie.detalleActividad.docente,
          style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: ColorsApp.textAppBarSection),
        ),
        SizedBox(height: GlobalMemory.to.height < 750 ? 4 : 7),
        Text(
          controller.activitie.detalleActividad.parcial,
          style: TextStyle(
              fontSize: GlobalMemory.to.height < 750 ? 10 : 12,
              fontWeight: FontWeight.w600,
              color: ColorsApp.titleDrawer),
        ),
        SizedBox(height: GlobalMemory.to.height < 750 ? 3 : 5),
        Text(
          controller.activitie.detalleActividad.cursoParalelo,
          style: TextStyle(
              fontSize: GlobalMemory.to.height < 750 ? 10 : 12,
              fontWeight: FontWeight.w600,
              color: ColorsApp.titleDrawer),
        ),
        SizedBox(height: GlobalMemory.to.height < 750 ? 5 : 8),
        const Divider(
          color: ColorsApp.titleDrawer,
          thickness: 1,
        ),
        SizedBox(height: GlobalMemory.to.height < 750 ? 8 : 10),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 10,
              height: 10,
              // padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                  color:
                      // CONVERT '#696554' TO COLOR
                      Color(
                    int.parse(
                          controller.activitie.detalleActividad.color
                              .replaceAll('#', ''),
                          radix: 16,
                        ) +
                        0xFF000000,
                  ),
                  borderRadius: BorderRadius.circular(10)),
            ),
            SizedBox(width: GlobalMemory.to.height < 750 ? 5 : 8),
            Expanded(
              child: Text(
                controller.activitie.detalleActividad.parametroCalificacion,
                style: TextStyle(
                    fontSize: GlobalMemory.to.height < 750 ? 12 : 14,
                    fontWeight: FontWeight.w700,
                    color: ColorsApp.textAppBarSection),
                // maxLines: 1,
                // overflow: TextOverflow.fade,
                // softWrap: false,
              ),
            ),
          ],
        ),
        SizedBox(height: GlobalMemory.to.height < 750 ? 8 : 10),
        _subContainer(),
      ]),
    ]);
  }

  Widget _subContainer() {
    TextStyle style = TextStyle(
        fontSize: GlobalMemory.to.height < 750 ? 12 : 14,
        fontWeight: FontWeight.w600,
        color: ColorsApp.titleDrawer);
    TextStyle style2 = TextStyle(
        fontSize: GlobalMemory.to.height < 750 ? 12 : 14,
        fontWeight: FontWeight.w700,
        color: ColorsApp.textAppBarSection);
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Get.theme.colorScheme.onBackground,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: EdgeInsets.all(GlobalMemory.to.height < 750 ? 15 : 17),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Título:", style: style2),
            SizedBox(height: GlobalMemory.to.height < 750 ? 4 : 6),
            Text(
                "${controller.activitie.detalleActividad.nombre} (${controller.activitie.detalleActividad.alias})",
                style: style),
            SizedBox(height: GlobalMemory.to.height < 750 ? 5 : 8),
            Text("Descripción:", style: style2),
            SizedBox(height: GlobalMemory.to.height < 750 ? 4 : 6),

            HtmlWidget(controller.activitie.detalleActividad.instrucciones, textStyle: style),
            
            SizedBox(height: GlobalMemory.to.height < 750 ? 5 : 8),
            Text("Fecha de entrega:", style: style2),
            SizedBox(height: GlobalMemory.to.height < 750 ? 4 : 6),

            Text(
                DateFormat('dd/MM/yyyy, hh:mm:ss a', 'es').format(
                    controller.activitie.detalleEntrega.habilitarPlazoExtendido
                        ? controller.activitie.detalleEntrega.fechaDeberExtendido!
                        : controller.activitie.detalleEntrega.fechaEntrega),
                style: style),
            SizedBox(height: GlobalMemory.to.height < 750 ? 3 : 5),
            Text(
                "${controller.tiempo["strTime"]} ${controller.tiempo["time"]} ${timeValues[controller.tiempo["type"]]!.substring(0, timeValues[controller.tiempo["type"]]!.length - ((controller.tiempo["time"]) == 1 ? controller.tiempo["type"] == MyTime.months ? 2 : 1 : 0))}",
                style: TextStyle(
                    fontSize: GlobalMemory.to.height < 750 ? 10 : 12,
                    fontWeight: FontWeight.w700,
                    fontStyle: FontStyle.normal,
                    color: Get.theme.colorScheme.primary)),
            if (controller.activitie.detalleActividad.instruccionesArchivo != null)
              SizedBox(height: GlobalMemory.to.height < 750 ? 4 : 6),
            if (controller.activitie.detalleActividad.instruccionesArchivo != null)
              Text("Archivo adjunto:", style: style2),
            if (controller.activitie.detalleActividad.instruccionesArchivo != null)
              SizedBox(height: GlobalMemory.to.height < 750 ? 4 : 6),
            if (controller.activitie.detalleActividad.instruccionesArchivo != null)
              GestureDetector(
                onTap: () async => downloadFile(
                    controller.activitie.detalleActividad.instruccionesArchivo["path"],
                    controller
                        .activitie.detalleActividad.instruccionesArchivo["nombre"]),
                child: Container(
                  // width: double.infinity,
                  // height: 50,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 15, vertical: 2),
                  decoration: BoxDecoration(
                      color: Get.theme.colorScheme.surface,
                      borderRadius: BorderRadius.circular(25)),
                  child: Text(
                    controller.activitie.detalleActividad.instruccionesArchivo["nombre"],
                    style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: ColorsApp.blue),
                  ),
                ),
              ),
            // if (controller.activitie.detalle.instruccionesArchivo != null)
          ],
        ),
      ),
    );
  }

  
}
