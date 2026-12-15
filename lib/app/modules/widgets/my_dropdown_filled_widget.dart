import 'package:elize/app/data/models/representative/bank_response_model.dart';
import 'package:elize/app/data/models/representative/payment_type_response_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyDropDownFilledWidget extends StatelessWidget {
  const MyDropDownFilledWidget(
      {super.key,
      required this.selected,
      required this.list,
      this.type = Map,
      this.haveMargin = true,
      this.onChanged,
      this.height = 50,
      this.color,
      this.fontWeight,
      this.onTap,
      this.textLoading,
      this.firstValidator = true});

  final RxString selected;
  final List list;
  final Type type;
  final bool haveMargin;
  final double? height;
  final Color? color;
  final FontWeight? fontWeight;
  final VoidCallback? onTap;
  final String? textLoading;
  final bool firstValidator;
  // onChanged
  final Function(String)? onChanged;
  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return Obx(
      () => Container(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        margin: haveMargin ? const EdgeInsets.symmetric(vertical: 5) : const EdgeInsets.all(0),
        height: height,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5),
          color: color ?? Get.theme.colorScheme.onInverseSurface,
        ),
        alignment: Alignment.center,
        child: list.isNotEmpty
            ? DropdownButtonFormField(
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  //  border: InputBorder.none,
                  contentPadding: EdgeInsets.zero,
                ),
                onTap: onTap,
                validator: (firstValidator)
                    ? (value) {
                        if (value == null || value == "0") {
                          return "Campo requerido";
                        }
                        return null;
                      }
                    : null,
                isExpanded: true,
                value: selected.value,
                onChanged: (value) {
                  selected.value = value as String;
                  if (onChanged != null) {
                    onChanged!(value);
                  }
                },
                items: list.map((e) {
                  return DropdownMenuItem(
                    enabled: type == Map ? (e["enabled"] ?? true) : true,
                    value: list.indexOf(e).toString(),
                    child: Text(
                      type == Bank
                          ? e.nombre
                          : type == PaymentType
                              ? e.tipo
                              : e["name"],
                      style: TextStyle(
                        color: Get.theme.colorScheme.onSurface,
                        fontWeight: fontWeight ?? FontWeight.normal,
                        fontSize: Get.height < 700
                            ? 12
                            : Get.height < 750
                                ? 13
                                : 14,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  );
                }).toList(),
              )
            : Center(
                child: textLoading != null
                    ? Text(
                        textLoading!,
                        style: TextStyle(
                          color: Get.theme.colorScheme.onSecondary,
                          fontWeight: fontWeight ?? FontWeight.normal,
                          fontSize: Get.height < 750 ? 10 : 12,
                        ),
                      )
                    : const CircularProgressIndicator.adaptive(
                        strokeWidth: 2,
                      )),
      ),
    );
  }
}
