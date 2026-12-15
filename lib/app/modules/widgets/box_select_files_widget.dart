import 'package:elize/app/modules/widgets/modal_botton.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class BoxSelectFileWidget extends StatelessWidget {
  const BoxSelectFileWidget({super.key, required this.onTap, required this.title, this.multiple = false});
  final void Function({List<PlatformFile>? result, XFile? imageCamera}) onTap;
  final String title;
  final bool multiple;

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return GestureDetector(
      onTap: () => modalBottomPickFilesOptions(
        context,
        action: onTap,
        multiple: multiple,
      ),
      child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
          margin: const EdgeInsets.symmetric(vertical: 10),
          height: 40,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Get.theme.colorScheme.onSurface,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                title,
                style: TextStyle(
                    fontSize: Get.height < 750 ? 14 : 16,
                    fontWeight: FontWeight.w700,
                    color: Get.theme.colorScheme.surface,
                    height: 1),
              ),
              const SizedBox(width: 10),
              Icon(
                Icons.camera_alt,
                color: Get.theme.colorScheme.surface,
                size: 20,
              )
            ],
          )),
    );
  }
}
