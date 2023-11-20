import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddFilesWidget extends StatelessWidget {
  const AddFilesWidget({
    super.key,
    required this.pickFiles,
    required this.files,
    required this.removeFile,
    this.showTotalWeight = true,
    this.text = "Agrega archivos",
    this.onlyOne = false,
  });

  final VoidCallback pickFiles;
  final RxList files;
  final Function removeFile;
  final bool showTotalWeight;
  final String text;
  final bool onlyOne;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        isOnlyOne(
            widget: GestureDetector(
              onTap: pickFiles,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(text,
                      style: TextStyle(
                          fontSize: Get.height < 750 ? 12 : 14,
                          color: Get.theme.colorScheme.onPrimaryContainer.withOpacity(0.8))),
                  SizedBox(
                    height: Get.height < 750 ? 5 : 7,
                  ),
                  Icon(
                    Icons.add,
                    color: Get.theme.colorScheme.onPrimaryContainer,
                    size: Get.height < 750 ? 20 : 22,
                  ),
                ],
              ),
            ),
            wrap: onlyOne),
        !onlyOne ? const SizedBox(height: 10) : const SizedBox.shrink(),
        Obx(() => files.isNotEmpty
            ? Column(
                children: files.map((file) => itemFileNew(file, files.indexOf(file))).toList(),
              )
            : const SizedBox.shrink()),
      ],
    );
  }

  Widget isOnlyOne({required Widget widget, required bool wrap}) {
    if (wrap) {
      return Obx(() => files.isEmpty ? widget : const SizedBox.shrink());
    }
    return widget;
  }

  Container itemFileNew(File file, int index) {
    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: 5,
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                // border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(50),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    file.path.split("/").last,
                    style: TextStyle(fontSize: 12, color: Get.theme.colorScheme.onPrimaryContainer.withOpacity(0.8)),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (showTotalWeight) const SizedBox(height: 3),
                  if (showTotalWeight)
                    Text(
                      // "${controller.files[index].lengthSync() / 1024 / 1024} MB",
                      // rount 4 decimales
                      "${(file.lengthSync() / 1024 / 1024).toStringAsFixed(4)} MB",
                      style: const TextStyle(fontSize: 12),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 10),
          InkWell(
            onTap: () => removeFile(index),
            // splashColor: Colors.blue,
            focusColor: Colors.black,
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xffF1416C),
                borderRadius: BorderRadius.circular(50),
              ),
              padding: const EdgeInsets.all(7),
              child: const Icon(
                Icons.delete,
                color: Colors.white,
                size: 25,
              ),
            ),
          )
        ],
      ),
    );
  }
}
