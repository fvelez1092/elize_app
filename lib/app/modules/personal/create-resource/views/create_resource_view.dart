import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/widgets/add_files_widget.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/modules/widgets/container_section_widget.dart';
import 'package:elize/app/modules/widgets/input_form_field_1.dart';
import 'package:elize/app/modules/widgets/item_splash_widget.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:elize/app/modules/widgets/my_dropdown_filled_widget.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:get/get.dart';

import '../controllers/create_resource_controller.dart';

class CreateResourceView extends GetView<CreateResourceController> {
  const CreateResourceView({super.key});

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
          child: SingleChildScrollView(
            child: Column(
              children: [
                MyAppBarWidget(
                  text:
                      "${controller.edit == null ? 'Registrar' : 'Modificar'} recurso",
                  onPressedBack: () {
                    // if (controller.isLoading.value) return;
                    Get.back();
                  },
                  actions: [
                    IconButton(
                      onPressed: () async {
                        if (controller.isLoading.value) return;
                        if (!controller.formKey.currentState!.validate()) {
                          return;
                        }
                        var response = await confirmAlert(
                            text:
                                "¿Está seguro de ${controller.edit == null ? 'registrar' : 'modificar'} el recurso?");
                        if (response == true) {
                          controller.createResource();
                        }
                      },
                      icon: const Icon(Icons.save_outlined),
                    ),
                  ],
                  showChangeRepresentative: false,
                ),
                // const SizedBox(height: 15),
                // BodyWidget(
                // margin: GlobalMemory.to.padding,
                // isContainer: true,
                // crossAxisAlignment: CrossAxisAlignment.end,
                // children: [
                // Padding(
                //   padding: EdgeInsets.symmetric(
                //       horizontal: GlobalMemory.to.padding.left, vertical: GlobalMemory.to.padding.left),
                //   child:

                // margin: GlobalMemory.to.padding,
                // isExpanded: true,
                // child:
                Form(
                  key: controller.formKey,
                  child: ContainerSectionWidget(
                    margin: GlobalMemory.to.padding,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: myChildren1(),
                  ),
                ),
                // ),
                // ),
                // ]
                // )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Text textRowCheck(String text) {
    return Text(
      text,
      style: TextStyle(
        color: Get.theme.colorScheme.onSurface,
        fontWeight: FontWeight.normal,
        fontSize: Get.height < 750 ? 11 : 12,
      ),
    );
  }

  List<Widget> myChildren1() {
    return [
      if (!controller.inSubject) ...[
        MyDropDownFilledWidget(
          selected: controller.curseParaleloSelected,
          list: controller.curseParalelo,
          haveMargin: false,
          onChanged: controller.onChangeCurseParalelo,
        ),
        SizedBox(height: Get.height < 750 ? 6 : 8),
        MyDropDownFilledWidget(
            selected: controller.subjectSelected,
            list: controller.subjects,
            haveMargin: false),
        SizedBox(height: Get.height < 750 ? 6 : 8),
        MyDropDownFilledWidget(
            selected: controller.modalityPartialSelected,
            list: controller.modalityPartial,
            haveMargin: false),
        SizedBox(height: Get.height < 750 ? 6 : 8)
      ],
      InputWidget(
        hintText: "Escribe el nombre del recurso",
        controller: controller.nameResource,
        validator: (value) {
          if (value!.isEmpty) {
            return "Campo requerido";
          }
          return null;
        },
        next: false,
      ),
      SizedBox(height: Get.height < 750 ? 6 : 8),
      // InputWidget(
      //   hintText: "Agrega los detalles del recurso",
      //   controller: controller.descripcionResource,
      //   maxLines: 2,
      //   next: false,
      // ),
      ClipRRect(
        borderRadius: BorderRadius.circular(5),
        child: ItemSplashWidget(
          decoration: BoxDecoration(
            color: Get.theme.colorScheme.primary. withValues(alpha: 0.07),
            borderRadius: BorderRadius.circular(5),
            // elevacion
          ),
          onTap: () async {
            var resp = await Get.toNamed(Routes.htmlEditor,
                arguments: controller.descripcionResource.value);
            controller.descripcionResource.value = resp;
          },
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: Get.theme.colorScheme.primary. withValues(alpha: 0.07),
              borderRadius: BorderRadius.circular(5),
              // elevacion
            ),
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
            child: Obx(() => HtmlWidget(
                  controller.descripcionResource.value.isEmpty
                      ? "Agrega los detalles del recurso"
                      : controller.descripcionResource.value,
                  textStyle: controller.descripcionResource.value.isEmpty
                      ? TextStyle(
                          color:
                              Get.theme.colorScheme.onPrimary. withValues(alpha: 0.8),
                          fontWeight: FontWeight.normal,
                          fontSize: Get.height < 750 ? 11 : 12,
                        )
                      : null,
                )),
          ),
        ),
      ),
      SizedBox(height: Get.height < 750 ? 6 : 8),
      AddFilesWidget(
        pickFilesAction: controller.pickFilesAction,
        files: controller.files,
        filesOld: controller.filesOldView,
        removeFile: controller.removeFile,
        removeFilesOld: controller.removeFilesOld,
        showTotalWeight: true,
        text: "Agregar archivo de instrucciones",
        onlyOne: false,
      ),
      // Row(
      //   children: [
      //     Obx(
      //       () => Switch(value: controller.state.value, onChanged: (value) => controller.state.value = value),
      //     ),
      //     // const SizedBox(width: 10),
      //     textRowCheck("Estado de la actividad"),
      //   ],
      // ),
    ];
  }
}
