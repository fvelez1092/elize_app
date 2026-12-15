import 'dart:io';

import 'package:elize/app/data/models/global/my_files.dart';
import 'package:elize/app/modules/widgets/modal_botton.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class AddFilesWidget extends StatelessWidget {
  const AddFilesWidget({
    super.key,
    required this.pickFilesAction,
    required this.files,
    this.filesOld,
    this.removeFilesOld,
    required this.removeFile,
    this.showTotalWeight = true,
    this.text = "Agrega archivos",
    this.onlyOne = false,
  });

  final void Function({List<PlatformFile>? result, XFile? imageCamera}) pickFilesAction;
  final RxList files;
  final RxList<MyFiles>? filesOld;
  final Function removeFile;
  final bool showTotalWeight;
  final String text;
  final bool onlyOne;
  final Function? removeFilesOld;

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        isOnlyOne(
            widget: TextButton(
              onPressed: () => modalBottomPickFilesOptions(
                context,
                action: pickFilesAction,
                multiple: !onlyOne,
              ),
              child: Text(text,
                  style: TextStyle(
                      fontSize: Get.height < 750 ? 12 : 14,
                      color: Get.theme.colorScheme.onPrimaryContainer. withValues(alpha: 0.8))),
            ),
            wrap: onlyOne),
        !onlyOne
            ? Obx(() => files.isNotEmpty ? const SizedBox(height: 10) : const SizedBox.shrink())
            : const SizedBox.shrink(),
        Obx(() => files.isNotEmpty
            ? Column(
                children: files.map((file) => itemFileNew(file, files.indexOf(file))).toList(),
              )
            : const SizedBox.shrink()),
        if (filesOld != null)
          Obx(() => filesOld != null && filesOld!.isNotEmpty
              ? Column(
                  children: filesOld!.map((file) => itemFileOld(file, filesOld!.indexOf(file))).toList(),
                )
              : const SizedBox.shrink()),
      ],
    );
  }

  Widget isOnlyOne({required Widget widget, required bool wrap}) {
    if (wrap) {
      return Obx(() => files.isEmpty && (filesOld == null || filesOld!.isEmpty) ? widget : const SizedBox.shrink());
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
                color: Get.isDarkMode
                    ? Get.theme.colorScheme.surfaceContainerHigh
                    : Colors.grey[200],
                // border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(50),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    file.path.split("/").last,
                    // "asdasd",
                    style: TextStyle(fontSize: 12, color: Get.theme.colorScheme.onPrimaryContainer. withValues(alpha: 0.8)),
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

  Container itemFileOld(MyFiles file, int index) {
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
                color: Get.isDarkMode
                    ? Get.theme.colorScheme.surfaceContainerHigh
                    : Colors.grey[200],
                // border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(50),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    file.nombre,
                    // "asdasd",
                    style: TextStyle(fontSize: 12, color: Get.theme.colorScheme.onPrimaryContainer. withValues(alpha: 0.8)),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (showTotalWeight) const SizedBox(height: 3),
                  if (showTotalWeight)
                    Text(
                      // "${controller.files[index].lengthSync() / 1024 / 1024} MB",
                      // rount 4 decimales
                      "${(file.size / 1024 / 1024).toStringAsFixed(4)} MB",
                      style: const TextStyle(fontSize: 12),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 10),
          InkWell(
            onTap: () => removeFilesOld!(index),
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
