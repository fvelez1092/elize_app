import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/resource_response_model.dart';
import 'package:elize/app/modules/widgets/container_section_widget.dart';
import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:get/get.dart';

class CardResourseWidget extends StatelessWidget {
  const CardResourseWidget(
      {super.key, required this.resource, required this.onTap});
  final Resource resource;

  final Function onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onTap(),
      child: ContainerSectionWidget(
          margin: const EdgeInsets.only(bottom: 15),
          children: [
            Text(
              resource.nombre,
              style: TextStyle(
                  fontSize: GlobalMemory.to.height < 750 ? 12 : 14,
                  fontWeight: FontWeight.w700,
                  color: Get.theme.colorScheme.onSurface),
            ),
            SizedBox(
              height: GlobalMemory.to.height < 750 ? 7 : 10,
            ),
            Text(
              resource.parcial,
              style: TextStyle(
                  fontSize: GlobalMemory.to.height < 750 ? 12 : 14,
                  fontWeight: FontWeight.w400,
                  fontStyle: FontStyle.normal,
                  color: Get.theme.colorScheme.onSecondary),
            ),
            SizedBox(
              height: GlobalMemory.to.height < 750 ? 7 : 10,
            ),
            HtmlWidget(
              resource.detalles,
              textStyle: TextStyle(
                fontSize: GlobalMemory.to.height < 750 ? 12 : 14,
                fontWeight: FontWeight.normal,
              ),
              // overflow: TextOverflow.ellipsis,
              // softWrap: false,
              // maxLines: 2,
            )
            
          ]),
    );
  }
}
