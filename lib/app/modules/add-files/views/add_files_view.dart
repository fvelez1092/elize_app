import 'package:elize/app/modules/class-activities/widgets/app_bar_widget.dart';
import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/container_section_widget.dart';
import 'package:elize/app/modules/widgets/my_button_widget.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/add_files_controller.dart';

class AddFilesView extends GetView<AddFilesController> {
  const AddFilesView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Column(
          children: [
            AppBarWidget(
                text: "Actualicacion de archivos",
                onPressedBack: () => Get.back()),
            const SizedBox(height: 15),
            Expanded(
              child: BodyWidget(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  ContainerSectionWidget(
                    children: controller.isFile ? _addFiles() : _addComent(),
                  ),
                  const SizedBox(height: 15),
                  SizedBox(
                    width: 150,
                    child: MyButtonWidget(
                      onPressed:!controller.isLoading.value? controller.sendFiles: null,
                      text: "Guardar",
                      height: 50,
                      
                      isLoading: controller.isLoading,
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  List<Widget> _addFiles() {
    return [
      GestureDetector(
        onTap: () => controller.pickFiles(),
        child: Row(
          children: const [
            Text("Agrega archivos", style: TextStyle(fontSize: 16)),
            Icon(
              Icons.add,
              color: Colors.black,
              size: 28,
            ),
          ],
        ),
      ),
      const SizedBox(height: 15),
      Obx(() => controller.files.isNotEmpty
          ? ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: controller.files.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 5),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              controller.files[index].path.split("/").last,
                              style: const TextStyle(fontSize: 16),
                            ),
                            Text(
                              // "${controller.files[index].lengthSync() / 1024 / 1024} MB",
                              // rount 4 decimales
                              "${(controller.files[index].lengthSync() / 1024 / 1024).toStringAsFixed(4)} MB",
                              style: const TextStyle(fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () => controller.files.removeAt(index),
                        icon: const Icon(Icons.delete, color: Colors.red),
                      )
                    ],
                  ),
                );
              },
            )
          : const Text("No hay archivos")),
    ];
  }

  List<Widget> _addComent() {
    return [
      const Text("Agrega un comentario", style: TextStyle(fontSize: 16)),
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
