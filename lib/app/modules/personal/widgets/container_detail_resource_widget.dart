import 'package:elize/app/data/models/personal/personal_resource_response_model.dart';
import 'package:elize/app/modules/widgets/file_html_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:get/get.dart';

class ContainerDetailResourceWidget extends StatelessWidget {
  const ContainerDetailResourceWidget({super.key, required this.resource});
  final PersonalResource resource;

  @override
  Widget build(BuildContext context) {
    TextStyle style = TextStyle(
        fontSize: Get.height < 750 ? 12 : 14, fontWeight: FontWeight.normal, color: Get.theme.colorScheme.onSecondary);
    TextStyle style2 = TextStyle(
        fontSize: Get.height < 750 ? 12 : 14,
        fontWeight: FontWeight.w700,
        color: Get.theme.colorScheme.primaryContainer);
    // var tiempo = getTiempo(
    //     activity.detalleEntrega.habilitarPlazoExtendido
    //         ? activity.detalleEntrega.fechaDeberExtendido!
    //         : activity.detalleEntrega.fechaEntrega,
    //     activity.detalleEntrega.fechaActual);

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Get.theme.colorScheme.onInverseSurface,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: EdgeInsets.all(Get.height < 750 ? 15 : 17),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Nombre:", style: style2),
            SizedBox(height: Get.height < 750 ? 3 : 5),
            Text("${resource.nombre}", style: style),
            SizedBox(height: Get.height < 750 ? 7 : 10),

            if (resource.detalles != null) ...[
              Text("Detalles:", style: style2),
              SizedBox(height: Get.height < 750 ? 3 : 5),
              HtmlWidget(resource.detalles ?? "sin instrucciones", textStyle: style),
            ],

            if (resource.archivos != null) ...[
              SizedBox(height: Get.height < 750 ? 7 : 10),
              Text("Archivos:", style: style2),
              SizedBox(height: Get.height < 750 ? 3 : 5),
              Wrap(
                spacing: 5,
                runSpacing: 5,
                children: [
                  ...resource.archivos!.map((e) => FileHtmlWidget(
                        name: e.nombre,
                        urlFile: e.path,
                        isDark: false,
                      ))
                ],
              ),
            ],

            // if (activity.detalle.instruccionesArchivo != null)
          ],
        ),
      ),
    );
  }
}
