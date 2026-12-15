import 'package:elize/app/data/global_memory.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class InputFormWidget extends StatelessWidget {
  const InputFormWidget({super.key, required this.controller, required this.label, this.isrequired=true});
  final TextEditingController controller;
  final String label;
  final bool isrequired;

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return TextFormField(
      enabled: !GlobalMemory.to.isStudent,
      textInputAction: label == "Dirección:" ? null : TextInputAction.next,
      style: TextStyle(fontSize: Get.height < 750 ? 14 : 16, color: Theme.of(context).colorScheme.onSurface),
      decoration: InputDecoration(
        label: Text(
          label,
          style: TextStyle(
              fontSize: Get.height < 750 ? 14 : 16,
              color: Get.theme.colorScheme.primaryContainer,
              fontWeight: FontWeight.bold),
          textAlign: TextAlign.left,
        ),
        // border: InputBorder.none,
        contentPadding: const EdgeInsets.all(16),
      ),
      maxLines: label == "Dirección:" ? 3 : 1,

      // remove underline
      controller: controller,
      validator:isrequired? (value) {
        if (value!.isEmpty) {
          return 'Por favor, ingrese ${label.toLowerCase().substring(0, label.length - 1)}';
        }
        return null;
      }:null,
    );
  }
}
