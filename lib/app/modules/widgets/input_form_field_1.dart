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
  final Function? valiator;
  final List<TextInputFormatter>? inputsFormaters;
  final bool selectAllOnTap;
  final Function? onTap;
  final bool border;
  final Function? onTapIcon;

  InputWidget(
      {Key? key,
      this.prefixicon,
      this.oscure = false,
      this.suffixicon,
      this.suffixiconalter,
      required this.hintText,
      required this.controller,
      this.isenable = true,
      this.typeKeyboard = TextInputType.text,
      this.onChangeF,
      this.inputsFormaters,
      this.valiator,
      this.onTapIcon,
      this.onTap,
      this.border = false,
      this.selectAllOnTap = false})
      : super(key: key) {
    oscureText.value = oscure;
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return Container(
        // margin: const EdgeInsets.symmetric(vertical: 5),
        // padding: const EdgeInsets.fromLTRB(10, 10, 10, 0),
        decoration: BoxDecoration(
          color: Get.theme.colorScheme.onBackground,
          borderRadius: BorderRadius.circular(10),
        ),
        child: oscureText.value
            ? Obx(() => inputText(height))
            : inputText(height));
  }

  Widget inputText(double height) => TextFormField(
        // onFieldSubmitted: (value) {
        //   //print(controller.isLoading.value);
        //   if (!controller.isLoading.value) {
        //     if (controller.formKey.currentState!.validate()) {
        //       controller.login();
        //     }
        //   }
        // },
        onTap: () => selectAllOnTap
            ? controller.selection = TextSelection(
                baseOffset: 0, extentOffset: controller.value.text.length)
            : onTap != null
                ? onTap!()
                : null,
        textInputAction: TextInputAction.next,
        inputFormatters: inputsFormaters,
        onChanged: onChangeF,
        enabled: isenable,
        validator: (value) => valiator != null ? valiator!(value) : null,
        obscureText: oscureText.value,
        controller: controller,
        keyboardType: typeKeyboard,

        decoration: InputDecoration(
          // fillColor: Get.theme.colorScheme.onBackground,
          // filled: true,
          hintText: hintText,
          hintStyle: TextStyle(
            color: Get.theme.colorScheme.onSurface,
            fontSize: height < 850 ? 12 : 14,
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
