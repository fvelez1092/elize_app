import 'dart:io';

import 'package:elize/app/data/models/global/my_files.dart';
import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/container_section_widget.dart';
import 'package:elize/app/modules/widgets/modal_botton.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:elize/app/modules/widgets/my_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/add_files_controller.dart';

class AddFilesView extends GetView<AddFilesController> {
  const AddFilesView({super.key});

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
          child: Column(
            children: [
              MyAppBarWidget(
                text:
                    "Actualización de ${controller.isFile ? "archivos" : "comentario"}",
                onPressedBack: () {
                  if (controller.isLoading.value) return;
                  Get.back();
                },
                showChangeRepresentative: false,
              ),
              // const SizedBox(height: 15),
              Expanded(
                child: BodyWidget(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    ContainerSectionWidget(
                      children:
                          controller.isFile ? _addFiles(context) : _addComent(),
                    ),
                    const SizedBox(height: 15),
                    SizedBox(
                      width: 150,
                      child: Obx(
                        () => MyButtonWidget(
                          onPressed: !controller.isLoading.value
                              ? controller.sendFiles
                              : null,
                          text: "Guardar",
                          height: 50,
                          isLoading: controller.isLoading,
                        ),
                      ),
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _addFiles(context) {
    return [
      GestureDetector(
        onTap: () => modalBottomPickFilesOptions(
          context,
          action: controller.pickFilesAction,
          multiple: true,
        ),
        child: Row(
          children: [
            Text("Agrega archivos", style: TextStyle(fontSize: 16)),
            Icon(
              Icons.add,
              color: Get.theme.colorScheme.onSurface,
              size: 28,
            ),
          ],
        ),
      ),
      const SizedBox(height: 15),
      Obx(() => controller.files.isNotEmpty ||
              controller.filesOldView.isNotEmpty
          ? SingleChildScrollView(
              child: Column(
                children: [
                  ...controller.filesOldView.map((file) =>
                      itemFileOld(file, controller.filesOldView.indexOf(file))),
                  ...controller.files.map((file) =>
                      itemFileNew(file, controller.files.indexOf(file))),
                ],
              ),
            )
          : Text("No hay archivos")),
    ];
  }

  Padding itemFileNew(File file, int index) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  file.path.split("/").last,
                  style: TextStyle(fontSize: 16),
                ),
                Text(
                  // "${controller.files[index].lengthSync() / 1024 / 1024} MB",
                  // rount 4 decimales
                  "${(file.lengthSync() / 1024 / 1024).toStringAsFixed(4)} MB",
                  style: TextStyle(fontSize: 12),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () {
              controller.files.removeAt(index);
              controller.totalWeight =
                  controller.totalWeight - file.lengthSync();
            },
            icon: const Icon(Icons.delete, color: Colors.red),
          )
        ],
      ),
    );
  }

  Padding itemFileOld(MyFiles file, int index) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                color: file.correccion != null && file.correccion == 1
                    ? Get.theme.colorScheme.primary
                    : Colors.transparent,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    file.nombre,
                    style: TextStyle(
                        fontSize: 16,
                        color: file.correccion != null && file.correccion! > 0
                            ? Get.theme.colorScheme.surface
                            : Colors.black),
                  ),
                  Text(
                    // "${controller.files[index].lengthSync() / 1024 / 1024} MB",
                    // rount 4 decimales
                    "${(file.size / 1024 / 1024).toStringAsFixed(4)} MB",
                    style: TextStyle(
                        fontSize: 12,
                        color: file.correccion != null && file.correccion! > 0
                            ? Get.theme.colorScheme.surface
                            : Colors.black),
                  ),
                ],
              ),
            ),
          ),
          if (file.correccion == null)
            IconButton(
              onPressed: () {
                controller.filesOldView.removeAt(index);
                controller.filesOld[controller.filesOld.indexOf(file)]
                    .eliminado = true;
                controller.totalWeight = controller.totalWeight - file.size;
              },
              icon: const Icon(Icons.delete, color: Colors.red),
            )
        ],
      ),
    );
  }

  List<Widget> _addComent() {
    return [
      Text("Agrega un comentario", style: TextStyle(fontSize: 16)),
      const SizedBox(height: 15),
      TextField(
        controller: controller.comentController,
        decoration: const InputDecoration(
          border: OutlineInputBorder(),
          hintText: "Escribe un comentario",
          // color del borde
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.black),
          ),
        ),
        maxLines: 7,
      ),
    ];
  }
}
