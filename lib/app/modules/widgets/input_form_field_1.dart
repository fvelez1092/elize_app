import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class InputWidget extends StatelessWidget {
  final RxBool oscureText = false.obs;
  final Icon? prefixicon;
  final Icon? suffixicon;
  final Icon? suffixiconalter;
  final TextEditingController controller;
  final String hintText;
  final bool oscure;
  final bool? isenable;
  final TextInputType? typeKeyboard;
  final Function(String)? onChangeF;
  final Function? validator;
  final List<TextInputFormatter>? inputsFormaters;
  final bool selectAllOnTap;
  final Function? onTap;
  final bool border;
  final Function? onTapIcon;
  final Function? onSubmitted;
  final int maxLines;
  final bool next;
  final bool newLine;
  final double? sizeText;
  final TextAlign? textAlign;
  final Color? color;

  InputWidget({
    super.key,
    this.prefixicon,
    this.oscure = false,
    this.suffixicon,
    this.suffixiconalter,
    required this.hintText,
    required this.controller,
    this.isenable = true,
    this.typeKeyboard = TextInputType.text,
    this.newLine = false,
    this.onChangeF,
    this.inputsFormaters,
    this.validator,
    this.onTapIcon,
    this.onTap,
    this.next = true,
    this.border = false,
    this.onSubmitted,
    this.selectAllOnTap = false,
    this.sizeText,
    this.maxLines = 1,
    this.textAlign,
    this.color,
  }) {
    oscureText.value = oscure;
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return Container(
        // margin: const EdgeInsets.symmetric(vertical: 5),
        // padding: const EdgeInsets.fromLTRB(10, 10, 10, 0),
        // height: 45,
        decoration: BoxDecoration(
          color: color ?? Get.theme.colorScheme.primary. withValues(alpha: 0.07),
          borderRadius: BorderRadius.circular(5),
        ),
        child: oscureText.value ? Obx(() => inputText(height)) : inputText(height));
  }

  Widget inputText(double height) => TextFormField(
        onFieldSubmitted: (value) {
          //print(controller.isLoading.value);
          if (onSubmitted != null) onSubmitted!();
        },
        onTap: () => selectAllOnTap
            ? controller.selection = TextSelection(baseOffset: 0, extentOffset: controller.value.text.length)
            : onTap != null
                ? onTap!()
                : null,
        textInputAction: next
            ? TextInputAction.next
            : newLine
                ? TextInputAction.none
                : null,
        // textInputAction: TextInputAction.none,
        inputFormatters: inputsFormaters,
        onChanged: onChangeF,
        maxLines: maxLines,
        enabled: isenable,
        validator: (value) => validator != null ? validator!(value) : null,
        obscureText: oscureText.value,
        controller: controller,
        textAlign: textAlign ?? TextAlign.start,
        keyboardType: typeKeyboard,
        decoration: InputDecoration(
          // fillColor: Get.theme.colorScheme.onInverseSurface,
          // filled: true,
          hintText: hintText,
          hintStyle: TextStyle(
            color: Get.theme.colorScheme.onSurface,
            fontSize: Get.height < 700
                ? 12
                : Get.height < 750
                    ? 13
                    : 14,
            height: 1.5,
          ),
          prefixIcon: prefixicon,
          border: InputBorder.none,

          suffixIcon: oscure
              ? Obx(
                  () => IconButton(
                    onPressed: () => oscureText.value = !oscureText.value,
                    color: Colors.black45,
                    iconSize: 21,
                    icon: oscureText.value ? suffixicon! : suffixiconalter!,
                  ),
                )
              : onTapIcon != null
                  ? IconButton(
                      onPressed: () => onTapIcon!(),
                      color: Colors.black45,
                      iconSize: 21,
                      icon: suffixicon!,
                    )
                  : null,
          contentPadding: const EdgeInsets.all(14),
        ),
      );
}
