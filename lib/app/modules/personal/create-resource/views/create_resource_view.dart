import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/widgets/add_files_widget.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/input_form_field_1.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:elize/app/modules/widgets/my_dropdown_filled_widget.dart';
import 'package:elize/app/themes/dark_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/create_resource_controller.dart';

class CreateResourceView extends GetView<CreateResourceController> {
  const CreateResourceView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: WillPopScope(
        onWillPop: () async => !controller.isLoading.value,
        child: Scaffold(
          backgroundColor: Get.theme.colorScheme.background,
          body: Column(
            children: [
              MyAppBarWidget(
                text: "Registrar actividad",
                onPressedBack: () {
                  // if (controller.isLoading.value) return;
                  Get.back();
                },
                actions: [
                  // btn save
                  // Obx(
                  //   () => controller.isLoading.value
                  //       ? const CircularProgressIndicator()
                  //       :
                  IconButton(
                    onPressed: () async {
                      if (controller.isLoading.value) return;
                      var response = await confirmAlert(
                          text: "Confirmar registro de actividad", ask: "¿Estás seguro de registrar la actividad?");
                      if (response == true) {
                        controller.createResource();
                      }
                    },
                    icon: const Icon(Icons.save_outlined),
                  ),
                  // ),
                  // menu de opciones
                ],
                showChangeRepresentative: false,
              ),
              // const SizedBox(height: 15),
              Expanded(
                child: BodyWidget(
                    margin: GlobalMemory.to.padding,
                    isContainer: true,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      // ContainerSectionWidget(
                      // children:
                      // myChildren(),

                      Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: GlobalMemory.to.padding.left, vertical: GlobalMemory.to.padding.left),
                        child: Column(
                          children: myChildren1(),
                        ),
                      ),
                    ]),
              )
            ],
          ),
        ),
      ),
    );
  }

  Text textRowCheck(String text) {
    return Text(
      text,
      style: TextStyle(
        color: ColorsApp.black,
        fontWeight: FontWeight.normal,
        fontSize: Get.height < 750 ? 11 : 12,
      ),
    );
  }

  List<Widget> myChildren1() {
    return [
      MyDropDownFilledWidget(
        selected: controller.curseParaleloSelected,
        list: controller.curseParalelo,
        haveMargin: false,
        onChanged: controller.onChangeCurseParalelo,
      ),
      SizedBox(height: Get.height < 750 ? 6 : 8),
      MyDropDownFilledWidget(selected: controller.subjectSelected, list: controller.subjects, haveMargin: false),
      SizedBox(height: Get.height < 750 ? 6 : 8),
      MyDropDownFilledWidget(
          selected: controller.modalityPartialSelected, list: controller.modalityPartial, haveMargin: false),
      SizedBox(height: Get.height < 750 ? 6 : 8),
      InputWidget(
        hintText: "Escribe el nombre del recurso",
        controller: controller.nameResource,
        next: false,
      ),
      SizedBox(height: Get.height < 750 ? 6 : 8),
      InputWidget(
        hintText: "Agrega los detalles del recurso",
        controller: controller.descripcionResource,
        maxLines: 2,
        next: false,
      ),
      SizedBox(height: Get.height < 750 ? 12 : 14),
      AddFilesWidget(
        pickFiles: controller.pickFiles,
        files: controller.files,
        removeFile: controller.removeFile,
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
