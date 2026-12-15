import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/representative/school_supplies_response_model.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/dont_data_widget.dart';
import 'package:elize/app/modules/widgets/file_html_widget.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:get/get.dart';

import '../controllers/school_supplies_controller.dart';

class SchoolSuppliesView extends GetView<SchoolSuppliesController> {
  const SchoolSuppliesView({super.key});

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return PopScope(
      canPop: false,
      onPopInvoked: (value) {
        if (value) return;
        !controller.isLoading.value ? Get.back() : null;
      },
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Column(children: [
            MyAppBarWidget(
              onPressedBack: () => Get.back(),
              text: "Útiles escolares",
              showChangeRepresentative: false,
            ),
            // const SizedBox(height: 10),
            // Expanded(
            //   child: subContainer()
            // ),
            Expanded(
                child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: GlobalMemory.to.padding.left,
              ),
              child: RefreshIndicator(
                onRefresh: () => controller.getSchoolSupplies(),
                child: Obx(() =>
                    // Container(
                    //       // color: Colors.red.shade100,
                    //       decoration: BoxDecoration(
                    //         color: Get.theme.colorScheme.surface,
                    //         borderRadius: BorderRadius.circular(15),
                    //       ),
                    //       padding: EdgeInsets.symmetric(
                    //         horizontal: GlobalMemory.to.padding.left,
                    //         vertical: GlobalMemory.to.padding.left,
                    //       ),
                    //       margin: GlobalMemory.to.padding,
                    //       child:

                    ListView.builder(
                      itemBuilder: controller.utiles.isEmpty
                          ? (context, index) => const DontDataWidget(
                              svgDir: "assets/svgs/work-note 1.svg",
                              textTitle: "No hay útiles escolares asignados")
                          : (context, index) =>
                              subContainer(controller.utiles[index]
                                  // controller.utiles[index]
                                  ),
                      itemCount: controller.utiles.isEmpty
                          ? 1
                          : controller.utiles.length,
                    )),
                //   ),
              ),
            ))
          ]),
        ),
      ),
    );
  }

  Widget subContainer(UtilEscolar util) {
    return Container(
      width: Get.width,
      margin: EdgeInsets.only(
        bottom: GlobalMemory.to.padding.left,
      ),
      padding: EdgeInsets.symmetric(
        horizontal: Get.height < 750 ? 10 : 15,
        vertical: Get.height < 750 ? 10 : 15,
      ),
      decoration: BoxDecoration(
        color: Get.theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Nombre:",
            style: TextStyle(
              fontSize: Get.height < 750 ? 12 : 14,
              // letterSpacing: 1,
              color: Get.theme.colorScheme.primaryContainer,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(
            height: Get.height < 750 ? 3 : 5,
          ),
          Text(
            util.nombre ?? "",
            style: TextStyle(
              fontSize: Get.height < 750 ? 12 : 14,
              // letterSpacing: 1,
              color: Get.theme.colorScheme.onSurface,
              // fontWeight: FontWeight.w600,
            ),
          ),
          Obx(
            () => controller.isLoading.value
                ? const SizedBox.shrink()
                : detallesText(util.detalle),
          ),
          Obx(
            () => !controller.isLoading.value && util.archivo != null
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: Get.height < 750 ? 12 : 15,
                      ),
                      Text(
                        "Archivo adjunto:",
                        style: TextStyle(
                          fontSize: Get.height < 750 ? 12 : 14,
                          // letterSpacing: 1,
                          color: Get.theme.colorScheme.primaryContainer,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(
                        height: Get.height < 750 ? 10 : 12,
                      ),
                      FileHtmlWidget(
                        name: util.archivo!.nombre!,
                        urlFile: util.archivo!.path!,
                        margin: const EdgeInsets.only(bottom: 10),
                        isDark: Get.isDarkMode,
                      ),
                    ],
                  )
                : const SizedBox.shrink(),
          )
        ],
      ),
    );
  }

  Column detallesText(String? detalle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (detalle != null && detalle.isNotEmpty) ...[
          SizedBox(
            height: Get.height < 750 ? 12 : 15,
          ),
          Text(
            "Detalle:",
            style: TextStyle(
              fontSize: Get.height < 750 ? 12 : 14,
              // letterSpacing: 1,
              color: Get.theme.colorScheme.primaryContainer,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(
            height: Get.height < 750 ? 3 : 5,
          ),
          HtmlWidget(
            detalle,
            // "<a href:'https://www.google.com'>google</a><h1>hola</h1>",
            // textStyle: TextStyle(
            //   fontSize: Get.height < 750 ? 12 : 14,
            //   // letterSpacing: 1,
            //   color: ColorsApp.titleDrawer,
            //   // fontWeight: FontWeight.w600,
            // ),
          ),
        ],
      ],
    );
  }
}
