import 'package:elize/app/data/models/representative/partial_response_model.dart';
import 'package:elize/app/modules/widgets/container_tag_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

// ignore: must_be_immutable
class DropDownButtonWidget extends StatelessWidget {
  DropDownButtonWidget({super.key, required this.list, required this.itemSelected, this.onChanged});

  final List<dynamic> list;
  String itemSelected;
  final Function? onChanged;

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return DropdownButtonFormField(
      decoration: const InputDecoration(
        // no border with radius
        border: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.all(
            Radius.circular(10),
          ),
        ),
        iconColor: Colors.red,
        contentPadding: EdgeInsets.all(10),
        // background color
        // filled: true,
        // border radius
      ),
      borderRadius: BorderRadius.circular(10),
      isExpanded: true,

      alignment: Alignment.center,
      iconEnabledColor: Get.theme.colorScheme.onPrimary,
      icon: const Icon(Icons.arrow_drop_down_rounded),
      iconSize: 35,
      style: TextStyle(
        color: Get.theme.colorScheme.primary,
        // color: Colors.red,
        fontSize: 14,
        fontWeight: FontWeight.w600,
        // overflow: TextOverflow.ellipsis,
      ),
      selectedItemBuilder: (context) {
        return list
            .map((e) => Text(
                  e is Map
                      ? e['name']
                      :
                      // aqui entra si es tipo Partial, ya que lo uso ,,, mejorar esto!!!
                      e.nombre,
                  // overflow: TextOverflow.visible,
                  style: TextStyle(
                      color: Get.theme.colorScheme.primaryContainer,
                      fontSize: Get.height < 700
                          ? 10
                          : Get.height < 750
                              ? 12
                              : 14,
                      fontWeight: FontWeight.w600,
                      overflow: TextOverflow.fade

                      // justificar texto
                      ),
                  maxLines: 2,
                  softWrap: false,

                  // textAlign: TextAlign.center,
                ))
            .toList();
      },
      // itemHeight: 10,
      menuMaxHeight: 300,

      value: itemSelected,
      items: list
          .map((e) => DropdownMenuItem(
                value: e is Map ? e['id'] : e.id.toString(),

                enabled: e is Map
                    ? true
                    : e.id < 0 && e.id > -100
                        ? false
                        : true,
                // alignment: Alignment.center,
                child: ContainerTag(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Get.theme.colorScheme.surfaceContainerHigh
                      : const Color(0xFFEBECF0),
                  tag: itemSelected == (e is Map ? e['id'] : e.id.toString()),
                  child: Text(
                    e is Map ? e['name'] : e.nombre,
                    overflow: TextOverflow.visible,
                    style: TextStyle(
                      color: e is Partial && e.id < 0 && e.id > -100
                          ? Get.theme.colorScheme.primary
                          : Get.theme.colorScheme.onSurface,
                      fontSize: Get.height < 700
                          ? 10
                          : Get.height < 750
                              ? 12
                              : 14,
                      fontWeight: FontWeight.w600,
                      overflow: TextOverflow.ellipsis,
                    ),
                    maxLines: 2,
                    softWrap: true,
                  ),
                ),
              ))
          .toList(),
      onChanged: (value) {
        itemSelected = value.toString();
        if (onChanged != null) {
          onChanged!(value);
        }
      },
    );
  }
}
