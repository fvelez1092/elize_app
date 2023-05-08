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
    return Container(
        // margin: const EdgeInsets.symmetric(vertical: 5),
        // padding: const EdgeInsets.fromLTRB(10, 10, 10, 0),
        child: oscureText.value ? Obx(() => inputText()) : inputText());
  }

  Widget inputText() => TextFormField(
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
          // labelText: hintText,
          hintText: hintText,
          hintStyle: TextStyle(
              color: Get.theme.colorScheme.onSurface, letterSpacing: 0.5
              // fontWeight: FontWeight.w500,
              ),
          prefixIcon: prefixicon,
          // border: border
          //     ? OutlineInputBorder(
          //         borderRadius: BorderRadius.circular(8),
          //       )
          //     : null,
          //suffixIcon = Icon(Icons.visibility),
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
          contentPadding: const EdgeInsets.all(18),
        ),
      );
}
