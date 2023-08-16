import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BoxSelectFileWidget extends StatelessWidget {
  const BoxSelectFileWidget({super.key, required this.onTap, required this.title});
  final VoidCallback onTap;
  final String title;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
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
