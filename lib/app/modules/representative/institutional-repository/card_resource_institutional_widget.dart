import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/representative/institutional_repository_response_model.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/file_html_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';
// import 'package:skeletons/skeletons.dart';

class CardResourceInstitutionalWidget extends StatelessWidget {
  const CardResourceInstitutionalWidget({
    super.key,
    required this.resource,
    this.loading = true,
    // required this.onTap,
  });
  final ResourceInstitutional? resource;
  final bool loading;

  // final Function onTap;

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Get.theme.colorScheme.surface,
      ),
      padding: EdgeInsets.symmetric(horizontal: GlobalMemory.to.padding.left, vertical: 10),
      width: Get.width,
      margin: const EdgeInsets.only(bottom: 10),
      child: Skeletonizer(
        enabled: loading,
        // skeleton: _skeleton(),
        child:
            // resource == null
            //     ? const SizedBox.shrink()
            //     :
            loading
                ? _skeleton()
                : SizedBox(
                    width: double.infinity,
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(
                        resource!.nombre ?? '',
                        style: TextStyle(
                            fontSize: Get.height < 750 ? 12 : 14,
                            fontWeight: FontWeight.w700,
                            color: Get.theme.colorScheme.onSurface),
                      ),
                      if (resource!.descripcion != null && resource!.descripcion!.isNotEmpty) ...[
                        SizedBox(
                          height: Get.height < 750 ? 7 : 10,
                        ),
                        // Text(
                        //   resource!.descripcion ?? '',
                        //   style: TextStyle(
                        //       fontSize: Get.height < 750 ? 12 : 14,
                        //       fontWeight: FontWeight.w400,
                        //       color: Get.theme.colorScheme.onSurface),
                        // ),
                        HtmlWidget(
                          resource!.descripcion!,
                          textStyle: TextStyle(
                              fontSize: Get.height < 750 ? 12 : 14,
                              fontWeight: FontWeight.w400,
                              color: Get.theme.colorScheme.onSurface),
                        ),
                      ],
                      if (resource!.archivo != null) ...[
                        SizedBox(
                          height: Get.height < 750 ? 7 : 10,
                        ),
                        FileHtmlWidget(
                          name: resource!.archivo!.nombre,
                          urlFile: resource!.archivo!.path,
                          isDark: true,
                        )
                      ]
                    ]),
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
          height: Get.height < 750 ? 17 : 20,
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
          height: Get.height < 750 ? 18 : 22,
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(Radius.circular(borderRadius)),
            color: Get.theme.colorScheme.inverseSurface,
          ),
        ),
      ],
    );
  }
}
