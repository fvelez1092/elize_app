import 'package:elize/app/data/models/bank_response_model.dart';
import 'package:elize/app/data/models/payment_type_response_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyDropDownFilledWidget extends StatelessWidget {
  const MyDropDownFilledWidget({super.key, required this.selected, required this.list, required this.type});

  final RxString selected;
  final List list;
  final Type type;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Container(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        margin: const EdgeInsets.symmetric(vertical: 5),
        height: 40,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Get.theme.colorScheme.onBackground,
        ),
        child: list.isNotEmpty
            ? DropdownButtonHideUnderline(
                child: DropdownButton(
                  isExpanded: true,
                  value: selected.value,
                  onChanged: (value) {
                    selected.value = value as String;
                  },
                  items: list.map((e) {
                    return DropdownMenuItem(
                      value: list.indexOf(e).toString(),
                      child: Text(
                        type == Bank
                            ? e.nombre
                            : type == PaymentType
                                ? e.tipo
                                : e["name"],
                        style: TextStyle(color: Get.theme.colorScheme.onSurface, fontWeight: FontWeight.w600),
                      ),
                    );
                  }).toList(),
                ),
              )
            : const Center(
                child: CircularProgressIndicator.adaptive(
                strokeWidth: 2,
              )),
      ),
    );
  }
}
